# Documento de Diseño: Proyecto Final MEAN Stack - Ecommerce

## Descripción General

El Proyecto Final MEAN Stack es una aplicación de ecommerce full-stack que implementa arquitectura hexagonal tanto en el backend como en el frontend. La arquitectura hexagonal (también conocida como puertos y adaptadores) proporciona una separación clara entre la lógica de negocio y las dependencias externas, facilitando pruebas, mantenibilidad y escalabilidad.

La aplicación consta de:
- **Backend**: API REST construida con NestJS siguiendo arquitectura hexagonal
- **Frontend**: Aplicación Angular con arquitectura hexagonal y Material Design
- **Base de Datos**: MongoDB para persistencia de datos
- **Despliegue**: Entorno de producción con CI/CD automatizado

## Arquitectura del Sistema

### Diagrama de Arquitectura General

```
┌─────────────────────────────────────────────────────────────────┐
│                        CLIENTE (Navegador)                       │
└────────────────────────────┬────────────────────────────────────┘
                             │
                    HTTPS/REST API
                             │
┌────────────────────────────▼────────────────────────────────────┐
│                    FRONTEND (Angular)                            │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │         Presentación (Componentes Material Design)       │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Adaptadores (HTTP, LocalStorage, Routing)            │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Puertos (Servicios de Dominio)                        │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Lógica de Negocio (Casos de Uso)                      │   │
│  └──────────────────────────────────────────────────────────┘   │
└────────────────────────────┬────────────────────────────────────┘
                             │
                    HTTPS/REST API
                             │
┌────────────────────────────▼────────────────────────────────────┐
│                    BACKEND (NestJS)                              │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Adaptadores (HTTP Controllers, Middleware)           │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Puertos (Interfaces de Repositorio, Servicios)       │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Lógica de Negocio (Entidades, Casos de Uso)          │   │
│  └──────────────────────────────────────────────────────────┘   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │    Adaptadores (MongoDB, JWT, Logging)                  │   │
│  └──────────────────────────────────────────────────────────┘   │
└────────────────────────────┬────────────────────────────────────┘
                             │
                        MongoDB
                             │
┌────────────────────────────▼────────────────────────────────────┐
│                    BASE DE DATOS (MongoDB)                       │
│  - Colección: usuarios                                           │
│  - Colección: productos                                          │
│  - Colección: carritos                                           │
│  - Colección: pedidos                                            │
└─────────────────────────────────────────────────────────────────┘
```

## Arquitectura Hexagonal - Conceptos Clave

### Principios de Arquitectura Hexagonal

1. **Independencia de Frameworks**: La lógica de negocio no depende de frameworks específicos
2. **Testabilidad**: Fácil de probar sin dependencias externas
3. **Flexibilidad**: Cambiar adaptadores sin afectar la lógica de negocio
4. **Mantenibilidad**: Código organizado y fácil de entender

### Capas de la Arquitectura Hexagonal

#### Capa 1: Dominio (Núcleo)
- Entidades de negocio
- Reglas de negocio
- Casos de uso
- Interfaces (puertos)

#### Capa 2: Puertos
- Interfaces que definen contratos
- Adaptadores de entrada (primarios)
- Adaptadores de salida (secundarios)

#### Capa 3: Adaptadores
- Implementaciones concretas de puertos
- Controllers HTTP
- Repositorios de base de datos
- Servicios externos

## Arquitectura Backend (NestJS)

### Estructura de Carpetas Backend

```
backend/
├── src/
│   ├── domain/                    # Capa de Dominio
│   │   ├── entities/              # Entidades de negocio
│   │   │   ├── user.entity.ts
│   │   │   ├── product.entity.ts
│   │   │   ├── cart.entity.ts
│   │   │   └── order.entity.ts
│   │   ├── ports/                 # Interfaces (Puertos)
│   │   │   ├── user.repository.ts
│   │   │   ├── product.repository.ts
│   │   │   ├── order.repository.ts
│   │   │   └── auth.service.ts
│   │   └── use-cases/             # Casos de Uso
│   │       ├── auth/
│   │       ├── products/
│   │       ├── cart/
│   │       └── orders/
│   │
│   ├── application/               # Capa de Aplicación
│   │   ├── dto/                   # Data Transfer Objects
│   │   ├── services/              # Servicios de Aplicación
│   │   └── mappers/               # Mappers de Dominio a DTO
│   │
│   ├── infrastructure/            # Capa de Infraestructura
│   │   ├── adapters/              # Adaptadores
│   │   │   ├── http/              # Controllers HTTP
│   │   │   ├── persistence/       # Repositorios MongoDB
│   │   │   ├── auth/              # JWT, Bcrypt
│   │   │   └── logging/           # Sistema de Logging
│   │   ├── config/                # Configuración
│   │   └── middleware/            # Middleware HTTP
│   │
│   ├── app.module.ts
│   └── main.ts
│
├── test/                          # Pruebas
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
└── package.json
```

### Componentes Backend

#### Entidades de Dominio

- **User**: id, email, password (hash), nombre, rol (admin/comprador), fecha_creación
- **Product**: id, nombre, descripción, precio, cantidad_stock, categoría, imagen_url, fecha_creación
- **Cart**: id, usuario_id, productos (array de {producto_id, cantidad}), fecha_creación
- **Order**: id, usuario_id, productos (array de {producto_id, cantidad, precio}), dirección_envío, estado, total, fecha_creación

