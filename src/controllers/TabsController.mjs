import { Controller } from "@hotwired/stimulus"

export default class TabsController extends Controller {
  static values = {
    active: String,
  }

  static targets = ["trigger", "panel"]

  activeValueChanged(value) {
    this.triggerTargets.forEach(trigger => {
      const isActive = trigger.dataset.value === value
      trigger.dataset.state = isActive ? "active" : "inactive"
      trigger.setAttribute("aria-selected", String(isActive))
      trigger.setAttribute("tabindex", isActive ? "0" : "-1")
    })
    this.panelTargets.forEach(panel => {
      const isActive = panel.dataset.value === value
      panel.dataset.state = isActive ? "active" : "inactive"
      panel.hidden = !isActive
    })
  }

  select(event) {
    const trigger = event.currentTarget
    const value = trigger.dataset.value
    if (value) this.activeValue = value
  }

  navigate(event) {
    const triggers = this.triggerTargets.filter(trigger => !trigger.hasAttribute("disabled"))
    const current = document.activeElement
    const idx = triggers.indexOf(current)
    if (idx === -1) return

    let next = idx
    if (event.key === "ArrowRight") {
      event.preventDefault()
      next = (idx + 1) % triggers.length
    } else if (event.key === "ArrowLeft") {
      event.preventDefault()
      next = (idx - 1 + triggers.length) % triggers.length
    } else if (event.key === "Home") {
      event.preventDefault()
      next = 0
    } else if (event.key === "End") {
      event.preventDefault()
      next = triggers.length - 1
    } else {
      return
    }

    triggers[next].focus()
    triggers[next].click()
  }
}
