import { Controller } from "@hotwired/stimulus"

export default class DropzoneController extends Controller {
  static values = {
    disabled: { type: Boolean, default: false },
  }

  static targets = ["fileInput", "content", "preview", "fileList"]

  _files = []

  connect() {
    this._renderFiles()
  }

  dragover(event) {
    if (this.disabledValue) return
    event.preventDefault()
    this.element.classList.add("dropzone--dragging")
  }

  dragleave() {
    this.element.classList.remove("dropzone--dragging")
  }

  drop(event) {
    if (this.disabledValue) return
    event.preventDefault()
    this.element.classList.remove("dropzone--dragging")
    const files = event.dataTransfer?.files
    if (files) this._updateFiles(Array.from(files))
  }

  paste(event) {
    if (this.disabledValue) return
    const items = event.clipboardData?.items
    if (!items) return
    const pasted = []
    for (const item of Array.from(items)) {
      if (item.kind === "file") {
        const file = item.getAsFile()
        if (file) pasted.push(file)
      }
    }
    if (pasted.length > 0) this._updateFiles(pasted)
  }

  change(event) {
    const input = event.target
    if (input.files) this._updateFiles(Array.from(input.files))
  }

  removeFile(event) {
    if (this.disabledValue) return
    const button = event.target.closest("button")
    const index = parseInt(button?.dataset.index ?? "-1", 10)
    if (index >= 0) {
      const updated = [...this._files]
      updated.splice(index, 1)
      this._updateFiles(updated)
    }
  }

  _updateFiles(files) {
    this._files = files
    const dataTransfer = new DataTransfer()
    files.forEach(file => dataTransfer.items.add(file))
    this.fileInputTarget.files = dataTransfer.files
    this.fileInputTarget.dispatchEvent(new Event("change", { bubbles: true }))
    this._renderFiles()
    this.dispatch("change", { detail: { files }, bubbles: true })
  }

  _renderFiles() {
    const hasFiles = this._files.length > 0
    this.contentTarget.hidden = hasFiles
    this.previewTarget.hidden = !hasFiles

    this.fileListTarget.innerHTML = ""
    this._files.forEach((file, index) => {
      const item = document.createElement("div")
      item.className = "dropzone__file-item"
      item.innerHTML = `
        <div class="dropzone__file-info">
          <span class="dropzone__file-name">${this._escape(file.name)}</span>
          <span class="dropzone__file-size">${this._formatSize(file.size)}</span>
        </div>
        <button type="button" class="dropzone__file-remove"
                data-index="${index}"
                data-action="click->udupi-dropzone#removeFile"
                aria-label="Remove file">
          <i class="ph ph-x" aria-hidden="true"></i>
        </button>`
      this.fileListTarget.appendChild(item)
    })
  }

  _formatSize(size) {
    if (size === 0) return "0 B"
    if (size < 1024) return `${size} B`
    if (size < 1024 * 1024) return `${(size / 1024).toFixed(1)} KB`
    if (size < 1024 * 1024 * 1024) return `${(size / (1024 * 1024)).toFixed(1)} MB`
    return `${(size / (1024 * 1024 * 1024)).toFixed(1)} GB`
  }

  _escape(str) {
    const div = document.createElement("div")
    div.textContent = str
    return div.innerHTML
  }
}