#### Puertos (Interfaces)

```typescript
// UserRepository (Puerto)
interface IUserRepository {
  findById(id: string): Promise<User>;
  findByEmail(email: string): Promise<User>;
  create(user: User): Promise<User>;
  update(user: User): Promise<User>;
}

// ProductRepository (Puerto)
interface IProductRepository {
  findAll(filters?: ProductFilters): Promise<Product[]>;
  findById(id: string): Promise<Product>;
  create(product: Product): Promise<Product>;
  update(product: Product): Promise<Product>;
  delete(id: string): Promise<void>;
}

// OrderRepository (Puerto)
interface IOrderRepository {
  findById(id: string): Promise<Order>;
  findByUserId(userId: string): Promise<Order[]>;
  create(order: Order): Promise<Order>;
  update(order: Order): Promise<Order>;
}

// AuthService (Puerto)
interface IAuthService {
  hashPassword(password: string): Promise<string>;
  comparePassword(password: string, hash: string): Promise<boolean>;
  generateToken(userId: string, role: string): string;
  validateToken(token: string): {userId: string, role: string};
}
```

#### Adaptadores

- **HTTP Controllers**: Endpoints REST para cada recurso
- **MongoDB Repositories**: Implementación de puertos con Mongoose
- **JWT Auth**: Autenticación basada en tokens
- **Logging**: Sistema centralizado de logs

## Arquitectura Frontend (Angular)

### Estructura de Carpetas Frontend

```
frontend/
├── src/
│   ├── app/
│   │   ├── domain/                # Capa de Dominio
│   │   │   ├── models/            # Modelos de negocio
│   │   │   │   ├── user.model.ts
│   │   │   │   ├── product.model.ts
│   │   │   │   ├── cart.model.ts
│   │   │   │   └── order.model.ts
│   │   │   ├── ports/             # Interfaces (Puertos)
│   │   │   │   ├── user.service.ts
│   │   │   │   ├── product.service.ts
│   │   │   │   ├── cart.service.ts
│   │   │   │   └── order.service.ts
│   │   │   └── use-cases/         # Casos de Uso
│   │   │       ├── auth/
│   │   │       ├── products/
│   │   │       ├── cart/
│   │   │       └── orders/
│   │   │
│   │   ├── application/           # Capa de Aplicación
│   │   │   ├── services/          # Servicios de Aplicación
│   │   │   ├── state/             # Estado (NgRx o similar)
│   │   │   └── mappers/           # Mappers
│   │   │
│   │   ├── infrastructure/        # Capa de Infraestructura
│   │   │   ├── adapters/          # Adaptadores
│   │   │   │   ├── http/          # HTTP Client
│   │   │   │   ├── storage/       # LocalStorage
│   │   │   │   └── routing/       # Routing
│   │   │   ├── config/            # Configuración
│   │   │   └── interceptors/      # HTTP Interceptors
│   │   │
│   │   ├── presentation/          # Capa de Presentación
│   │   │   ├── components/        # Componentes Angular
│   │   │   │   ├── auth/
│   │   │   │   ├── products/
│   │   │   │   ├── cart/
│   │   │   │   └── orders/
│   │   │   ├── pages/             # Páginas
│   │   │   ├── shared/            # Componentes compartidos
│   │   │   └── material/          # Configuración Material Design
│   │   │
│   │   └── app.module.ts
│   │
│   ├── assets/                    # Recursos estáticos
│   ├── styles/                    # Estilos globales
│   └── main.ts
│
├── test/                          # Pruebas
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
└── package.json
```

### Componentes Frontend

#### Modelos de Dominio

```typescript
// User Model
interface User {
  id: string;
  email: string;
  nombre: string;
  rol: 'admin' | 'comprador';
  fechaCreacion: Date;
}

// Product Model
interface Product {
  id: string;
  nombre: string;
  descripcion: string;
  precio: number;
  cantidadStock: number;
  categoria: string;
  imagenUrl: string;
  fechaCreacion: Date;
}

// Cart Model
interface Cart {
  id: string;
  usuarioId: string;
  productos: CartItem[];
  fechaCreacion: Date;
}

interface CartItem {
  productoId: string;
  cantidad: number;
  producto?: Product;
}

// Order Model
interface Order {
  id: string;
  usuarioId: string;
  productos: OrderItem[];
  direccionEnvio: ShippingAddress;
  estado: 'Pendiente' | 'Procesando' | 'Enviado' | 'Entregado' | 'Cancelado';
  total: number;
  fechaCreacion: Date;
}

interface OrderItem {
  productoId: string;
  cantidad: number;
  precio: number;
}

interface ShippingAddress {
  nombreCompleto: string;
  direccion: string;
  ciudad: string;
  codigoPostal: string;
  telefono: string;
}
```

#### Puertos (Interfaces de Servicios)

