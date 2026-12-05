import { Controller } from "@hotwired/stimulus"

// Keeps the --slider-pct custom property (the fill gradient's stop) in sync
// as the user drags, since the server-rendered value is only a snapshot at
// render time.
export default class SliderController extends Controller {
  connect() {
    this.update()
  }

  update() {
    const input = this.element
    const min = parseFloat(input.min) || 0
    const max = parseFloat(input.max) || 100
    const value = parseFloat(input.value) || 0
    const pct = max <= min ? 0 : Math.round(((value - min) / (max - min)) * 100)
    input.style.setProperty("--slider-pct", `${pct}%`)

    const valueEl = input.closest(".slider-container")?.querySelector(".slider-value")
    if (valueEl) valueEl.textContent = value === Math.trunc(value) ? String(value) : value.toFixed(2)
  }
}
