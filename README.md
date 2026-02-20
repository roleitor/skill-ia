# 🚀 Amp Skills Installer

Script automatizado para instalar skills de [skills.sh](https://skills.sh) en [Amp](https://ampcode.com), el agente de IA para desarrollo de software.

Los skills extienden las capacidades del agente con buenas prácticas, patrones de arquitectura y guías especializadas por tecnología.

## 📋 Skills incluidos

### 🅰️ Angular
| Skill | Fuente | Descripción |
|---|---|---|
| angular-component | [analogjs/angular-skills](https://skills.sh/analogjs/angular-skills/angular-component) | Buenas prácticas para componentes |
| angular-signals | [analogjs/angular-skills](https://skills.sh/analogjs/angular-skills/angular-signals) | Uso correcto de Signals |
| angular-forms | [analogjs/angular-skills](https://skills.sh/analogjs/angular-skills/angular-forms) | Formularios reactivos y template-driven |
| angular-routing | [analogjs/angular-skills](https://skills.sh/analogjs/angular-skills/angular-routing) | Routing, lazy loading, guards |
| angular-http | [analogjs/angular-skills](https://skills.sh/analogjs/angular-skills/angular-http) | HTTP client y manejo de APIs |
| angular-migration | [wshobson/agents](https://skills.sh/wshobson/agents/angular-migration) | Migración entre versiones de Angular |

### ☕ Java / Spring Boot
| Skill | Fuente | Descripción |
|---|---|---|
| java-spring-boot | [pluginagentmarketplace](https://skills.sh/pluginagentmarketplace/custom-plugin-java/java-spring-boot) | Desarrollo con Spring Boot |
| java-architect | [jeffallan/claude-skills](https://skills.sh/jeffallan/claude-skills/java-architect) | Arquitectura y patrones Java |

### 🐱 NestJS
| Skill | Fuente | Descripción |
|---|---|---|
| nestjs-best-practices | [kadajett/agent-nestjs-skills](https://skills.sh/kadajett/agent-nestjs-skills/nestjs-best-practices) | Mejores prácticas NestJS |
| nestjs-expert | [jeffallan/claude-skills](https://skills.sh/jeffallan/claude-skills/nestjs-expert) | Desarrollo experto en NestJS |

### 🔵 .NET Core / C#
| Skill | Fuente | Descripción |
|---|---|---|
| dotnet-backend-patterns | [wshobson/agents](https://skills.sh/wshobson/agents/dotnet-backend-patterns) | Patrones backend con .NET |
| dotnet-core-expert | [jeffallan/claude-skills](https://skills.sh/jeffallan/claude-skills/dotnet-core-expert) | Desarrollo experto en .NET Core |

### 🏗️ Arquitectura y Patrones
| Skill | Fuente | Descripción |
|---|---|---|
| architecture-patterns | [wshobson/agents](https://skills.sh/wshobson/agents/architecture-patterns) | DDD, CQRS, microservicios, clean architecture |
| architecture-decision-records | [wshobson/agents](https://skills.sh/wshobson/agents/architecture-decision-records) | Documentación de decisiones (ADR) |
| c4-architecture | [softaworks/agent-toolkit](https://skills.sh/softaworks/agent-toolkit/c4-architecture) | Diagramas C4 para documentar arquitectura |
| api-design-principles | [wshobson/agents](https://skills.sh/wshobson/agents/api-design-principles) | Principios de diseño REST y APIs |

### 🎨 Diseño Web y Frontend
| Skill | Fuente | Descripción |
|---|---|---|
| web-design-guidelines | [vercel-labs/agent-skills](https://skills.sh/vercel-labs/agent-skills/web-design-guidelines) | 100+ reglas de accesibilidad, performance y UX |
| frontend-design | [anthropics/skills](https://skills.sh/anthropics/skills/frontend-design) | Guías de diseño frontend por Anthropic |

### 📜 JavaScript / TypeScript
| Skill | Fuente | Descripción |
|---|---|---|
| modern-javascript-patterns | [wshobson/agents](https://skills.sh/wshobson/agents/modern-javascript-patterns) | Patrones modernos de JavaScript |
| javascript-testing-patterns | [wshobson/agents](https://skills.sh/wshobson/agents/javascript-testing-patterns) | Patrones de testing JS/TS |

## ⚙️ Requisitos

- [Node.js](https://nodejs.org/) v18+
- [npx](https://www.npmjs.com/package/npx) (incluido con Node.js)
- [Amp](https://ampcode.com) instalado

## 🚀 Instalación

```bash
git clone https://github.com/<tu-usuario>/amp-skills-installer.git
cd amp-skills-installer
chmod +x install_skills.sh
./install_skills.sh
```

## 📦 Instalación manual

Si prefieres instalar skills individuales:

```bash
# Angular
npx skills add analogjs/angular-skills -y -g

# Java
npx skills add pluginagentmarketplace/custom-plugin-java -y -g

# NestJS
npx skills add kadajett/agent-nestjs-skills -y -g

# .NET Core
npx skills add wshobson/agents --skill dotnet-backend-patterns -y -g

# Arquitectura
npx skills add wshobson/agents --skill architecture-patterns -y -g

# Diseño Web
npx skills add vercel-labs/agent-skills --skill web-design-guidelines -y -g
```

## 🔍 Buscar más skills

```bash
npx skills find <búsqueda>
```

Explora el directorio completo en [skills.sh](https://skills.sh)

## 📝 ¿Cómo funcionan los skills?

Los skills son paquetes de instrucciones que el agente de IA carga automáticamente cuando detecta una tarea relevante. No interfieren entre sí — solo se activan cuando corresponde.

```
┌─────────────────────────────────────────┐
│  Tarea: "Crear componente Angular"      │
│                                         │
│  → Skill activado: angular-component    │
│  → Aplica buenas prácticas              │
│  → Genera código optimizado             │
└─────────────────────────────────────────┘
```

## 🤝 Contribuir

1. Fork del repositorio
2. Crear rama: `git checkout -b feature/nuevo-skill`
3. Agregar el skill en `install_skills.sh`
4. Actualizar este README
5. Pull request

## 📄 Licencia

MIT

---

⭐ Si te resulta útil, dale una estrella al repo.