```typescript
// UserService (Puerto)
interface IUserService {
  login(email: string, password: string): Observable<{token: string, user: User}>;
  register(email: string, password: string, nombre: string): Observable<User>;
  logout(): void;
  getCurrentUser(): Observable<User>;
}

// ProductService (Puerto)
interface IProductService {
  getProducts(filters?: ProductFilters): Observable<Product[]>;
  getProductById(id: string): Observable<Product>;
  createProduct(product: Product): Observable<Product>;
  updateProduct(product: Product): Observable<Product>;
  deleteProduct(id: string): Observable<void>;
}

// CartService (Puerto)
interface ICartService {
  getCart(): Observable<Cart>;
  addToCart(productoId: string, cantidad: number): Observable<Cart>;
  removeFromCart(productoId: string): Observable<Cart>;
  updateCartItem(productoId: string, cantidad: number): Observable<Cart>;
  clearCart(): Observable<void>;
}

// OrderService (Puerto)
interface IOrderService {
  getOrders(): Observable<Order[]>;
  getOrderById(id: string): Observable<Order>;
  createOrder(order: Order): Observable<Order>;
  updateOrderStatus(orderId: string, status: string): Observable<Order>;
}
```

#### Adaptadores

- **HTTP Client**: Comunicación con API backend
- **LocalStorage**: Almacenamiento de carrito y preferencias
- **Angular Router**: Navegación entre páginas
- **Material Design**: Componentes UI

### Diseño de Interfaz de Usuario (UI/UX)

#### Estructura de Componentes

**Componentes de Presentación (Dumb Components)**:
- ProductCardComponent: Tarjeta de producto con imagen, nombre, precio
- OrderItemComponent: Elemento de pedido en lista
- CartItemComponent: Elemento del carrito
- NotificationComponent: Notificaciones de éxito/error

**Componentes Contenedores (Smart Components)**:
- ProductListComponent: Gestiona lista de productos con filtros
- CartComponent: Gestiona estado del carrito
- CheckoutComponent: Gestiona flujo de checkout
- OrderHistoryComponent: Gestiona historial de pedidos

**Componentes Compartidos**:
- HeaderComponent: Navegación principal, usuario, carrito
- FooterComponent: Enlaces y información
- NavbarComponent: Menú de navegación
- LoadingComponent: Indicador de carga
- ErrorComponent: Mensajes de error

#### Diseño Responsivo

**Breakpoints**:
- Mobile: < 600px
- Tablet: 600px - 960px
- Desktop: > 960px

**Estrategia**:
- Mobile-first approach
- Flexbox y CSS Grid para layouts
- Material Design breakpoints
- Imágenes responsivas con lazy loading

#### Paleta de Colores y Tipografía

**Material Design Theme**:
- Color primario: Azul (Material Blue)
- Color secundario: Naranja (Material Orange)
- Colores de estado: Verde (éxito), Rojo (error), Amarillo (advertencia)
- Tipografía: Roboto (Material Design estándar)

#### Flujos de Navegación

**Flujo de Comprador**:
1. Home → Catálogo (con búsqueda/filtros)
2. Producto → Detalles
3. Agregar al carrito → Carrito
4. Checkout → Confirmación
5. Historial de pedidos

**Flujo de Administrador**:
1. Home → Dashboard
2. Gestión de productos (CRUD)
3. Gestión de pedidos (ver, cambiar estado)
4. Reportes (opcional)

## Modelos de Base de Datos (MongoDB)

### Colección: usuarios

```javascript
{
  _id: ObjectId,
  email: String (unique, indexed),
  password: String (hash),
  nombre: String,
  rol: String (enum: ['admin', 'comprador']),
  fechaCreacion: Date,
  fechaActualizacion: Date
}
```

### Colección: productos

```javascript
{
  _id: ObjectId,
  nombre: String (indexed),
  descripcion: String,
  precio: Number,
  cantidadStock: Number (indexed),
  categoria: String (indexed),
  imagenUrl: String,
  fechaCreacion: Date,
  fechaActualizacion: Date
}
```

### Colección: carritos

```javascript
{
  _id: ObjectId,
  usuarioId: ObjectId (indexed, foreign key),
  productos: [
    {
      productoId: ObjectId (indexed),
      cantidad: Number
    }
  ],
  fechaCreacion: Date,
  fechaActualizacion: Date
}
```

### Colección: pedidos

```javascript
{
  _id: ObjectId,
  usuarioId: ObjectId (indexed, foreign key),
  numeroPedido: String (unique, indexed),
  productos: [
    {
      productoId: ObjectId,
      cantidad: Number,
      precio: Number
    }
  ],
  direccionEnvio: {
    nombreCompleto: String,
    direccion: String,
    ciudad: String,
    codigoPostal: String,
    telefono: String
  },
  estado: String (enum: ['Pendiente', 'Procesando', 'Enviado', 'Entregado', 'Cancelado'], indexed),
  total: Number,
  fechaCreacion: Date,
  fechaActualizacion: Date
}
```

## Flujos de Datos Principales

### Flujo de Autenticación

```
Usuario → Login Form → AuthComponent → AuthService (Puerto)
  → HTTP Adapter → Backend API → AuthController
  → AuthUseCase → UserRepository (Puerto) → MongoDB Adapter
  → MongoDB → Response → Frontend → LocalStorage + State
```

### Flujo de Compra

