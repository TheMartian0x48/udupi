import { Controller } from "@hotwired/stimulus"

export default class DrawerController extends Controller {
  get dialog() {
    return this.element
  }

  connect() {
    window.addEventListener("drawer:open", this._onOpen)
    this.element.addEventListener("close", this._onClose)
  }

  disconnect() {
    window.removeEventListener("drawer:open", this._onOpen)
    this.element.removeEventListener("close", this._onClose)
  }

  open() {
    this.dialog.showModal()
    document.body.style.overflow = "hidden"
  }

  close() {
    this.dialog.close()
  }

  backdropClick(event) {
    if (event.target === this.dialog) {
      this.close()
    }
  }

  _onOpen = event => {
    if (event.detail === this.dialog.id) {
      this.open()
    }
  }

  _onClose = () => {
    document.body.style.overflow = ""
  }
}
