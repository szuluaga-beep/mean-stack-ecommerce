#!/usr/bin/env pwsh

# Script para enriquecer issues con formato de historias de usuario
# Repositorio: szuluaga-beep/mean-stack-ecommerce

$OWNER = "szuluaga-beep"
$REPO = "mean-stack-ecommerce"

Write-Host "Enriqueciendo issues con formato de historias de usuario..." -ForegroundColor Yellow
Write-Host ""

# Array con información de cada issue
$issues = @(
    # SPRINT 1
    @{
        number = 1
        title = "1.1 Configurar repositorio Git y estructura inicial"
        role = "Desarrollador"
        action = "configurar el repositorio Git con estructura inicial"
        value = "tener una base sólida para el proyecto"
        scenarios = @(
            @{
                name = "Crear estructura de carpetas"
                given = "el repositorio está vacío"
                when = "creo las carpetas backend, frontend, docs"
                then = "la estructura está lista para desarrollo"
            },
            @{
                name = "Configurar .gitignore"
                given = "el repositorio está creado"
                when = "agrego .gitignore para Node.js"
                then = "los archivos node_modules y .env no se trackean"
            }
        )
        notes = @(
            "Crear ramas: main, develop, feature/*"
            "Configurar protección de rama main"
            "Requerimientos: 12.1"
        )
    },
    @{
        number = 2
        title = "1.2 Configurar entorno de desarrollo local"
        role = "Desarrollador"
        action = "configurar el entorno local con todas las herramientas"
        value = "poder desarrollar sin problemas de dependencias"
        scenarios = @(
            @{
                name = "Instalar dependencias globales"
                given = "tengo Windows con Node.js"
                when = "instalo Node.js, npm, MongoDB"
                then = "todas las herramientas están disponibles"
            },
            @{
                name = "Crear archivo .env"
                given = "el proyecto está clonado"
                when = "creo .env con variables de configuración"
                then = "la aplicación puede conectarse a MongoDB"
            }
        )
        notes = @(
            "Documentar requisitos del sistema en README"
            "Crear template .env.example"
            "Requerimientos: 12.1, 12.4"
        )
    },
    @{
        number = 3
        title = "1.3 Inicializar proyecto backend con NestJS"
        role = "Desarrollador Backend"
        action = "crear proyecto NestJS con estructura hexagonal"
        value = "tener una base escalable y mantenible"
        scenarios = @(
            @{
                name = "Crear proyecto NestJS"
                given = "tengo Node.js instalado"
                when = "ejecuto nest new backend"
                then = "se crea proyecto NestJS con estructura base"
            },
            @{
                name = "Configurar estructura hexagonal"
                given = "el proyecto NestJS está creado"
                when = "creo carpetas: domain, application, infrastructure"
                then = "la estructura hexagonal está lista"
            }
        )
        notes = @(
            "Instalar dependencias: Mongoose, JWT, Bcrypt, Class Validator"
            "Configurar tsconfig.json"
            "Requerimientos: 9.1"
        )
    },
    @{
        number = 4
        title = "1.4 Inicializar proyecto frontend con Angular"
        role = "Desarrollador Frontend"
        action = "crear proyecto Angular con Material Design"
        value = "tener una base moderna y responsive"
        scenarios = @(
            @{
                name = "Crear proyecto Angular"
                given = "tengo Node.js instalado"
                when = "ejecuto ng new frontend"
                then = "se crea proyecto Angular con estructura base"
            },
            @{
                name = "Instalar Angular Material"
                given = "el proyecto Angular está creado"
                when = "ejecuto ng add @angular/material"
                then = "Angular Material está disponible"
            }
        )
        notes = @(
            "Configurar estructura de carpetas"
            "Crear módulo compartido"
            "Requerimientos: 8.1"
        )
    },
    @{
        number = 5
        title = "1.5 Configurar Docker y Docker Compose"
        role = "DevOps Engineer"
        action = "crear Dockerfiles y docker-compose"
        value = "poder ejecutar la aplicación en contenedores"
        scenarios = @(
            @{
                name = "Crear Dockerfile para backend"
                given = "el proyecto backend está listo"
                when = "creo Dockerfile con Node.js"
                then = "puedo construir imagen Docker"
            },
            @{
                name = "Crear docker-compose.yml"
                given = "tengo Dockerfiles para backend y frontend"
                when = "creo docker-compose con servicios"
                then = "puedo ejecutar toda la aplicación con docker-compose up"
            }
        )
        notes = @(
            "Incluir servicio MongoDB"
            "Configurar variables de entorno"
            "Requerimientos: 12.4"
        )
    },
    @{
        number = 6
        title = "1.6 Documentar arquitectura y decisiones de diseño"
        role = "Arquitecto"
        action = "crear documentación de arquitectura hexagonal"
        value = "que el equipo entienda la estructura del proyecto"
        scenarios = @(
            @{
                name = "Crear documento de arquitectura"
                given = "el proyecto está estructurado"
                when = "documento la arquitectura hexagonal"
                then = "el equipo entiende la estructura"
            },
            @{
                name = "Documentar patrones de diseño"
                given = "se han usado patrones en el código"
                when = "documento los patrones utilizados"
                then = "el equipo sabe qué patrones usar"
            }
        )
        notes = @(
            "Incluir diagramas de componentes"
            "Crear guía de contribución"
            "Requerimientos: 12.5, 12.6"
        )
    }
)

# Función para crear body de issue
function Create-IssueBody {
    param(
        [string]$title,
        [string]$role,
        [string]$action,
        [string]$value,
        [array]$scenarios,
        [array]$notes
    )
    
    $body = "# $title`n`n"
    $body += "### 👤 Usuario`n"
    $body += "**Como** $role`n"
    $body += "**Quiero** $action`n"
    $body += "**Para** $value`n`n"
    $body += "---`n`n"
    $body += "### ✅ Criterios de Aceptación`n"
    
    foreach ($scenario in $scenarios) {
        $body += "- **Escenario:** $($scenario.name)`n"
        $body += "  - **Dado que** $($scenario.given)`n"
        $body += "  - **Cuando** $($scenario.when)`n"
        $body += "  - **Entonces** $($scenario.then)`n`n"
    }
    
    $body += "---`n`n"
    $body += "### 📋 Notas de Implementación`n"
    foreach ($note in $notes) {
        $body += "* $note`n"
    }
    
    return $body
}

# Procesar cada issue
foreach ($issue in $issues) {
    Write-Host "Actualizando issue #$($issue.number): $($issue.title)" -ForegroundColor Cyan
    
    $body = Create-IssueBody -title $issue.title -role $issue.role -action $issue.action `
                             -value $issue.value -scenarios $issue.scenarios -notes $issue.notes
    
    # Guardar body en archivo temporal
    $tempFile = "temp_body_$($issue.number).txt"
    $body | Out-File -FilePath $tempFile -Encoding UTF8
    
    # Actualizar issue
    gh issue edit $issue.number --repo "$OWNER/$REPO" --body-file $tempFile
    
    # Eliminar archivo temporal
    Remove-Item $tempFile
    
    Write-Host "✓ Issue #$($issue.number) actualizado" -ForegroundColor Green
}

Write-Host ""
Write-Host "Completado!" -ForegroundColor Green