```
Usuario → Catálogo → ProductComponent → ProductService (Puerto)
  → HTTP Adapter → Backend API → ProductController
  → ProductRepository (Puerto) → MongoDB Adapter → MongoDB
  → Response → Frontend → Display Products

Usuario → Add to Cart → CartComponent → CartService (Puerto)
  → LocalStorage Adapter → Update Cart State

Usuario → Checkout → CheckoutComponent → OrderService (Puerto)
  → HTTP Adapter → Backend API → OrderController
  → OrderUseCase → OrderRepository (Puerto) → MongoDB Adapter
  → MongoDB → Response → Frontend → Order Confirmation
```

## Patrones de Diseño

### Backend

- **Repository Pattern**: Abstracción de acceso a datos
- **Dependency Injection**: Inyección de dependencias con NestJS
- **Service Layer**: Lógica de negocio separada
- **DTO Pattern**: Transferencia de datos entre capas
- **Middleware**: Autenticación, logging, validación

### Frontend

- **Smart/Dumb Components**: Componentes contenedores y presentacionales
- **Service Layer**: Servicios para lógica de negocio
- **Dependency Injection**: Inyección de dependencias de Angular
- **Observable Pattern**: Manejo de datos asincronos con RxJS
- **Guards**: Protección de rutas

## Tecnologías y Librerías

### Backend

- **NestJS**: Framework principal
- **Mongoose**: ODM para MongoDB
- **JWT**: Autenticación
- **Bcrypt**: Hash de contraseñas
- **Class Validator**: Validación de datos
- **Winston**: Logging
- **Jest**: Testing

### Frontend

- **Angular 16+**: Framework principal
- **Angular Material**: Componentes UI
- **RxJS**: Programación reactiva
- **HttpClient**: Comunicación HTTP
- **Jasmine/Karma**: Testing unitario
- **Cypress**: Testing E2E

### DevOps

- **Docker**: Containerización
- **Docker Compose**: Orquestación local
- **GitHub Actions**: CI/CD
- **Heroku/AWS**: Despliegue en producción
- **MongoDB Atlas**: Base de datos en la nube

## Consideraciones de Seguridad

1. **Autenticación**: JWT con expiración de 24 horas
   - Tokens generados al login/registro
   - Validación en cada solicitud protegida
   - Invalidación al logout

2. **Autorización**: Validación de roles en cada endpoint
   - Middleware de autenticación en NestJS
   - Guards de Angular para rutas protegidas
   - Verificación de rol en endpoints sensibles

3. **Validación de Entrada**: Sanitización y validación en backend
   - DTOs con class-validator en NestJS
   - Sanitización de strings para prevenir XSS
   - Validación de tipos de datos y formatos

4. **Contraseñas**: Hashing con bcrypt
   - Mínimo 8 caracteres, mayúscula, minúscula, número
   - Nunca almacenar en texto plano
   - Comparación segura en autenticación

5. **HTTPS**: Encriptación en tránsito
   - Certificado SSL/TLS en producción
   - Redirección HTTP → HTTPS
   - Headers de seguridad (HSTS, X-Frame-Options, etc.)

6. **CORS**: Configuración restrictiva
   - Origen permitido configurado en variables de entorno
   - Métodos HTTP permitidos limitados
   - Credenciales solo cuando sea necesario

7. **Rate Limiting**: Protección contra ataques de fuerza bruta
   - Límite de intentos de login
   - Límite de solicitudes por IP
   - Implementado en middleware

8. **Logging**: Registro de eventos sin datos sensibles
   - Exclusión de contraseñas, tokens, datos de tarjetas
   - Registro de intentos de acceso no autorizado
   - Timestamps y contexto de solicitud

## Consideraciones de Rendimiento

1. **Índices de Base de Datos**: En campos frecuentemente consultados
2. **Paginación**: Límite de 20 elementos por página
3. **Caché**: HTTP caching y caché de consultas
4. **Lazy Loading**: Carga perezosa de imágenes y módulos
5. **Compresión**: Compresión de assets
6. **CDN**: Distribución de contenido estático

## Especificaciones de Rendimiento (SLA)

### Frontend
- Carga inicial de página: < 3 segundos en conexión 4G
- Respuesta a interacciones del usuario: < 100ms
- Lazy loading de imágenes y módulos para optimizar bundle

### Backend
- Respuesta de API para consultas típicas: < 500ms
- Respuesta de base de datos: < 200ms
- Paginación por defecto: 20 elementos por página

### Despliegue
- Escalado automático bajo carga alta
- Caché HTTP configurado para assets estáticos
- Compresión gzip en respuestas de API

## Flujos de Validación y Seguridad

### Validación de Entrada

**En el Backend (NestJS)**:
- Validación de DTOs con class-validator
- Sanitización de strings para prevenir XSS
- Validación de tipos de datos
- Validación de formato de email
- Validación de fortaleza de contraseña (mínimo 8 caracteres, mayúscula, minúscula, número)

**En el Frontend (Angular)**:
- Validación de formularios en tiempo real
- Validación de tipos de datos
- Mensajes de error descriptivos

### Manejo de Autorización

**Roles y Permisos**:
- **Administrador**: Crear, actualizar, eliminar productos; ver todos los pedidos; cambiar estado de pedidos
- **Comprador**: Ver catálogo; agregar al carrito; crear pedidos; ver propios pedidos

