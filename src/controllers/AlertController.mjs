import { Controller } from "@hotwired/stimulus"

// Register under the identifier "udupi-alert" to match the data-controller
// attribute Udupi.Alert.render emits when an alert is dismissible or has a
// dismissTimeout — see src/components/Alert.res.
export default class AlertController extends Controller {
  static values = {
    timeout: { type: Number, default: 0 },
  }

  connect() {
    this.element.setAttribute("data-state", "visible")
    if (this.timeoutValue > 0) {
      this._timer = setTimeout(() => this.dismiss(), this.timeoutValue)
    }
  }

  disconnect() {
    if (this._timer) clearTimeout(this._timer)
  }

  dismiss() {
    this.element.setAttribute("data-state", "hidden")
    const duration = this._transitionDuration()
    setTimeout(() => this.element.remove(), duration)
  }

  maybeEscape(event) {
    if (event.key === "Escape" && this.element.contains(document.activeElement)) {
      this.dismiss()
    }
  }

  _transitionDuration() {
    const style = getComputedStyle(this.element)
    const raw = style.transitionDuration || "0s"
    return parseFloat(raw) * (raw.endsWith("ms") ? 1 : 1000)
  }
}
