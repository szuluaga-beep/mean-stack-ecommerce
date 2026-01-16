# MEAN Stack Ecommerce - Proyecto Final

Aplicación de ecommerce full-stack construida con MEAN Stack (MongoDB, Express, Angular, Node.js) siguiendo arquitectura hexagonal.

## 📋 Descripción

Este es el proyecto final del programa JavaScript MEAN Mastery, que demuestra dominio de:
- Backend avanzado con NestJS
- Frontend moderno con Angular y Material Design
- Base de datos con MongoDB
- Despliegue en producción
- Pruebas de nivel empresarial
- Prácticas de seguridad y rendimiento

## 🏗️ Estructura del Monorepo

```
mean-stack-ecommerce/
├── backend/                 # API REST con NestJS
├── frontend/                # Aplicación Angular
├── docs/                    # Documentación del proyecto
├── .github/                 # Configuración de GitHub (workflows, etc)
├── docker-compose.yml       # Orquestación local
└── README.md
```

## 🚀 Inicio Rápido

### Requisitos Previos
- Node.js 18+
- npm o yarn
- MongoDB local o MongoDB Atlas
- Docker y Docker Compose (opcional)

### Instalación Local

```bash
# Clonar repositorio
git clone https://github.com/szuluaga-beep/mean-stack-ecommerce.git
cd mean-stack-ecommerce

# Instalar dependencias del backend
cd backend
npm install

# Instalar dependencias del frontend
cd ../frontend
npm install
```

### Ejecutar en Desarrollo

```bash
# Terminal 1: Backend
cd backend
npm run start:dev

# Terminal 2: Frontend
cd frontend
ng serve
```

## 📚 Documentación

- [Requerimientos](./docs/REQUIREMENTS.md)
- [Arquitectura](./docs/ARCHITECTURE.md)
- [Guía de Configuración](./docs/SETUP.md)
- [API Documentation](./docs/API.md)

## 🧪 Pruebas

```bash
# Backend - Pruebas unitarias
cd backend
npm run test

# Backend - Pruebas de integración
npm run test:integration

# Frontend - Pruebas unitarias
cd frontend
ng test

# E2E Tests
npm run e2e
```

## 🐳 Docker

```bash
# Ejecutar con Docker Compose
docker-compose up

# Acceder a la aplicación
# Frontend: http://localhost:4200
# Backend: http://localhost:3000
# MongoDB: localhost:27017
```

## 📦 Tecnologías

### Backend
- NestJS
- Mongoose
- JWT
- Bcrypt
- Jest

### Frontend
- Angular 16+
- Angular Material
- RxJS
- Jasmine/Karma

### DevOps
- Docker
- Docker Compose
- GitHub Actions
- MongoDB

## 📝 Licencia

MIT

## 👤 Autor

Steven Zuluaga

## 🔗 Enlaces

- [Repositorio](https://github.com/szuluaga-beep/mean-stack-ecommerce)
- [Issues](https://github.com/szuluaga-beep/mean-stack-ecommerce/issues)
- [Project](https://github.com/users/szuluaga-beep/projects/6)
- [Discussions](https://github.com/szuluaga-beep/mean-stack-ecommerce/discussions)