**Implementación**:
- Guards de Angular para proteger rutas
- Middleware de autenticación en NestJS
- Validación de rol en cada endpoint sensible
- Tokens JWT con información de rol

### Gestión de Sesiones

- Tokens JWT válidos por 24 horas
- Invalidación de token al cerrar sesión
- Manejo de tokens expirados (respuesta 401)
- Refresh de token automático si es necesario

## Integridad Referencial y Consistencia de Datos

### Eliminación de Productos
- Cuando se elimina un producto, se remueve de:
  - Catálogo disponible
  - Carritos activos
  - Pedidos (se marca como eliminado pero se mantiene referencia)

### Cancelación de Pedidos
- Cuando se cancela un pedido:
  - Estado cambia a "Cancelado"
  - Stock de productos se restaura
  - Información del pedido se mantiene para auditoría

### Eliminación de Usuarios
- Eliminación suave (soft delete) para mantener integridad referencial
- Pedidos se mantienen asociados al usuario eliminado
- Datos personales se pueden anonimizar

## Configuración de Entorno

### Variables de Entorno Requeridas

**Backend**:
- `MONGODB_URI`: Conexión a MongoDB
- `JWT_SECRET`: Clave secreta para JWT
- `JWT_EXPIRATION`: Tiempo de expiración de token (24h)
- `NODE_ENV`: Ambiente (development, production)
- `PORT`: Puerto del servidor (default: 3000)
- `CORS_ORIGIN`: Origen permitido para CORS
- `LOG_LEVEL`: Nivel de logging (debug, info, warn, error)

**Frontend**:
- `API_URL`: URL base de la API backend
- `ENVIRONMENT`: Ambiente (development, production)

### Configuración de Base de Datos

**MongoDB**:
- Índices en campos consultados frecuentemente
- Validación de esquema
- Backups automáticos en producción
- Replicación para alta disponibilidad

## Pipeline CI/CD

### Etapas del Pipeline

**1. Trigger**:
- Push a rama develop o main
- Pull request a main
- Ejecución manual

**2. Build**:
- Instalar dependencias (npm install)
- Compilar TypeScript
- Compilar Angular (production build)
- Crear imagen Docker

**3. Test**:
- Ejecutar pruebas unitarias
- Ejecutar pruebas de integración
- Generar reporte de cobertura
- Bloquear si cobertura < 80%

**4. Análisis de Código**:
- Linting (ESLint)
- Análisis de seguridad (npm audit)
- Análisis de calidad (SonarQube opcional)

**5. Despliegue**:
- Despliegue a staging (rama develop)
- Despliegue a producción (rama main)
- Ejecutar pruebas E2E en staging
- Notificaciones de éxito/fallo

### Configuración de GitHub Actions

**Archivo**: `.github/workflows/ci-cd.yml`

**Eventos**:
- push a main y develop
- pull_request a main
- workflow_dispatch (manual)

**Jobs**:
- build-and-test: Compilar y ejecutar pruebas
- deploy-staging: Desplegar a staging
- deploy-production: Desplegar a producción

### Estrategia de Despliegue

**Despliegue Azul-Verde**:
- Mantener dos versiones en producción
- Cambiar tráfico entre versiones
- Rollback rápido si hay problemas

**Monitoreo Post-Despliegue**:
- Verificar salud de la aplicación
- Monitorear métricas de rendimiento
- Alertas automáticas en caso de errores

## Documentación del Proyecto

### Estructura de Documentación

```
docs/
├── README.md                      # Descripción general del proyecto
├── SETUP.md                       # Instrucciones de configuración
├── ARCHITECTURE.md                # Documentación de arquitectura
├── API.md                         # Documentación de API
├── CONTRIBUTING.md                # Guía de contribución
├── DEPLOYMENT.md                  # Guía de despliegue
├── TESTING.md                     # Estrategia de pruebas
└── TROUBLESHOOTING.md             # Solución de problemas
```

### Contenido de Documentación

**README.md**:
- Descripción del proyecto
- Tecnologías utilizadas
- Requisitos del sistema
- Instrucciones de instalación rápida
- Links a documentación detallada

**SETUP.md**:
- Requisitos previos (Node.js, MongoDB, etc.)
- Pasos de instalación paso a paso
- Configuración de variables de entorno
- Ejecución local (desarrollo)
- Seeding de base de datos

**ARCHITECTURE.md**:
- Descripción de arquitectura hexagonal
- Diagramas de componentes
- Explicación de capas
- Patrones de diseño utilizados
- Decisiones técnicas y rationales

**API.md**:
- Descripción de todos los endpoints
- Ejemplos de solicitud/respuesta
- Códigos de error y significados
- Autenticación y autorización
- Rate limiting

**CONTRIBUTING.md**:
- Estructura del proyecto
- Convenciones de código
- Proceso de pull request
- Estándares de commit
- Cómo ejecutar pruebas localmente

**DEPLOYMENT.md**:
- Requisitos de producción
- Pasos de despliegue
- Configuración de variables de entorno
- Monitoreo y alertas
- Rollback en caso de problemas

**TESTING.md**:
- Estrategia de pruebas
- Cómo ejecutar pruebas
- Cómo escribir nuevas pruebas
- Cobertura de código
- Pruebas E2E

