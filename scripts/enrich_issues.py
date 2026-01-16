#!/usr/bin/env python3
"""
Script para enriquecer issues con formato de historias de usuario
Repositorio: szuluaga-beep/mean-stack-ecommerce
"""

import subprocess
import json
import os
import tempfile

OWNER = "szuluaga-beep"
REPO = "mean-stack-ecommerce"

# Datos de los issues
ISSUES_DATA = {
    # SPRINT 1
    1: {
        "title": "1.1 Configurar repositorio Git y estructura inicial",
        "role": "Desarrollador",
        "action": "configurar el repositorio Git con estructura inicial",
        "value": "tener una base sólida para el proyecto",
        "scenarios": [
            {
                "name": "Crear estructura de carpetas",
                "given": "el repositorio está vacío",
                "when": "creo las carpetas backend, frontend, docs",
                "then": "la estructura está lista para desarrollo"
            },
            {
                "name": "Configurar .gitignore",
                "given": "el repositorio está creado",
                "when": "agrego .gitignore para Node.js",
                "then": "los archivos node_modules y .env no se trackean"
            }
        ],
        "notes": [
            "Crear ramas: main, develop, feature/*",
            "Configurar protección de rama main",
            "Requerimientos: 12.1"
        ]
    },
    2: {
        "title": "1.2 Configurar entorno de desarrollo local",
        "role": "Desarrollador",
        "action": "configurar el entorno local con todas las herramientas",
        "value": "poder desarrollar sin problemas de dependencias",
        "scenarios": [
            {
                "name": "Instalar dependencias globales",
                "given": "tengo Windows con Node.js",
                "when": "instalo Node.js, npm, MongoDB",
                "then": "todas las herramientas están disponibles"
            },
            {
                "name": "Crear archivo .env",
                "given": "el proyecto está clonado",
                "when": "creo .env con variables de configuración",
                "then": "la aplicación puede conectarse a MongoDB"
            }
        ],
        "notes": [
            "Documentar requisitos del sistema en README",
            "Crear template .env.example",
            "Requerimientos: 12.1, 12.4"
        ]
    },
    3: {
        "title": "1.3 Inicializar proyecto backend con NestJS",
        "role": "Desarrollador Backend",
        "action": "crear proyecto NestJS con estructura hexagonal",
        "value": "tener una base escalable y mantenible",
        "scenarios": [
            {
                "name": "Crear proyecto NestJS",
                "given": "tengo Node.js instalado",
                "when": "ejecuto nest new backend",
                "then": "se crea proyecto NestJS con estructura base"
            },
            {
                "name": "Configurar estructura hexagonal",
                "given": "el proyecto NestJS está creado",
                "when": "creo carpetas: domain, application, infrastructure",
                "then": "la estructura hexagonal está lista"
            }
        ],
        "notes": [
            "Instalar dependencias: Mongoose, JWT, Bcrypt, Class Validator",
            "Configurar tsconfig.json",
            "Requerimientos: 9.1"
        ]
    },
    4: {
        "title": "1.4 Inicializar proyecto frontend con Angular",
        "role": "Desarrollador Frontend",
        "action": "crear proyecto Angular con Material Design",
        "value": "tener una base moderna y responsive",
        "scenarios": [
            {
                "name": "Crear proyecto Angular",
                "given": "tengo Node.js instalado",
                "when": "ejecuto ng new frontend",
                "then": "se crea proyecto Angular con estructura base"
            },
            {
                "name": "Instalar Angular Material",
                "given": "el proyecto Angular está creado",
                "when": "ejecuto ng add @angular/material",
                "then": "Angular Material está disponible"
            }
        ],
        "notes": [
            "Configurar estructura de carpetas",
            "Crear módulo compartido",
            "Requerimientos: 8.1"
        ]
    },
    5: {
        "title": "1.5 Configurar Docker y Docker Compose",
        "role": "DevOps Engineer",
        "action": "crear Dockerfiles y docker-compose",
        "value": "poder ejecutar la aplicación en contenedores",
        "scenarios": [
            {
                "name": "Crear Dockerfile para backend",
                "given": "el proyecto backend está listo",
                "when": "creo Dockerfile con Node.js",
                "then": "puedo construir imagen Docker"
            },
            {
                "name": "Crear docker-compose.yml",
                "given": "tengo Dockerfiles para backend y frontend",
                "when": "creo docker-compose con servicios",
                "then": "puedo ejecutar toda la aplicación con docker-compose up"
            }
        ],
        "notes": [
            "Incluir servicio MongoDB",
            "Configurar variables de entorno",
            "Requerimientos: 12.4"
        ]
    },
    6: {
        "title": "1.6 Documentar arquitectura y decisiones de diseño",
        "role": "Arquitecto",
        "action": "crear documentación de arquitectura hexagonal",
        "value": "que el equipo entienda la estructura del proyecto",
        "scenarios": [
            {
                "name": "Crear documento de arquitectura",
                "given": "el proyecto está estructurado",
                "when": "documento la arquitectura hexagonal",
                "then": "el equipo entiende la estructura"
            },
            {
                "name": "Documentar patrones de diseño",
                "given": "se han usado patrones en el código",
                "when": "documento los patrones utilizados",
                "then": "el equipo sabe qué patrones usar"
            }
        ],
        "notes": [
            "Incluir diagramas de componentes",
            "Crear guía de contribución",
            "Requerimientos: 12.5, 12.6"
        ]
    }
}

