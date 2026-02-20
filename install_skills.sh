#!/bin/bash
# ============================================================
# Script de instalación de Skills para Amp Agent
# Autor:  rmquispe
# Fecha:  2026-02-20
# Uso:    ./install_skills.sh
# ============================================================

set -e

GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log() { echo -e "${GREEN}[✔]${NC} $1"; }
info() { echo -e "${CYAN}[→]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }
error() { echo -e "${RED}[✘]${NC} $1"; }

header() {
    echo ""
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}  $1${NC}"
    echo -e "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

install_skill() {
    local name="$1"
    local cmd="$2"
    info "Instalando: ${name}..."
    if eval "$cmd" > /dev/null 2>&1; then
        log "${name} instalado correctamente"
    else
        error "Error instalando ${name}"
    fi
}

# ─── Verificar dependencias ─────────────────────────────────
if ! command -v npx &> /dev/null; then
    error "npx no encontrado. Instala Node.js primero."
    exit 1
fi

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║       Instalador de Skills para Amp Agent            ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════╝${NC}"

# ─── Angular ────────────────────────────────────────────────
header "🅰️  Angular"
# Componentes, Signals, Forms, Routing, HTTP
install_skill "angular-skills (component, signals, forms, routing, http)" \
    "npx skills add analogjs/angular-skills -y -g"

# Migración Angular
install_skill "angular-migration" \
    "npx skills add wshobson/agents --skill angular-migration -y -g"

# ─── Java / Spring Boot ────────────────────────────────────
header "☕ Java / Spring Boot"
install_skill "java-spring-boot" \
    "npx skills add pluginagentmarketplace/custom-plugin-java -y -g"

install_skill "java-architect" \
    "npx skills add jeffallan/claude-skills --skill java-architect -y -g"

# ─── NestJS ─────────────────────────────────────────────────
header "🐱 NestJS"
# Best practices (4.2K installs - el más popular)
install_skill "nestjs-best-practices" \
    "npx skills add kadajett/agent-nestjs-skills -y -g"

install_skill "nestjs-expert" \
    "npx skills add jeffallan/claude-skills --skill nestjs-expert -y -g"

# ─── .NET Core / C# ────────────────────────────────────────
header "🔵 .NET Core / C#"
install_skill "dotnet-backend-patterns" \
    "npx skills add wshobson/agents --skill dotnet-backend-patterns -y -g"

install_skill "dotnet-core-expert" \
    "npx skills add jeffallan/claude-skills --skill dotnet-core-expert -y -g"

# ─── Arquitectura y Patrones ────────────────────────────────
header "🏗️  Arquitectura y Patrones"
install_skill "architecture-patterns (DDD, CQRS, microservicios)" \
    "npx skills add wshobson/agents --skill architecture-patterns -y -g"

install_skill "architecture-decision-records (ADR)" \
    "npx skills add wshobson/agents --skill architecture-decision-records -y -g"

install_skill "c4-architecture (diagramas C4)" \
    "npx skills add softaworks/agent-toolkit --skill c4-architecture -y -g"

install_skill "api-design-principles (REST, APIs)" \
    "npx skills add wshobson/agents --skill api-design-principles -y -g"

# ─── Diseño Web y Frontend ──────────────────────────────────
header "🎨 Diseño Web y Frontend"
# 114K installs - accesibilidad, performance, UX
install_skill "web-design-guidelines (100+ reglas UX/a11y)" \
    "npx skills add vercel-labs/agent-skills --skill web-design-guidelines -y -g"

# 85K installs - diseño frontend por Anthropic
install_skill "frontend-design" \
    "npx skills add anthropics/skills --skill frontend-design -y -g"

# ─── JavaScript / TypeScript General ────────────────────────
header "📜 JavaScript / TypeScript"
install_skill "modern-javascript-patterns" \
    "npx skills add wshobson/agents --skill modern-javascript-patterns -y -g"

install_skill "javascript-testing-patterns" \
    "npx skills add wshobson/agents --skill javascript-testing-patterns -y -g"

# ─── Resumen ────────────────────────────────────────────────
header "📋 Resumen de instalación"
echo ""
echo -e "  ${GREEN}Angular${NC}         → components, signals, forms, routing, http, migration"
echo -e "  ${GREEN}Java${NC}            → spring-boot, architect"
echo -e "  ${GREEN}NestJS${NC}          → best-practices, expert"
echo -e "  ${GREEN}.NET Core${NC}       → backend-patterns, core-expert"
echo -e "  ${GREEN}Arquitectura${NC}    → patterns, ADR, C4, API design"
echo -e "  ${GREEN}Diseño Web${NC}      → web-guidelines, frontend-design"
echo -e "  ${GREEN}JS/TS${NC}           → modern-patterns, testing-patterns"
echo ""
log "¡Instalación completada! Los skills se activarán automáticamente en Amp."
echo ""