**TROUBLESHOOTING.md**:
- Problemas comunes y soluciones
- Logs y debugging
- Contacto para soporte



## Especificación de Endpoints API

### Autenticación

- `POST /auth/register` - Registrar nuevo usuario
  - Body: `{ email, password, nombre }`
  - Response: `{ id, email, nombre, rol, token }`
  - Validación: Email único, contraseña fuerte, rol por defecto "comprador"

- `POST /auth/login` - Iniciar sesión
  - Body: `{ email, password }`
  - Response: `{ token, user: { id, email, nombre, rol } }`
  - Validación: Credenciales válidas

- `POST /auth/logout` - Cerrar sesión
  - Response: `{ message: "Sesión cerrada" }`

### Productos

- `GET /products` - Listar productos con filtros y paginación
  - Query: `{ page, limit, search, category, sort }`
  - Response: `{ data: Product[], total, page, limit }`
  - Filtro: Solo productos con stock > 0

- `GET /products/:id` - Obtener detalles de producto
  - Response: `Product`

- `POST /products` - Crear producto (solo admin)
  - Body: `{ nombre, descripción, precio, cantidadStock, categoría, imagenUrl }`
  - Response: `Product`
  - Auth: Requerido, rol admin

- `PUT /products/:id` - Actualizar producto (solo admin)
  - Body: `{ nombre?, descripción?, precio?, cantidadStock?, categoría?, imagenUrl? }`
  - Response: `Product`
  - Auth: Requerido, rol admin

- `DELETE /products/:id` - Eliminar producto (solo admin)
  - Response: `{ message: "Producto eliminado" }`
  - Auth: Requerido, rol admin
  - Efecto: Remueve de carritos y pedidos

### Carrito

- `GET /cart` - Obtener carrito del usuario
  - Response: `Cart`
  - Auth: Requerido

- `POST /cart/items` - Agregar producto al carrito
  - Body: `{ productoId, cantidad }`
  - Response: `Cart`
  - Validación: Cantidad <= stock disponible
  - Auth: Requerido

- `PUT /cart/items/:productoId` - Actualizar cantidad en carrito
  - Body: `{ cantidad }`
  - Response: `Cart`
  - Validación: Cantidad <= stock disponible
  - Auth: Requerido

- `DELETE /cart/items/:productoId` - Remover producto del carrito
  - Response: `Cart`
  - Auth: Requerido

- `DELETE /cart` - Vaciar carrito
  - Response: `{ message: "Carrito vaciado" }`
  - Auth: Requerido

### Pedidos

- `GET /orders` - Listar pedidos
  - Query: `{ page, limit, status, search }`
  - Response: `{ data: Order[], total, page, limit }`
  - Comportamiento: Admin ve todos, comprador ve solo propios
  - Auth: Requerido

- `GET /orders/:id` - Obtener detalles de pedido
  - Response: `Order`
  - Validación: Solo propietario o admin
  - Auth: Requerido

- `POST /orders` - Crear pedido desde carrito
  - Body: `{ direccionEnvio: { nombreCompleto, direccion, ciudad, codigoPostal, telefono } }`
  - Response: `Order`
  - Validación: Carrito no vacío, dirección válida
  - Efecto: Vacía carrito, crea pedido con estado "Pendiente"
  - Auth: Requerido

- `PUT /orders/:id/status` - Cambiar estado de pedido (solo admin)
  - Body: `{ estado }`
  - Response: `Order`
  - Estados válidos: Pendiente, Procesando, Enviado, Entregado, Cancelado
  - Efecto: Si estado es Cancelado, restaura stock
  - Auth: Requerido, rol admin

## Propiedades de Corrección

Una propiedad es una característica o comportamiento que debe ser verdadero en todas las ejecuciones válidas del sistema, esencialmente una declaración formal sobre lo que el sistema debe hacer. Las propiedades sirven como puente entre especificaciones legibles por humanos y garantías de corrección verificables por máquinas.

### Propiedades de Autenticación

**Propiedad 1: Tokens JWT válidos permiten acceso**
*Para cualquier* usuario autenticado con un token JWT válido, las solicitudes posteriores con ese token deben ser aceptadas y el usuario debe ser identificado correctamente.
**Valida: Requerimiento 1.1, 1.3**

**Propiedad 2: Tokens expirados son rechazados**
*Para cualquier* token JWT que ha expirado (más de 24 horas), las solicitudes con ese token deben ser rechazadas con estado 401.
**Valida: Requerimiento 1.3**

**Propiedad 3: Contraseñas hasheadas no son reversibles**
*Para cualquier* contraseña, después de ser hasheada con bcrypt, la contraseña original no debe ser recuperable del hash.
**Valida: Requerimiento 1.6, 14.2**

### Propiedades de Gestión de Productos

**Propiedad 4: Productos creados son recuperables**
*Para cualquier* producto creado por un administrador, una consulta posterior debe devolver el producto con los mismos datos.
**Valida: Requerimiento 2.1**

**Propiedad 5: Productos agotados no aparecen en catálogo**
*Para cualquier* producto con cantidad en stock = 0, no debe aparecer en el catálogo disponible para compradores.
**Valida: Requerimiento 3.5**

