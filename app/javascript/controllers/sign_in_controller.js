import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "passwordInput",
    "eyeOpen",
    "eyeClosed",
    "alert"
  ]

  connect() {
    // Controller conectado
  }

  togglePassword() {
    if (this.passwordInputTarget.type === "password") {
      this.passwordInputTarget.type = "text"
      this.eyeOpenTarget.style.display = "none"
      this.eyeClosedTarget.style.display = "block"
    } else {
      this.passwordInputTarget.type = "password"
      this.eyeOpenTarget.style.display = "block"
      this.eyeClosedTarget.style.display = "none"
    }
  }

  submit(event) {
    event.preventDefault()
    
    // Mostrar alerta de erro (demo)
    // Em produção, enviar dados para o servidor via Turbo/fetch
    this.alertTarget.classList.add("show")
    
    // Esconder alerta após 5 segundos
    setTimeout(() => {
      this.hideAlert()
    }, 5000)
  }

  hideAlert() {
    this.alertTarget.classList.remove("show")
  }
}