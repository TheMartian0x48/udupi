import { Controller } from "@hotwired/stimulus"

const FORMATS = {
  iso: { year: "numeric", month: "2-digit", day: "2-digit" },
  iso_time: { year: "numeric", month: "2-digit", day: "2-digit", hour: "2-digit", minute: "2-digit" },
  human: { day: "2-digit", month: "short", year: "numeric" },
  human_time: {
    day: "2-digit",
    month: "short",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    hour12: true,
  },
}

// Register under the identifier "udupi-time" to match the data-controller
// attribute Udupi.Time.render emits when a format is given — see
// src/components/Time.res.
export default class TimeController extends Controller {
  connect() {
    const format = FORMATS[this.element.dataset.format]
    if (format) {
      this.element.textContent = new Intl.DateTimeFormat([], format).format(
        new Date(this.element.dateTime),
      )
    }
  }
}
