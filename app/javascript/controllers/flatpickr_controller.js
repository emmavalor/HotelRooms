import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr"

// Connects to data-controller="flatpickr"
export default class extends Controller {
  connect() {
    this.picker = flatpickr(this.element, {
      mode: "range",
      dateFormat: "Y-m-d",
      minDate: "today"
    })
  }

  disconnect() {
    this.picker.destroy()
  }
}