def create_issue_body(data):
    """Crea el body de un issue en formato de historia de usuario"""
    body = f"# {data['title']}\n\n"
    body += "### 👤 Usuario\n"
    body += f"**Como** {data['role']}\n"
    body += f"**Quiero** {data['action']}\n"
    body += f"**Para** {data['value']}\n\n"
    body += "---\n\n"
    body += "### ✅ Criterios de Aceptación\n"
    
    for scenario in data['scenarios']:
        body += f"- **Escenario:** {scenario['name']}\n"
        body += f"  - **Dado que** {scenario['given']}\n"
        body += f"  - **Cuando** {scenario['when']}\n"
        body += f"  - **Entonces** {scenario['then']}\n\n"
    
    body += "---\n\n"
    body += "### 📋 Notas de Implementación\n"
    for note in data['notes']:
        body += f"* {note}\n"
    
    return body

def update_issue(issue_number, body):
    """Actualiza un issue con el body proporcionado"""
    try:
        # Crear archivo temporal
        with tempfile.NamedTemporaryFile(mode='w', suffix='.txt', delete=False, encoding='utf-8') as f:
            f.write(body)
            temp_file = f.name
        
        # Ejecutar comando gh
        cmd = [
            'gh', 'issue', 'edit', str(issue_number),
            '--repo', f'{OWNER}/{REPO}',
            '--body-file', temp_file
        ]
        
        result = subprocess.run(cmd, capture_output=True, text=True)
        
        # Limpiar archivo temporal
        os.unlink(temp_file)
        
        if result.returncode == 0:
            print(f"✓ Issue #{issue_number} actualizado")
            return True
        else:
            print(f"✗ Error actualizando issue #{issue_number}: {result.stderr}")
            return False
    except Exception as e:
        print(f"✗ Error: {e}")
        return False

def main():
    print("Enriqueciendo issues con formato de historias de usuario...")
    print()
    
    success_count = 0
    for issue_number, data in ISSUES_DATA.items():
        print(f"Actualizando issue #{issue_number}: {data['title']}")
        body = create_issue_body(data)
        if update_issue(issue_number, body):
            success_count += 1
    
    print()
    print(f"Completado! {success_count}/{len(ISSUES_DATA)} issues actualizados")

if __name__ == "__main__":
    main()
