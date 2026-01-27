import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="user"
export default class extends Controller {
  static values = {
    name: String
  }

  static targets = [
    'fullName'
  ]

  connect() {
    let name = this.fullNameTarget.innerText;
    this.fullNameTarget.innerHTML = name.toUpperCase();
  }
}
