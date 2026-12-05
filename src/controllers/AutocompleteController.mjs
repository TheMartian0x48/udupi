import { Controller } from "@hotwired/stimulus"

export default class AutocompleteController extends Controller {
  static values = {
    options: { type: Array, default: [] },
    initial: { type: String, default: "" },
  }

  static targets = ["input", "menu", "announcer"]

  _filtered = []
  _highlighted = -1
  _open = false

  connect() {
    this.inputTarget.value = this.initialValue
    this._filtered = this.optionsValue
    this._renderMenu()
    this._setOpen(false)
  }

  search() {
    const term = this.inputTarget.value.toLowerCase()
    this._filtered =
      term === "" ? this.optionsValue : this.optionsValue.filter(o => o.label.toLowerCase().includes(term))
    this._highlighted = -1
    this._renderMenu()
    this._setOpen(true)
    this._announce()
  }

  navigate(e) {
    if (!this._open && e.key !== "ArrowDown") return
    switch (e.key) {
      case "ArrowDown":
        e.preventDefault()
        if (!this._open) {
          this._setOpen(true)
          return
        }
        this._highlighted = Math.min(this._highlighted + 1, this._filtered.length - 1)
        this._updateHighlight()
        break
      case "ArrowUp":
        e.preventDefault()
        this._highlighted = Math.max(this._highlighted - 1, 0)
        this._updateHighlight()
        break
      case "Enter":
        e.preventDefault()
        if (this._open && this._highlighted >= 0) {
          this._selectOption(this._filtered[this._highlighted])
        }
        break
      case "Escape":
        e.preventDefault()
        this._setOpen(false)
        this.inputTarget.focus()
        break
    }
  }

  selectItem(e) {
    const li = e.target.closest("li")
    if (!li) return
    const idx = parseInt(li.dataset.index ?? "-1", 10)
    if (idx >= 0 && idx < this._filtered.length) {
      this._selectOption(this._filtered[idx])
    }
  }

  highlightItem(e) {
    const li = e.target.closest("li")
    if (!li) return
    this._highlighted = parseInt(li.dataset.index ?? "-1", 10)
    this._updateHighlight()
  }

  clickOutside(e) {
    if (!this.element.contains(e.target)) {
      this._setOpen(false)
    }
  }

  focusOpen() {
    this._setOpen(true)
  }

  _selectOption(option) {
    this.inputTarget.value = option.label
    // Focus before closing: if the input wasn't already focused (true for a
    // mouse selection, since clicking the <li> moved focus away from it),
    // .focus() fires a real "focus" event that re-triggers focusOpen() and
    // reopens the menu. Closing last guarantees the menu ends up shut.
    this.inputTarget.focus()
    this._setOpen(false)
    this.dispatch("select", { detail: { value: option.value, label: option.label }, bubbles: true })
  }

  _setOpen(open) {
    this._open = open
    this.menuTarget.hidden = !open
    this.inputTarget.setAttribute("aria-expanded", String(open))
    if (!open) {
      this._highlighted = -1
      this._updateHighlight()
    }
  }

  _renderMenu() {
    this.menuTarget.innerHTML = ""
    if (this._filtered.length === 0) {
      const li = document.createElement("li")
      li.className = "autocomplete__item autocomplete__item--empty"
      li.setAttribute("role", "option")
      li.setAttribute("aria-disabled", "true")
      li.textContent = "No results found."
      this.menuTarget.appendChild(li)
      return
    }
    this._filtered.forEach((opt, i) => {
      const li = document.createElement("li")
      li.className = "autocomplete__item"
      li.setAttribute("role", "option")
      li.setAttribute("aria-selected", "false")
      li.dataset.index = String(i)
      li.id = `${this.element.id}-option-${i}`
      li.textContent = opt.label
      this.menuTarget.appendChild(li)
    })
  }

  _updateHighlight() {
    const items = this.menuTarget.querySelectorAll("li[data-index]")
    items.forEach((li, i) => {
      const active = i === this._highlighted
      li.classList.toggle("autocomplete__item--highlighted", active)
      li.setAttribute("aria-selected", String(active))
    })
    const activeId = this._highlighted >= 0 ? `${this.element.id}-option-${this._highlighted}` : ""
    this.inputTarget.setAttribute("aria-activedescendant", activeId)
  }

  _announce() {
    const count = this._filtered.length
    this.announcerTarget.textContent = count === 0 ? "No results found." : `${count} result${count === 1 ? "" : "s"} available.`
  }
}
