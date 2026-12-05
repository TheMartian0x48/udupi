import { Controller } from "@hotwired/stimulus"

const prefersReducedMotion = () => window.matchMedia("(prefers-reduced-motion: reduce)").matches

// Exposed as window.showToast once a toast host connects, so importing this
// module has no side effects on its own.
const dispatchToast = (message, type = "info", title = "", position = "bottom-right", options = {}) => {
  window.dispatchEvent(
    new CustomEvent("toast:show", {
      detail: {message, type, title, position, ...options},
    }),
  )
}

export default class ToastController extends Controller {
  static targets = ["template"]
  static values = {
    position: {type: String, default: "bottom-right"},
  }

  connect() {
    window.showToast = dispatchToast
    window.addEventListener("toast:show", this._onShow)
  }

  disconnect() {
    window.removeEventListener("toast:show", this._onShow)
  }

  dismiss(event) {
    const toast = event.target.closest(".toast")
    if (toast) this._dismissToast(toast)
  }

  showToast(message, type = "info", title = "", options = {}) {
    const {duration = 3000, ariaLive = null} = options
    const role = type === "error" || type === "warning" ? "alert" : "status"
    const live = ariaLive ?? (role === "alert" ? "assertive" : "polite")

    const fragment = this.templateTarget.content.cloneNode(true)
    const toast = fragment.querySelector(".toast")
    toast.classList.add(`toast--${type}`)
    toast.setAttribute("role", role)
    toast.setAttribute("aria-live", live)
    toast.setAttribute("aria-atomic", "true")
    toast.setAttribute("tabindex", "0")

    toast.querySelectorAll("[data-udupi-toast-icon]").forEach(icon => {
      if (icon.getAttribute("data-udupi-toast-icon") === type) {
        icon.removeAttribute("hidden")
      } else {
        icon.remove()
      }
    })

    const titleEl = toast.querySelector('[data-udupi-toast-part="title"]')
    if (title) {
      titleEl.textContent = title
    } else {
      titleEl?.remove()
    }
    toast.querySelector('[data-udupi-toast-part="message"]').textContent = message

    toast.addEventListener("keydown", event => {
      if (event.key === "Escape") this._dismissToast(toast)
    })

    this.element.appendChild(toast)

    if (duration > 0) {
      setTimeout(() => {
        if (toast.isConnected) this._dismissToast(toast)
      }, duration)
    }
    return toast
  }

  _dismissToast(toast) {
    toast.style.opacity = "0"
    const position = this.positionValue
    if (position.includes("right")) toast.style.transform = "translateX(100%)"
    else if (position.includes("left")) toast.style.transform = "translateX(-100%)"
    else if (position.includes("top")) toast.style.transform = "translateY(-100%)"
    else toast.style.transform = "translateY(100%)"

    const delay = prefersReducedMotion() ? 0 : 250
    setTimeout(() => {
      toast.remove()
      if (this.element.childElementCount === 0) {
        this.element.removeAttribute("data-active")
      }
    }, delay)
  }

  _onShow = event => {
    const detail = event.detail
    const position = detail.position ?? "bottom-right"
    if (position !== this.positionValue) return
    this.showToast(detail.message, detail.type, detail.title, {
      duration: detail.duration,
      ariaLive: detail.ariaLive,
    })
  }
}
