# Udupi

A small ReScript UI library. Components are pure functions from typed props
to an HTML string — there's no runtime, no virtual DOM, and no framework
dependency. Render the string into any page.

## Install

```sh
npm install udupi
```

## Using from a ReScript project

Udupi ships its `.res` sources, so a downstream ReScript project compiles
against the real types — full type checking and autocomplete, no separate
`.d.ts`/binding step needed.

Add it to `rescript.json`:

```json
{
  "dependencies": ["udupi"]
}
```

Then use it like any local module:

```rescript
let save = Udupi.Button.make(
  ~children="Save changes",
  ~variant=Udupi.Button.Primary,
  ~size=Udupi.Size.Medium,
)

let html = Udupi.Button.render(save)
```

Available modules: `Udupi.Button`, `Udupi.Badge`, `Udupi.Icon`, plus the
shared `Udupi.Shape`, `Udupi.Radius`, `Udupi.Size` tokens used across them.

## Using from JavaScript / TypeScript

Udupi's `.res` files compile to plain `.mjs` — that's what a JS/TS consumer
actually imports. There is no `.d.ts` generation yet, so imports from a
non-ReScript project are untyped (`any`): you get working JS, not the
compile-time safety ReScript projects get.

Each component's `make` compiles to a function with positional arguments
(ReScript's labeled-argument encoding), which isn't pleasant to call from
plain JS. Prefer building the props object directly and calling `render`:

```js
import * as Udupi from "udupi"

const html = Udupi.Button.render({
  children: "Save changes",
  variant: "Primary", // Primary | Secondary | Danger
  size: "Medium", // Default | Small | Medium | Large
  radius: "Default", // Default | Round | Pill | None
  shape: "Solid", // Solid | Soft | Outline | Text
  kind: "Button", // Button | Submit | Reset
  disabled: false,
  autoFocus: false,
  attributes: {},
})
```

Variant records are plain strings in the compiled JS; check the matching
`.res` file (e.g. `src/components/Button.res`) for the exact set of values
and the full `props` shape of each component.

## CSS

Udupi ships one bundled stylesheet with all core component styles —
variables, base typography, Button, and Badge:

```html
<link rel="stylesheet" href="node_modules/udupi/src/styles/udupi.css">
```

or from a bundler that resolves package exports:

```js
import "udupi/styles.css"
```

This stylesheet does **not** include a CSS reset or icon fonts — both are
opt-in (see below).

## Icons

Icons use self-hosted Phosphor icon fonts, vendored as local `.ttf` files —
no CDN dependency. Icon CSS is **not** included in `udupi.css`; load only
the weights you actually use.

Each weight has two parts:

1. `src/styles/icons/fonts.css` — the `@font-face` declarations for all six
   weights. Load this once, no matter how many weights you use.
2. `src/styles/icons/{thin,light,regular,bold,fill,duotone}.css` — the
   icon-name-to-glyph classes for one weight each.

```html
<link rel="stylesheet" href="node_modules/udupi/src/styles/icons/fonts.css">
<link rel="stylesheet" href="node_modules/udupi/src/styles/icons/duotone.css">
```

Then render an icon from ReScript:

```rescript
let bell = Udupi.Icon.make(~name="bell", ~weight=Udupi.Icon.Weight.Duotone)
let html = Udupi.Icon.render(bell)
```

`weight` is a closed variant (`Thin | Light | Regular | Bold | Fill |
Duotone`); `name` is a plain string, since Phosphor ships over 1,500 icon
names — see [phosphoricons.com](https://phosphoricons.com) for the full
list. The regular weight renders with the bare `.ph` class (not
`.ph-regular`), matching Phosphor's own convention.
