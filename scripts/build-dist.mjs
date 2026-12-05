// Packages the compiled library (everything under src/ except .res/.resi
// sources) into dist/, then rewrites each example's compiled entry to import
// the library from dist/ instead of src/, so the browser examples run
// against the same build a real consumer would install.
import { cpSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from "node:fs"
import { dirname, join } from "node:path"
import { fileURLToPath } from "node:url"

const root = dirname(dirname(fileURLToPath(import.meta.url)))
const srcDir = join(root, "src")
const distDir = join(root, "dist")

const stylesDir = join(srcDir, "styles")

// reset.css, typography.css, and variables.css load first (in that order);
// every other .css file directly in src/styles/ (not its subdirectories,
// e.g. icons/) is appended after, in whatever order it's listed.
const leadingUdupiCssParts = ["reset.css", "typography.css", "variables.css"]

const udupiCssParts = (() => {
  const rest = readdirSync(stylesDir, { withFileTypes: true })
    .filter(entry => entry.isFile() && entry.name.endsWith(".css"))
    .map(entry => entry.name)
    .filter(name => !leadingUdupiCssParts.includes(name))
  return [...leadingUdupiCssParts, ...rest]
})()

const excludedFromDist = new Set(udupiCssParts.map(name => join(stylesDir, name)))

const buildUdupiCss = () => {
  const css = udupiCssParts.map(name => readFileSync(join(stylesDir, name), "utf8")).join("\n")
  writeFileSync(join(distDir, "styles", "udupi.css"), css)
  console.log("Built dist/styles/udupi.css from " + udupiCssParts.join(", "))
}

const copyCompiledLibrary = (dir, destDir) => {
  mkdirSync(destDir, { recursive: true })
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    const srcPath = join(dir, entry.name)
    const destPath = join(destDir, entry.name)
    if (entry.isDirectory()) {
      copyCompiledLibrary(srcPath, destPath)
    } else if (
      !entry.name.endsWith(".res") &&
      !entry.name.endsWith(".resi") &&
      !excludedFromDist.has(srcPath)
    ) {
      cpSync(srcPath, destPath)
    }
  }
}

rmSync(distDir, { recursive: true, force: true })
copyCompiledLibrary(srcDir, distDir)
console.log("Built dist/ from src/")
buildUdupiCss()

const examples = [
  { dir: "example", entry: "IndexMain.mjs" },
  { dir: "example/button", entry: "ButtonMain.mjs" },
  { dir: "example/badge", entry: "BadgeMain.mjs" },
  { dir: "example/icon", entry: "IconMain.mjs" },
  { dir: "example/alert", entry: "AlertMain.mjs" },
  { dir: "example/tooltip", entry: "TooltipMain.mjs" },
  { dir: "example/link", entry: "LinkMain.mjs" },
  { dir: "example/list", entry: "ListMain.mjs" },
  { dir: "example/checkbox", entry: "CheckboxMain.mjs" },
  { dir: "example/radio", entry: "RadioMain.mjs" },
  { dir: "example/switch", entry: "SwitchMain.mjs" },
  { dir: "example/accordion", entry: "AccordionMain.mjs" },
  { dir: "example/autocomplete", entry: "AutocompleteMain.mjs" },
  { dir: "example/divider", entry: "DividerMain.mjs" },
  { dir: "example/mail", entry: "MailMain.mjs" },
  { dir: "example/time", entry: "TimeMain.mjs" },
  { dir: "example/toast", entry: "ToastMain.mjs" },
  { dir: "example/textarea", entry: "TextareaMain.mjs" },
  { dir: "example/tabs", entry: "TabsMain.mjs" },
  { dir: "example/stepper", entry: "StepperMain.mjs" },
  { dir: "example/slider", entry: "SliderMain.mjs" },
  { dir: "example/select", entry: "SelectMain.mjs" },
  { dir: "example/label", entry: "LabelMain.mjs" },
  { dir: "example/dialog", entry: "DialogMain.mjs" },
  { dir: "example/table", entry: "TableMain.mjs" },
  { dir: "example/input", entry: "InputMain.mjs" },
  { dir: "example/form-field", entry: "FormFieldMain.mjs" },
  { dir: "example/drawer", entry: "DrawerMain.mjs" },
  { dir: "example/dropzone", entry: "DropzoneMain.mjs" },
  { dir: "example/dropdown", entry: "DropdownMain.mjs" },
]

for (const { dir, entry } of examples) {
  const entryPath = join(root, dir, entry)
  const distEntryPath = join(root, dir, entry.replace(/\.mjs$/, ".dist.mjs"))
  const code = readFileSync(entryPath, "utf8").replaceAll("../../src/", "../../dist/")
  writeFileSync(distEntryPath, code)
  console.log(`Rewrote ${dir}/${entry} -> ${dir}/${entry.replace(/\.mjs$/, ".dist.mjs")} (imports dist/)`)
}
