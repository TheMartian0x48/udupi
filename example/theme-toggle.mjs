const STORAGE_KEY = "udupi-theme"

const applyTheme = theme => {
  if (theme && theme !== "system") {
    document.documentElement.setAttribute("data-theme", theme)
  } else {
    document.documentElement.removeAttribute("data-theme")
  }
}

const switcher = document.getElementById("theme-switcher")
if (switcher) {
  const stored = localStorage.getItem(STORAGE_KEY) ?? "system"
  for (const radio of switcher.querySelectorAll('input[name="theme"]')) {
    radio.checked = radio.value === stored
  }

  switcher.addEventListener("change", event => {
    const { target } = event
    if (target instanceof HTMLInputElement && target.name === "theme") {
      localStorage.setItem(STORAGE_KEY, target.value)
      applyTheme(target.value)
    }
  })
}
