import { Controller } from "@hotwired/stimulus"

export default class DropdownController extends Controller {
  connect() {
    // Sync aria-expanded when <details> toggles (fires after open state changes)
    this.element.addEventListener("toggle", this._onToggle)
  }

  disconnect() {
    this.element.removeEventListener("toggle", this._onToggle)
  }

  _onToggle = () => {
    const details = this.element
    const summary = details.querySelector("summary")
    if (summary) {
      summary.setAttribute("aria-expanded", String(details.open))
    }
  }
}
