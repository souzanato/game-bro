import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = [
    "sidebar",
    "contentArea",
    "overlay",
    "searchInput"
  ]

  connect() {
    // Bind de eventos
    this.handleClickOutside = this.handleClickOutside.bind(this)
    this.handleKeydown = this.handleKeydown.bind(this)
    this.handleResize = this.handleResize.bind(this)
    
    // Adicionar listeners
    document.addEventListener("click", this.handleClickOutside)
    document.addEventListener("keydown", this.handleKeydown)
    window.addEventListener("resize", this.handleResize)
  }

  disconnect() {
    // Remover listeners
    document.removeEventListener("click", this.handleClickOutside)
    document.removeEventListener("keydown", this.handleKeydown)
    window.removeEventListener("resize", this.handleResize)
  }

  // Verifica se está no mobile
  isMobile() {
    return window.innerWidth <= 768
  }

  // Toggle Sidebar
  toggleSidebar(event) {
    event.stopPropagation()
    
    if (this.isMobile()) {
      // Mobile: abre/fecha com slide
      this.sidebarTarget.classList.toggle("mobile-open")
      
      if (this.hasOverlayTarget) {
        this.overlayTarget.classList.toggle("active")
      }
    } else {
      // Desktop: colapsa/expande
      this.sidebarTarget.classList.toggle("collapsed")
      
      if (this.hasContentAreaTarget) {
        this.contentAreaTarget.classList.toggle("sidebar-collapsed")
      }
    }
  }

  // Fechar sidebar mobile
  closeMobileSidebar() {
    if (this.isMobile()) {
      this.sidebarTarget.classList.remove("mobile-open")
      
      if (this.hasOverlayTarget) {
        this.overlayTarget.classList.remove("active")
      }
    }
  }

  // Click no overlay fecha sidebar
  closeOverlay() {
    this.closeMobileSidebar()
  }

  // Click em nav item
  setActiveNav(event) {
    // Remove active de todos os nav-items e submenu-items
    this.element.querySelectorAll(".nav-item").forEach(item => {
      item.classList.remove("active")
    })
    this.element.querySelectorAll(".submenu-item").forEach(item => {
      item.classList.remove("active")
    })
    
    // Adiciona active ao item clicado
    event.currentTarget.classList.add("active")
    
    // Fecha sidebar no mobile após seleção
    this.closeMobileSidebar()
  }

  // Click em submenu item
  setActiveSubmenu(event) {
    // Remove active de todos
    this.element.querySelectorAll(".nav-item").forEach(item => {
      item.classList.remove("active")
    })
    this.element.querySelectorAll(".submenu-item").forEach(item => {
      item.classList.remove("active")
    })
    
    // Adiciona active ao item clicado
    event.currentTarget.classList.add("active")
    
    // Fecha sidebar no mobile
    this.closeMobileSidebar()
  }

  // Toggle submenu
  toggleSubmenu(event) {
    event.stopPropagation()
    
    const button = event.currentTarget
    const submenuId = button.dataset.toggle
    const submenu = document.getElementById(submenuId)
    const arrow = button.querySelector(".nav-arrow")
    
    if (submenu) {
      submenu.classList.toggle("open")
      
      if (arrow) {
        arrow.classList.toggle("expanded")
      }
    }
  }

  // Click fora da sidebar fecha no mobile
  handleClickOutside(event) {
    if (this.isMobile() && this.sidebarTarget.classList.contains("mobile-open")) {
      // Verifica se o click foi fora da sidebar e do menu toggle
      const menuToggle = this.element.querySelector(".menu-toggle")
      
      if (!this.sidebarTarget.contains(event.target) && 
          menuToggle && !menuToggle.contains(event.target)) {
        this.closeMobileSidebar()
      }
    }
  }

  // Atalhos de teclado
  handleKeydown(event) {
    // Cmd/Ctrl + K para focar no search
    if ((event.metaKey || event.ctrlKey) && event.key === "k") {
      event.preventDefault()
      
      if (this.hasSearchInputTarget) {
        this.searchInputTarget.focus()
      }
    }
    
    // Escape fecha sidebar mobile
    if (event.key === "Escape" && this.isMobile()) {
      this.closeMobileSidebar()
    }
  }

  // Handle resize
  handleResize() {
    // Se sair do mobile, remove classe mobile-open
    if (!this.isMobile()) {
      this.sidebarTarget.classList.remove("mobile-open")
      
      if (this.hasOverlayTarget) {
        this.overlayTarget.classList.remove("active")
      }
    }
  }

  // Logout action
  logout(event) {
    event.preventDefault()
    // Implemente a lógica de logout aqui
    // Por exemplo: this.element.closest("form")?.submit()
    console.log("Logout clicked")
  }
}