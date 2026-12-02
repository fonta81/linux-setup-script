#!/usr/bin/env bash
# Funciones de instalación y verificación de la herramienta.

# install_brave: Esta función instala el navegador Brave.
# Primero verifica si la distribución es "cachyos".
# Si es así, intenta instalar el paquete "brave-bin" desde los repositorios.
# Si falla, intenta instalar Brave usando el instalador oficial de Brave.
# Si la distribución no es "cachyos", simplemente usa el instalador oficial.
# Después de la instalación, verifica si el comando "brave-browser" o "brave" está disponible para confirmar que la instalación fue exitosa.

install_brave() {
  header "Instalando Brave Browser"
  if [ "$DISTRO" = "cachyos" ]; then
    if install_package brave-bin; then
      info "Brave instalado desde los repositorios (brave-bin)."
    else
      warn "No se pudo instalar brave-bin desde los repos; probando el instalador oficial..."
      if ! bash -o pipefail -c 'curl -fsS https://dl.brave.com/install.sh | sh'; then
        error "Error al instalar Brave Browser."
        RESULTS[brave]="Error"
        return 1
      fi
    fi
  else
    if ! bash -o pipefail -c 'curl -fsS https://dl.brave.com/install.sh | sh'; then
      error "Error al instalar Brave Browser."
      RESULTS[brave]="Error"
      return 1
    fi
  fi
  if command -v brave-browser >/dev/null 2>&1 || command -v brave >/dev/null 2>&1; then
    success "Brave Browser instalado correctamente."
    RESULTS[brave]="Éxito"
  else
    error "El instalador terminó pero no se encontró 'brave-browser' ni 'brave'."
    RESULTS[brave]="Error"
    return 1
  fi
}

check_brave() {
  { command -v brave-browser >/dev/null 2>&1 || command -v brave >/dev/null 2>&1; } &&
    echo -e "${GREEN}Instalado${NC}" || echo -e "${RED}No instalado${NC}"
}
