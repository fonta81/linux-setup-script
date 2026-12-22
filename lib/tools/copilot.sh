#!/usr/bin/env bash
# Funciones de instalación y verificación de la herramienta.

# 10. Copilot CLI
# install_copilot_cli: instala Copilot CLI desde el instalador oficial.
# Después verifica que el comando 'copilot' esté disponible en el sistema.
install_copilot_cli() {
  header "Instalando Copilot CLI"
  info "Descargando el instalador oficial (https://gh.io/copilot-install)..."
  if ! bash -o pipefail -c 'curl -fsSL https://gh.io/copilot-install | bash'; then
    error "Error al instalar Copilot CLI."
    RESULTS[copilot]="Error"
    return 1
  fi
  if ! command -v copilot >/dev/null 2>&1; then
    error "El instalador terminó pero 'copilot' no se encontró."
    RESULTS[copilot]="Error"
    return 1
  fi
  success "Copilot CLI instalado correctamente."
  RESULTS[copilot]="Éxito"
}

check_copilot() {
  command -v copilot >/dev/null 2>&1 &&
    echo -e "${GREEN}Instalado${NC}" || echo -e "${RED}No instalado${NC}"
}
