#!/usr/bin/env pwsh

# Script para crear labels e issues en GitHub Projects
# Repositorio: szuluaga-beep/mean-stack-ecommerce

$OWNER = "szuluaga-beep"
$REPO = "mean-stack-ecommerce"

Write-Host "Creando labels..." -ForegroundColor Yellow

# Labels por Sprint
for ($i = 1; $i -le 8; $i++) {
    gh label create "sprint-$i" --repo "$OWNER/$REPO" --color "0366d6" --description "Sprint $i" 2>$null
}

# Labels por Área
gh label create "backend" --repo "$OWNER/$REPO" --color "1f883d" --description "Backend" 2>$null
gh label create "frontend" --repo "$OWNER/$REPO" --color "a371f7" --description "Frontend" 2>$null
gh label create "devops" --repo "$OWNER/$REPO" --color "fbca04" --description "DevOps" 2>$null
gh label create "testing" --repo "$OWNER/$REPO" --color "d73a49" --description "Testing" 2>$null

# Labels por Módulo
gh label create "authentication" --repo "$OWNER/$REPO" --color "1f883d" --description "Authentication" 2>$null
gh label create "products" --repo "$OWNER/$REPO" --color "1f883d" --description "Products" 2>$null
gh label create "orders" --repo "$OWNER/$REPO" --color "1f883d" --description "Orders" 2>$null
gh label create "cart" --repo "$OWNER/$REPO" --color "a371f7" --description "Cart" 2>$null
gh label create "api" --repo "$OWNER/$REPO" --color "1f883d" --description "API" 2>$null
gh label create "database" --repo "$OWNER/$REPO" --color "1f883d" --description "Database" 2>$null
gh label create "middleware" --repo "$OWNER/$REPO" --color "1f883d" --description "Middleware" 2>$null
gh label create "security" --repo "$OWNER/$REPO" --color "d73a49" --description "Security" 2>$null
gh label create "ui" --repo "$OWNER/$REPO" --color "a371f7" --description "UI/UX" 2>$null
gh label create "routing" --repo "$OWNER/$REPO" --color "a371f7" --description "Routing" 2>$null

# Labels por Tipo
gh label create "setup" --repo "$OWNER/$REPO" --color "cccccc" --description "Setup" 2>$null
gh label create "integration" --repo "$OWNER/$REPO" --color "fbca04" --description "Integration" 2>$null
gh label create "performance" --repo "$OWNER/$REPO" --color "fbca04" --description "Performance" 2>$null
gh label create "e2e" --repo "$OWNER/$REPO" --color "d73a49" --description "E2E Tests" 2>$null
gh label create "production" --repo "$OWNER/$REPO" --color "fbca04" --description "Production" 2>$null
gh label create "docker" --repo "$OWNER/$REPO" --color "fbca04" --description "Docker" 2>$null
gh label create "presentation" --repo "$OWNER/$REPO" --color "0075ca" --description "Presentation" 2>$null

Write-Host "Labels creados" -ForegroundColor Green
Write-Host ""
Write-Host "Creando 40 issues..." -ForegroundColor Yellow
Write-Host ""

# SPRINT 1 - 6 issues
gh issue create --repo "$OWNER/$REPO" --title "1.1 Configurar repositorio Git y estructura inicial" --body "Configurar el repositorio Git con estructura inicial del proyecto." --label "sprint-1,setup,backend,frontend"
gh issue create --repo "$OWNER/$REPO" --title "1.2 Configurar entorno de desarrollo local" --body "Configurar el entorno local con todas las herramientas necesarias." --label "sprint-1,setup,devops"
gh issue create --repo "$OWNER/$REPO" --title "1.3 Inicializar proyecto backend con NestJS" --body "Crear proyecto NestJS con estructura hexagonal." --label "sprint-1,backend,setup"
gh issue create --repo "$OWNER/$REPO" --title "1.4 Inicializar proyecto frontend con Angular" --body "Crear proyecto Angular con Material Design." --label "sprint-1,frontend,setup"
gh issue create --repo "$OWNER/$REPO" --title "1.5 Configurar Docker y Docker Compose" --body "Crear Dockerfiles y docker-compose para toda la aplicación." --label "sprint-1,devops,docker"
gh issue create --repo "$OWNER/$REPO" --title "1.6 Documentar arquitectura y decisiones de diseño" --body "Crear documentación de arquitectura hexagonal y decisiones técnicas." --label "sprint-1,documentation"

# SPRINT 2 - 5 issues
gh issue create --repo "$OWNER/$REPO" --title "2.1.1 Crear entidad User en dominio" --body "Definir la entidad User con propiedades necesarias." --label "sprint-2,backend,authentication"
gh issue create --repo "$OWNER/$REPO" --title "2.1.2 Crear puerto IUserRepository" --body "Definir interfaz del repositorio de usuarios." --label "sprint-2,backend,authentication"
gh issue create --repo "$OWNER/$REPO" --title "2.1.3 Implementar adaptador MongoDB para UserRepository" --body "Implementar repositorio de usuarios con MongoDB." --label "sprint-2,backend,authentication,database"
gh issue create --repo "$OWNER/$REPO" --title "2.1.4 Crear servicio de autenticación (JWT + Bcrypt)" --body "Implementar lógica de autenticación con JWT y Bcrypt." --label "sprint-2,backend,authentication,security"
gh issue create --repo "$OWNER/$REPO" --title "2.1.5 Crear controlador de autenticación" --body "Crear endpoints de autenticación." --label "sprint-2,backend,authentication,api"