**Propiedad 6: Eliminación de producto limpia referencias**
*Para cualquier* producto eliminado, no debe existir referencia a ese producto en carritos o pedidos activos.
**Valida: Requerimiento 2.3, 10.6**

### Propiedades de Carrito de Compras

**Propiedad 7: Cantidad en carrito no excede stock**
*Para cualquier* producto en el carrito, la cantidad no debe exceder la cantidad disponible en stock.
**Valida: Requerimiento 4.2**

**Propiedad 8: Total del carrito es suma correcta**
*Para cualquier* carrito, el total debe ser igual a la suma de (precio_unitario × cantidad) para todos los productos.
**Valida: Requerimiento 4.5**

**Propiedad 9: Carrito vacío después de checkout**
*Para cualquier* usuario que completa un checkout exitoso, su carrito debe estar vacío después de la operación.
**Valida: Requerimiento 4.6, 5.4**

### Propiedades de Pedidos

**Propiedad 10: Pedido contiene productos del carrito**
*Para cualquier* pedido creado, los productos en el pedido deben ser exactamente los que estaban en el carrito antes del checkout.
**Valida: Requerimiento 5.3, 5.4**

**Propiedad 11: Pedido solo visible para propietario**
*Para cualquier* pedido, solo el usuario que lo creó y los administradores pueden verlo.
**Valida: Requerimiento 7.4**

**Propiedad 12: Cancelación de pedido restaura stock**
*Para cualquier* pedido cancelado, la cantidad de cada producto debe ser restaurada al stock.
**Valida: Requerimiento 6.4**

### Propiedades de Seguridad

**Propiedad 13: Entrada sanitizada previene XSS**
*Para cualquier* entrada de usuario, después de ser sanitizada, no debe contener scripts ejecutables.
**Valida: Requerimiento 14.1**

**Propiedad 14: Datos sensibles no en logs**
*Para cualquier* log del sistema, no debe contener contraseñas, tokens o información de tarjetas de crédito.
**Valida: Requerimiento 14.6**

### Propiedades de Rendimiento

**Propiedad 15: Consultas de base de datos dentro de SLA**
*Para cualquier* consulta típica a la base de datos, el tiempo de respuesta debe ser menor a 200ms.
**Valida: Requerimiento 10.4, 13.5**

**Propiedad 16: API responde dentro de SLA**
*Para cualquier* solicitud a la API, el tiempo de respuesta debe ser menor a 500ms.
**Valida: Requerimiento 9.5, 13.3**

## Manejo de Errores

### Errores de Autenticación

- **401 Unauthorized**: Token inválido, expirado o ausente
  - Acción: Redirigir a login
  - Mensaje: "Tu sesión ha expirado. Por favor, inicia sesión nuevamente."

- **403 Forbidden**: Usuario autenticado pero sin permisos para el recurso
  - Acción: Mostrar error y redirigir a home
  - Mensaje: "No tienes permisos para acceder a este recurso."

- **400 Bad Request**: Credenciales inválidas en login
  - Acción: Mostrar error en formulario
  - Mensaje: "Email o contraseña incorrectos."

### Errores de Validación

- **400 Bad Request**: Datos inválidos o incompletos
  - Acción: Mostrar errores en formulario
  - Mensaje: Específico por campo (ej: "Email inválido", "Contraseña muy corta")

- **422 Unprocessable Entity**: Datos válidos pero no procesables
  - Acción: Mostrar error general
  - Mensaje: "No se puede procesar esta solicitud. Por favor, intenta de nuevo."
  - Ejemplos: Email duplicado, producto no disponible

### Errores de Negocio

- **409 Conflict**: Operación conflictiva
  - Acción: Mostrar error y sugerir acción
  - Mensaje: "No hay suficiente stock disponible. Máximo: X unidades."
  - Ejemplos: Cantidad > stock, carrito vacío en checkout

- **404 Not Found**: Recurso no encontrado
  - Acción: Redirigir a página anterior o home
  - Mensaje: "El recurso que buscas no existe."

- **410 Gone**: Recurso eliminado
  - Acción: Redirigir a página anterior
  - Mensaje: "Este recurso ha sido eliminado."

### Errores de Servidor

- **500 Internal Server Error**: Error no manejado
  - Acción: Mostrar error genérico
  - Mensaje: "Algo salió mal. Por favor, intenta de nuevo más tarde."
  - Logging: Registrar error completo para debugging

- **503 Service Unavailable**: Servicio no disponible
  - Acción: Mostrar error de mantenimiento
  - Mensaje: "El servicio no está disponible en este momento. Por favor, intenta más tarde."

### Estructura de Respuesta de Error

```json
{
  "statusCode": 400,
  "message": "Descripción del error",
  "error": "BadRequest",
  "timestamp": "2024-01-15T10:30:00Z",
  "path": "/api/products",
  "details": {
    "field": "email",
    "reason": "Email inválido"
  }
}
```

### Manejo de Errores en Frontend

**Interceptor HTTP**:
- Capturar errores HTTP
- Mostrar notificación al usuario
- Registrar error en consola (desarrollo)
- Redirigir si es necesario (401, 403)

**Validación de Formularios**:
- Validación en tiempo real
- Mensajes de error específicos por campo
- Deshabilitar botón de envío si hay errores
- Mostrar resumen de errores

**Manejo de Errores en Servicios**:
- Capturar excepciones
- Transformar errores HTTP a errores de negocio
- Propagar errores a componentes
- Logging de errores

## Validación de Datos

### Validación en Backend

**DTOs con class-validator**:
```typescript
// Ejemplo: CreateProductDto
@IsString()
@MinLength(3)
@MaxLength(100)
nombre: string;

@IsNumber()
@Min(0.01)
precio: number;

@IsNumber()
@Min(0)
cantidadStock: number;

@IsEmail()
email: string;

@MinLength(8)
@Matches(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/)
password: string;
```

**Validación de Negocio**:
- Verificar email único en registro
- Verificar cantidad <= stock en carrito
- Verificar carrito no vacío en checkout
- Verificar usuario propietario de pedido

### Validación en Frontend

**Validadores de Angular**:
- Validadores built-in: required, minLength, maxLength, pattern, email
- Validadores personalizados: validar email único, contraseña fuerte
- Validación asincrónica: verificar disponibilidad en servidor

**Mensajes de Error**:
- Mostrar bajo cada campo
- Actualizar en tiempo real
- Colores y iconos para indicar estado
- Resumen de errores en formulario

## Estrategia de Pruebas

### Pruebas Unitarias

**Objetivo**: Verificar funciones individuales y componentes en aislamiento

**Cobertura**: Mínimo 80% de código

**Herramientas**:
- Backend: Jest
- Frontend: Jasmine/Karma

**Ejemplos**:
- Validación de contraseña
- Cálculo de total del carrito
- Formateo de datos
- Funciones de utilidad

### Pruebas de Integración

**Objetivo**: Verificar que múltiples componentes funcionen correctamente juntos

**Cobertura**: Endpoints de API con base de datos

**Herramientas**:
- Backend: Jest con base de datos de prueba
- Frontend: Jasmine con servicios mock

**Ejemplos**:
- Crear usuario y verificar en base de datos
- Agregar producto al carrito y verificar persistencia
- Crear pedido y verificar actualización de stock

### Pruebas End-to-End

**Objetivo**: Verificar flujos de usuario completos

**Herramientas**: Cypress

**Ejemplos**:
- Login → Ver catálogo → Agregar al carrito → Checkout → Confirmación
- Admin: Login → Crear producto → Editar → Eliminar
- Admin: Ver pedidos → Cambiar estado → Verificar notificación

### Configuración de Pruebas

- Mínimo 100 iteraciones por prueba de propiedades
- Timeout de 5 minutos para suite completa
- Ejecución automática en CI/CD
- Bloqueo de merge si pruebas fallan

### Cobertura de Pruebas por Módulo

| Módulo | Unitarias | Integración | E2E |
|--------|-----------|-------------|-----|
| Autenticación | 90% | 85% | Sí |
| Productos | 85% | 80% | Sí |
| Carrito | 90% | 85% | Sí |
| Pedidos | 85% | 80% | Sí |
| Usuarios | 80% | 75% | No |

## Monitoreo y Logging en Producción

### Sistema de Logging

**Niveles de Log**:
- **DEBUG**: Información detallada para debugging
- **INFO**: Eventos importantes (login, creación de pedido)
- **WARN**: Advertencias (stock bajo, operación lenta)
- **ERROR**: Errores (excepción, fallo de base de datos)

**Información Registrada**:
- Timestamp
- Nivel de log
- Módulo/componente
- Mensaje descriptivo
- Stack trace (para errores)
- Contexto de solicitud (método, ruta, usuario)

**Información Excluida**:
- Contraseñas
- Tokens JWT
- Datos de tarjetas de crédito
- Información personal sensible

**Herramientas**:
- Backend: Winston o Pino
- Frontend: Sentry o LogRocket
- Centralizado: ELK Stack o CloudWatch

### Monitoreo de Aplicación

**Métricas Monitoreadas**:
- Tiempo de respuesta de API
- Tasa de errores
- Uso de CPU y memoria
- Conexiones a base de datos
- Tráfico HTTP

**Alertas**:
- Tiempo de respuesta > 1000ms
- Tasa de errores > 5%
- CPU > 80%
- Memoria > 85%
- Base de datos no disponible

**Herramientas**:
- New Relic, DataDog, Prometheus + Grafana
- Alertas por email, Slack, PagerDuty

### Health Checks

**Endpoint de Salud**:
- `GET /health` - Estado general de la aplicación
- Verifica conectividad a base de datos
- Verifica servicios externos
- Devuelve status 200 si todo está bien

**Respuesta**:
```json
{
  "status": "healthy",
  "timestamp": "2024-01-15T10:30:00Z",
  "database": "connected",
  "uptime": 3600
}
```

### Backup y Recuperación

**Estrategia de Backup**:
- Backups automáticos diarios de MongoDB
- Retención de 30 días de backups
- Pruebas mensuales de recuperación
- Documentación de procedimiento de recuperación

**Disaster Recovery**:
- RTO (Recovery Time Objective): < 1 hora
- RPO (Recovery Point Objective): < 1 día
- Plan de recuperación documentado
- Equipo de respuesta designado