# SPRINT 3 - 4 issues
gh issue create --repo "$OWNER/$REPO" --title "2.2.1 Crear entidad Product en dominio" --body "Definir la entidad Product." --label "sprint-3,backend,products"
gh issue create --repo "$OWNER/$REPO" --title "2.2.2 Crear puerto IProductRepository" --body "Definir interfaz del repositorio de productos." --label "sprint-3,backend,products"
gh issue create --repo "$OWNER/$REPO" --title "2.2.3 Implementar adaptador MongoDB para ProductRepository" --body "Implementar repositorio de productos con MongoDB." --label "sprint-3,backend,products,database"
gh issue create --repo "$OWNER/$REPO" --title "2.2.4 Crear controlador de productos" --body "Crear endpoints de productos." --label "sprint-3,backend,products,api"

# SPRINT 4 - 5 issues
gh issue create --repo "$OWNER/$REPO" --title "2.3.1 Crear entidad Order en dominio" --body "Definir la entidad Order." --label "sprint-4,backend,orders"
gh issue create --repo "$OWNER/$REPO" --title "2.3.2 Crear puerto IOrderRepository" --body "Definir interfaz del repositorio de pedidos." --label "sprint-4,backend,orders"
gh issue create --repo "$OWNER/$REPO" --title "2.3.3 Implementar adaptador MongoDB para OrderRepository" --body "Implementar repositorio de pedidos con MongoDB." --label "sprint-4,backend,orders,database"
gh issue create --repo "$OWNER/$REPO" --title "2.3.4 Crear controlador de pedidos" --body "Crear endpoints de pedidos." --label "sprint-4,backend,orders,api"
gh issue create --repo "$OWNER/$REPO" --title "2.4 Implementar middleware y configuración global" --body "Crear middleware global para autenticación, logging y manejo de errores." --label "sprint-4,backend,middleware,security"

# SPRINT 5 - 2 issues
gh issue create --repo "$OWNER/$REPO" --title "3.1 Implementar módulo de autenticación (Frontend)" --body "Crear módulo de autenticación en Angular." --label "sprint-5,frontend,authentication"
gh issue create --repo "$OWNER/$REPO" --title "3.2 Implementar módulo de productos (Frontend)" --body "Crear módulo de catálogo de productos." --label "sprint-5,frontend,products"

# SPRINT 6 - 4 issues
gh issue create --repo "$OWNER/$REPO" --title "3.3 Implementar módulo de carrito (Frontend)" --body "Crear módulo de carrito de compras." --label "sprint-6,frontend,cart"
gh issue create --repo "$OWNER/$REPO" --title "3.4 Implementar módulo de pedidos (Frontend)" --body "Crear módulo de checkout y historial de pedidos." --label "sprint-6,frontend,orders"
gh issue create --repo "$OWNER/$REPO" --title "3.5 Implementar componentes compartidos y Material Design" --body "Crear componentes compartidos y configurar Material Design." --label "sprint-6,frontend,ui"
gh issue create --repo "$OWNER/$REPO" --title "3.6 Configurar enrutamiento y guards" --body "Configurar routing y guards de autorización." --label "sprint-6,frontend,routing"

# SPRINT 7 - 8 issues
gh issue create --repo "$OWNER/$REPO" --title "4.1 Integrar frontend con backend" --body "Conectar frontend y backend completamente." --label "sprint-7,integration"
gh issue create --repo "$OWNER/$REPO" --title "4.2 Optimizar rendimiento" --body "Optimizar rendimiento de frontend y backend." --label "sprint-7,performance"
gh issue create --repo "$OWNER/$REPO" --title "4.3 Implementar validación y seguridad" --body "Agregar validación de datos y medidas de seguridad." --label "sprint-7,security"
gh issue create --repo "$OWNER/$REPO" --title "5.1 Escribir pruebas unitarias e integración" --body "Crear suite completa de pruebas." --label "sprint-7,testing"
gh issue create --repo "$OWNER/$REPO" --title "5.2 Escribir pruebas E2E con Cypress" --body "Crear pruebas end-to-end." --label "sprint-7,testing,e2e"
gh issue create --repo "$OWNER/$REPO" --title "6.1 Preparar aplicación para producción" --body "Preparar la aplicación para despliegue." --label "sprint-7,devops,production"
gh issue create --repo "$OWNER/$REPO" --title "6.2 Desplegar en producción" --body "Desplegar aplicación en entorno de producción." --label "sprint-7,devops,production"
gh issue create --repo "$OWNER/$REPO" --title "7.1 Documentar proyecto y preparar portafolio" --body "Crear documentación completa y preparar portafolio." --label "sprint-7,documentation"

# SPRINT 8 - 2 issues
gh issue create --repo "$OWNER/$REPO" --title "8.1 Preparar presentación final" --body "Preparar presentación y demo del proyecto." --label "sprint-8,presentation"

Write-Host ""
Write-Host "Completado!" -ForegroundColor Green
Write-Host ""
Write-Host "Proximos pasos:" -ForegroundColor Yellow
Write-Host "1. Ve a: https://github.com/$OWNER/$REPO/projects"
Write-Host "2. Crea un nuevo proyecto o usa uno existente"
Write-Host "3. Organiza los issues en el tablero Kanban"
Write-Host "4. Comienza con Sprint 1"
Write-Host ""
