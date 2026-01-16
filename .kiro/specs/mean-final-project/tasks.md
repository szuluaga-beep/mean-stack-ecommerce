# Plan de Implementación: Proyecto Final MEAN Stack - Ecommerce

## Descripción General

Este plan de implementación divide el desarrollo del ecommerce en 8 clases, cada una enfocada en aspectos específicos del proyecto. La arquitectura hexagonal se implementa desde el inicio para garantizar código mantenible y testeable.

## Clase 1: Planificación del Proyecto Final - Requerimientos y Arquitectura

- [ ] 1.1 Configurar repositorio Git y estructura inicial del proyecto
  - Crear repositorio en GitHub
  - Configurar .gitignore para Node.js
  - Crear ramas: main, develop, feature/*
  - _Requerimientos: 12.1_

- [ ] 1.2 Configurar entorno de desarrollo local
  - Instalar Node.js, npm, MongoDB local
  - Crear archivo .env con variables de configuración
  - Documentar requisitos del sistema en README
  - _Requerimientos: 12.1, 12.4_

- [ ] 1.3 Inicializar proyecto backend con NestJS
  - Crear proyecto NestJS con CLI
  - Configurar estructura de carpetas según arquitectura hexagonal
  - Instalar dependencias: Mongoose, JWT, Bcrypt, Class Validator
  - _Requerimientos: 9.1_

- [ ] 1.4 Inicializar proyecto frontend con Angular
  - Crear proyecto Angular con CLI
  - Instalar Angular Material
  - Configurar estructura de carpetas según arquitectura hexagonal
  - _Requerimientos: 8.1_

- [ ] 1.5 Configurar Docker y Docker Compose
  - Crear Dockerfile para backend
  - Crear Dockerfile para frontend
  - Crear docker-compose.yml con servicios (backend, frontend, mongodb)
  - _Requerimientos: 12.4_

- [ ] 1.6 Documentar arquitectura y decisiones de diseño
  - Crear documento de arquitectura con diagramas
  - Documentar patrones de diseño utilizados
  - Crear guía de contribución
  - _Requerimientos: 12.5, 12.6_

## Clase 2: Desarrollo del Backend - APIs Avanzadas con NestJS

- [ ] 2.1 Implementar módulo de autenticación (Backend)
  - [ ] 2.1.1 Crear entidad User en dominio
    - Definir propiedades: id, email, password, nombre, rol, fechaCreacion
    - _Requerimientos: 1.1, 1.6_
  
  - [ ] 2.1.2 Crear puerto IUserRepository
    - Definir métodos: findById, findByEmail, create, update
    - _Requerimientos: 1.1_
  
  - [ ] 2.1.3 Implementar adaptador MongoDB para UserRepository
    - Crear schema Mongoose para usuarios
    - Implementar métodos del puerto
    - Agregar índices en email
    - _Requerimientos: 10.1, 10.5_
  
  - [ ] 2.1.4 Crear servicio de autenticación (JWT + Bcrypt)
    - Implementar hashPassword, comparePassword
    - Implementar generateToken, validateToken
    - _Requerimientos: 1.1, 1.2, 14.2_
  
  - [ ] 2.1.5 Crear controlador de autenticación
    - Endpoint POST /auth/register
    - Endpoint POST /auth/login
    - Endpoint POST /auth/logout
    - _Requerimientos: 1.1, 1.6_
  
  - [ ]* 2.1.6 Escribir pruebas unitarias para autenticación
    - **Propiedad 1: Tokens JWT válidos permiten acceso**
    - **Propiedad 2: Tokens expirados son rechazados**
    - **Propiedad 3: Contraseñas hasheadas no son reversibles**
    - **Valida: Requerimientos 1.1, 1.3, 1.6, 14.2**

- [ ] 2.2 Implementar módulo de productos (Backend)
  - [ ] 2.2.1 Crear entidad Product en dominio
    - Definir propiedades: id, nombre, descripción, precio, cantidadStock, categoría, imagenUrl
    - _Requerimientos: 2.1, 3.1_
  
  - [ ] 2.2.2 Crear puerto IProductRepository
    - Definir métodos: findAll, findById, create, update, delete
    - _Requerimientos: 2.1, 2.2_
  
  - [ ] 2.2.3 Implementar adaptador MongoDB para ProductRepository
    - Crear schema Mongoose para productos
    - Implementar métodos del puerto
    - Agregar índices en nombre, categoría, cantidadStock
    - _Requerimientos: 10.1, 10.5_
  
  - [ ] 2.2.4 Crear controlador de productos
    - Endpoint GET /products (con filtros y paginación)
    - Endpoint GET /products/:id
    - Endpoint POST /products (solo admin)
    - Endpoint PUT /products/:id (solo admin)
    - Endpoint DELETE /products/:id (solo admin)
    - _Requerimientos: 2.1, 2.2, 3.1, 9.5_
  
  - [ ]* 2.2.5 Escribir pruebas unitarias para productos
    - **Propiedad 4: Productos creados son recuperables**
    - **Propiedad 5: Productos agotados no aparecen en catálogo**
    - **Propiedad 6: Eliminación de producto limpia referencias**
    - **Valida: Requerimientos 2.1, 2.3, 3.5, 10.6**

- [ ] 2.3 Implementar módulo de pedidos (Backend)
  - [ ] 2.3.1 Crear entidad Order en dominio
    - Definir propiedades: id, usuarioId, productos, direccionEnvio, estado, total
    - _Requerimientos: 5.1, 6.1_
  
  - [ ] 2.3.2 Crear puerto IOrderRepository
    - Definir métodos: findById, findByUserId, create, update
    - _Requerimientos: 6.1, 7.1_
  
  - [ ] 2.3.3 Implementar adaptador MongoDB para OrderRepository
    - Crear schema Mongoose para pedidos
    - Implementar métodos del puerto
    - Agregar índices en usuarioId, estado
    - _Requerimientos: 10.1, 10.5_
  
  - [ ] 2.3.4 Crear controlador de pedidos
    - Endpoint GET /orders (admin: todos, comprador: propios)
    - Endpoint GET /orders/:id
    - Endpoint POST /orders (crear pedido desde carrito)
    - Endpoint PUT /orders/:id/status (solo admin)
    - _Requerimientos: 5.1, 6.1, 6.2, 7.1_
  
  - [ ]* 2.3.5 Escribir pruebas unitarias para pedidos
    - **Propiedad 10: Pedido contiene productos del carrito**
    - **Propiedad 11: Pedido solo visible para propietario**
    - **Propiedad 12: Cancelación de pedido restaura stock**
    - **Valida: Requerimientos 5.3, 5.4, 6.4, 7.4**

- [ ] 2.4 Implementar middleware y configuración global
  - [ ] 2.4.1 Crear middleware de autenticación JWT
    - Validar token en cada solicitud
    - Extraer información del usuario
    - _Requerimientos: 1.3, 1.5_
  
  - [ ] 2.4.2 Crear middleware de logging
    - Registrar método, ruta, estado, tiempo de respuesta
    - Excluir datos sensibles
    - _Requerimientos: 9.3, 14.6_
  
  - [ ] 2.4.3 Crear filtro de excepciones global
    - Manejar errores de validación
    - Devolver respuestas de error consistentes
    - _Requerimientos: 9.1, 9.2_
  
  - [ ] 2.4.4 Configurar CORS y rate limiting
    - Configurar CORS restrictivo
    - Implementar rate limiting
    - _Requerimientos: 14.4, 14.5_

- [ ] 2.5 Checkpoint - Verificar todas las pruebas unitarias pasan
  - Ejecutar suite de pruebas unitarias
  - Verificar cobertura de código >= 80%
  - Revisar logs y errores



## Clase 3: Desarrollo del Frontend - Angular y Material Design

- [ ] 3.1 Implementar módulo de autenticación (Frontend)
  - [ ] 3.1.1 Crear modelos de dominio para User
    - Definir interfaz User con propiedades necesarias
    - _Requerimientos: 1.1_
  
  - [ ] 3.1.2 Crear puerto IAuthService
    - Definir métodos: login, register, logout, getCurrentUser
    - _Requerimientos: 1.1, 1.6_
  
  - [ ] 3.1.3 Implementar adaptador HTTP para AuthService
    - Crear servicio que consume API backend
    - Manejar tokens JWT en LocalStorage
    - _Requerimientos: 1.1, 1.2_
  
  - [ ] 3.1.4 Crear componentes de autenticación
    - Componente LoginComponent con Material Design
    - Componente RegisterComponent con Material Design
    - Validación de formularios en tiempo real
    - _Requerimientos: 8.3, 8.5_
  
  - [ ] 3.1.5 Crear guard de autenticación
    - CanActivate guard para rutas protegidas
    - Redirigir a login si no autenticado
    - _Requerimientos: 8.6_
  
  - [ ]* 3.1.6 Escribir pruebas unitarias para autenticación frontend
    - Pruebas de componentes de login/registro
    - Pruebas de servicio de autenticación
    - _Requerimientos: 11.1_

- [ ] 3.2 Implementar módulo de productos (Frontend)
  - [ ] 3.2.1 Crear modelos de dominio para Product
    - Definir interfaz Product con propiedades necesarias
    - _Requerimientos: 3.1_
  
  - [ ] 3.2.2 Crear puerto IProductService
    - Definir métodos: getProducts, getProductById, createProduct, updateProduct, deleteProduct
    - _Requerimientos: 3.1, 3.2_
  
  - [ ] 3.2.3 Implementar adaptador HTTP para ProductService
    - Crear servicio que consume API backend
    - Manejar filtros y búsqueda
    - _Requerimientos: 3.2, 3.3, 3.4_
  
  - [ ] 3.2.4 Crear componentes de catálogo
    - Componente ProductListComponent con Material Design
    - Componente ProductDetailComponent
    - Componente ProductCardComponent
    - Mostrar productos con imagen, nombre, precio
    - _Requerimientos: 8.4, 3.1_
  
  - [ ] 3.2.5 Implementar búsqueda y filtros
    - Búsqueda por nombre (case-insensitive)
    - Filtro por categoría
    - Ordenamiento por precio y nombre
    - _Requerimientos: 3.2, 3.3, 3.4_
  
  - [ ]* 3.2.6 Escribir pruebas unitarias para productos frontend
    - Pruebas de componentes de catálogo
    - Pruebas de servicio de productos
    - _Requerimientos: 11.1_

- [ ] 3.3 Implementar módulo de carrito (Frontend)
  - [ ] 3.3.1 Crear modelos de dominio para Cart
    - Definir interfaz Cart y CartItem
    - _Requerimientos: 4.1_
  
  - [ ] 3.3.2 Crear puerto ICartService
    - Definir métodos: getCart, addToCart, removeFromCart, updateCartItem, clearCart
    - _Requerimientos: 4.1, 4.2, 4.3_
  
  - [ ] 3.3.3 Implementar adaptador LocalStorage para CartService
    - Almacenar carrito en LocalStorage
    - Sincronizar con estado de la aplicación
    - _Requerimientos: 4.1_
  
  - [ ] 3.3.4 Crear componentes de carrito
    - Componente CartComponent con Material Design
    - Mostrar productos, cantidades, precios
    - Botones para modificar cantidad y eliminar
    - _Requerimientos: 8.4, 4.5_
  
  - [ ] 3.3.5 Implementar validación de cantidad
    - Validar que cantidad no exceda stock
    - Mostrar mensaje de error si excede
    - _Requerimientos: 4.2_
  
  - [ ]* 3.3.6 Escribir pruebas unitarias para carrito
    - **Propiedad 7: Cantidad en carrito no excede stock**
    - **Propiedad 8: Total del carrito es suma correcta**
    - **Propiedad 9: Carrito vacío después de checkout**
    - **Valida: Requerimientos 4.2, 4.5, 4.6, 5.4**

- [ ] 3.4 Implementar módulo de pedidos (Frontend)
  - [ ] 3.4.1 Crear modelos de dominio para Order
    - Definir interfaz Order, OrderItem, ShippingAddress
    - _Requerimientos: 5.1, 7.1_
  
  - [ ] 3.4.2 Crear puerto IOrderService
    - Definir métodos: getOrders, getOrderById, createOrder, updateOrderStatus
    - _Requerimientos: 5.1, 7.1_
  
  - [ ] 3.4.3 Implementar adaptador HTTP para OrderService
    - Crear servicio que consume API backend
    - _Requerimientos: 5.1, 7.1_
  
  - [ ] 3.4.4 Crear componentes de checkout
    - Componente CheckoutComponent con formulario de envío
    - Componente OrderConfirmationComponent
    - Validación de formulario en tiempo real
    - _Requerimientos: 5.1, 5.2, 5.3, 8.3_
  
  - [ ] 3.4.5 Crear componentes de historial de pedidos
    - Componente OrderHistoryComponent
    - Componente OrderDetailComponent
    - Mostrar estado de pedidos
    - _Requerimientos: 7.1, 7.2_
  
  - [ ]* 3.4.6 Escribir pruebas unitarias para pedidos frontend
    - Pruebas de componentes de checkout
    - Pruebas de servicio de pedidos
    - _Requerimientos: 11.1_

- [ ] 3.5 Implementar componentes compartidos y Material Design
  - [ ] 3.5.1 Crear componentes compartidos
    - HeaderComponent con navegación
    - FooterComponent
    - NavbarComponent con menú
    - _Requerimientos: 8.1_
  
  - [ ] 3.5.2 Configurar Material Design
    - Importar módulos de Material
    - Crear tema personalizado
    - Aplicar estilos globales
    - _Requerimientos: 8.1, 8.4_
  
  - [ ] 3.5.3 Implementar notificaciones
    - Componente de notificaciones con Material Snackbar
    - Mostrar mensajes de éxito/error
    - _Requerimientos: 8.5_

- [ ] 3.6 Configurar enrutamiento y guards
  - [ ] 3.6.1 Crear módulo de enrutamiento
    - Definir rutas para todas las páginas
    - Lazy loading de módulos
    - _Requerimientos: 8.2_
  
  - [ ] 3.6.2 Crear guards de autorización
    - Guard para rutas de admin
    - Guard para rutas de comprador
    - _Requerimientos: 1.5, 8.6_

- [ ] 3.7 Checkpoint - Verificar interfaz frontend funciona
  - Ejecutar aplicación Angular
  - Verificar navegación entre páginas
  - Verificar componentes Material Design se renderizan correctamente



## Clase 4: Conexión Completa y Optimización de Rendimiento

- [ ] 4.1 Integrar frontend con backend
  - [ ] 4.1.1 Configurar URL base de API en frontend
    - Crear archivo de configuración con URL del backend
    - Configurar para desarrollo y producción
    - _Requerimientos: 9.1_
  
  - [ ] 4.1.2 Crear interceptor HTTP para autenticación
    - Agregar token JWT a cada solicitud
    - Manejar respuestas 401 (token expirado)
    - _Requerimientos: 1.3, 1.4_
  
  - [ ] 4.1.3 Crear interceptor HTTP para manejo de errores
    - Capturar errores HTTP
    - Mostrar notificaciones de error
    - _Requerimientos: 9.2_
  
  - [ ] 4.1.4 Probar flujo completo de autenticación
    - Login desde frontend
    - Verificar token se almacena
    - Verificar solicitudes incluyen token
    - _Requerimientos: 1.1, 1.2_

- [ ] 4.2 Optimizar rendimiento del frontend
  - [ ] 4.2.1 Implementar lazy loading de imágenes
    - Usar directiva de lazy loading
    - Comprimir imágenes
    - _Requerimientos: 13.4_
  
  - [ ] 4.2.2 Implementar lazy loading de módulos
    - Configurar carga perezosa de módulos de características
    - _Requerimientos: 13.1_
  
  - [ ] 4.2.3 Optimizar bundle size
    - Analizar tamaño del bundle
    - Eliminar dependencias no utilizadas
    - _Requerimientos: 13.1_
  
  - [ ] 4.2.4 Implementar caché HTTP
    - Configurar headers de caché
    - Usar HttpClient con opciones de caché
    - _Requerimientos: 13.6_

- [ ] 4.3 Optimizar rendimiento del backend
  - [ ] 4.3.1 Implementar paginación en endpoints
    - Agregar parámetros page y limit
    - Devolver metadatos de paginación
    - _Requerimientos: 9.5_
  
  - [ ] 4.3.2 Implementar caché de consultas
    - Usar Redis o caché en memoria
    - Invalidar caché cuando datos cambian
    - _Requerimientos: 13.6_
  
  - [ ] 4.3.3 Optimizar consultas de base de datos
    - Usar proyecciones para devolver solo campos necesarios
    - Usar populate/lookup para relaciones
    - _Requerimientos: 10.4, 13.5_
  
  - [ ] 4.3.4 Implementar compresión de respuestas
    - Usar middleware de compresión gzip
    - _Requerimientos: 13.4_

- [ ] 4.4 Implementar validación de datos
  - [ ] 4.4.1 Crear DTOs para validación
    - Crear DTOs para cada endpoint
    - Usar class-validator para validación
    - _Requerimientos: 9.6, 14.1_
  
  - [ ] 4.4.2 Implementar sanitización de entrada
    - Sanitizar strings para prevenir XSS
    - Validar tipos de datos
    - _Requerimientos: 14.1_

- [ ] 4.5 Probar integración completa
  - [ ] 4.5.1 Probar flujo de compra completo
    - Login → Ver productos → Agregar al carrito → Checkout → Confirmación
    - Verificar datos se persisten correctamente
    - _Requerimientos: 5.1, 5.4_
  
  - [ ] 4.5.2 Probar flujo de administrador
    - Login como admin → Crear producto → Editar → Eliminar
    - Verificar cambios se reflejan en catálogo
    - _Requerimientos: 2.1, 2.2, 2.3_
  
  - [ ] 4.5.3 Probar gestión de pedidos
    - Crear pedido → Ver en historial → Admin ve pedido → Cambiar estado
    - Verificar stock se actualiza
    - _Requerimientos: 6.1, 6.2, 7.1_

- [ ] 4.6 Checkpoint - Verificar rendimiento y funcionalidad
  - Medir tiempos de carga
  - Verificar respuestas de API dentro de SLA
  - Verificar no hay errores en consola



## Clase 5: Pruebas Avanzadas - Unitarias, Integración y End-to-End

- [ ] 5.1 Escribir pruebas de integración del backend
  - [ ] 5.1.1 Configurar base de datos de prueba
    - Usar MongoDB en memoria o instancia de prueba
    - Crear fixtures de datos
    - _Requerimientos: 11.2_
  
  - [ ] 5.1.2 Escribir pruebas de integración para autenticación
    - Probar registro de usuario
    - Probar login con credenciales válidas/inválidas
    - Probar token JWT
    - _Requerimientos: 1.1, 1.2, 1.6_
  
  - [ ] 5.1.3 Escribir pruebas de integración para productos
    - Probar crear producto (admin)
    - Probar actualizar producto
    - Probar eliminar producto
    - Probar listar productos con filtros
    - _Requerimientos: 2.1, 2.2, 2.3, 3.1_
  
  - [ ] 5.1.4 Escribir pruebas de integración para pedidos
    - Probar crear pedido
    - Probar actualizar estado de pedido
    - Probar restauración de stock al cancelar
    - _Requerimientos: 5.1, 6.1, 6.4_
  
  - [ ] 5.1.5 Escribir pruebas de integración para seguridad
    - Probar que endpoints admin requieren autenticación
    - Probar que usuarios no pueden ver pedidos de otros
    - Probar rate limiting
    - _Requerimientos: 1.5, 7.4, 14.5_

- [ ] 5.2 Escribir pruebas de integración del frontend
  - [ ] 5.2.1 Configurar ambiente de prueba
    - Usar HttpClientTestingModule
    - Crear mocks de servicios
    - _Requerimientos: 11.2_
  
  - [ ] 5.2.2 Escribir pruebas de integración para componentes
    - Probar componentes con servicios reales (mocked)
    - Probar interacciones entre componentes
    - _Requerimientos: 11.2_
  
  - [ ] 5.2.3 Escribir pruebas de integración para servicios
    - Probar servicios con HttpClient mock
    - Probar manejo de errores
    - _Requerimientos: 11.2_

- [ ] 5.3 Escribir pruebas end-to-end con Cypress
  - [ ] 5.3.1 Configurar Cypress
    - Instalar y configurar Cypress
    - Crear fixtures de datos
    - _Requerimientos: 11.3_
  
  - [ ] 5.3.2 Escribir pruebas E2E para flujo de comprador
    - Prueba: Login → Ver catálogo → Buscar producto → Agregar al carrito
    - Prueba: Ver carrito → Modificar cantidad → Checkout → Confirmación
    - Prueba: Ver historial de pedidos
    - _Requerimientos: 11.3, 5.1, 5.4_
  
  - [ ] 5.3.3 Escribir pruebas E2E para flujo de administrador
    - Prueba: Login como admin → Crear producto → Editar → Eliminar
    - Prueba: Ver lista de pedidos → Cambiar estado → Cancelar
    - _Requerimientos: 11.3, 2.1, 6.1_
  
  - [ ] 5.3.4 Escribir pruebas E2E para seguridad
    - Prueba: Intentar acceder a rutas protegidas sin autenticación
    - Prueba: Intentar acceder a funciones de admin como comprador
    - _Requerimientos: 11.3, 1.5_

- [ ] 5.4 Medir cobertura de código
  - [ ] 5.4.1 Configurar reporte de cobertura
    - Configurar Jest/Karma para generar reportes
    - Establecer umbral mínimo de 80%
    - _Requerimientos: 11.1_
  
  - [ ] 5.4.2 Analizar y mejorar cobertura
    - Identificar código no cubierto
    - Escribir pruebas adicionales
    - Alcanzar 80% de cobertura
    - _Requerimientos: 11.1_

- [ ] 5.5 Configurar CI/CD para pruebas
  - [ ] 5.5.1 Crear workflow de GitHub Actions
    - Ejecutar pruebas en cada push
    - Ejecutar pruebas en pull requests
    - Bloquear merge si pruebas fallan
    - _Requerimientos: 11.6, 12.5_
  
  - [ ] 5.5.2 Configurar reporte de cobertura
    - Enviar reportes a servicio de cobertura (Codecov)
    - Mostrar badge de cobertura en README
    - _Requerimientos: 11.1_

- [ ] 5.6 Checkpoint - Verificar todas las pruebas pasan
  - Ejecutar suite completa de pruebas
  - Verificar cobertura >= 80%
  - Verificar CI/CD ejecuta correctamente



## Clase 6: Despliegue en Entorno de Producción Real

- [ ] 6.1 Preparar aplicación para producción
  - [ ] 6.1.1 Configurar variables de entorno
    - Crear archivo .env.production
    - Configurar URLs de API, base de datos, etc.
    - _Requerimientos: 12.4_
  
  - [ ] 6.1.2 Optimizar build de producción
    - Configurar build de Angular para producción
    - Configurar build de NestJS para producción
    - _Requerimientos: 13.1_
  
  - [ ] 6.1.3 Configurar HTTPS/SSL
    - Obtener certificado SSL (Let's Encrypt)
    - Configurar redirección HTTP → HTTPS
    - _Requerimientos: 14.3_

- [ ] 6.2 Desplegar backend en producción
  - [ ] 6.2.1 Elegir plataforma de despliegue
    - Usar Heroku, AWS, DigitalOcean, etc.
    - Crear cuenta y configurar proyecto
    - _Requerimientos: 12.1_
  
  - [ ] 6.2.2 Configurar base de datos en producción
    - Usar MongoDB Atlas o similar
    - Configurar backups automáticos
    - _Requerimientos: 12.6_
  
  - [ ] 6.2.3 Desplegar backend
    - Crear Dockerfile optimizado
    - Desplegar contenedor
    - Verificar aplicación está accesible
    - _Requerimientos: 12.1_
  
  - [ ] 6.2.4 Configurar logging en producción
    - Usar servicio de logging (Sentry, LogRocket, etc.)
    - Configurar alertas para errores
    - _Requerimientos: 12.2, 12.4_

- [ ] 6.3 Desplegar frontend en producción
  - [ ] 6.3.1 Compilar frontend para producción
    - Ejecutar build de producción de Angular
    - Verificar tamaño del bundle
    - _Requerimientos: 13.1_
  
  - [ ] 6.3.2 Desplegar frontend
    - Usar servicio de hosting (Vercel, Netlify, AWS S3, etc.)
    - Configurar dominio personalizado
    - _Requerimientos: 12.1_
  
  - [ ] 6.3.3 Configurar CDN para assets estáticos
    - Usar CloudFlare o similar
    - Configurar caché de assets
    - _Requerimientos: 13.6_

- [ ] 6.4 Configurar monitoreo y alertas
  - [ ] 6.4.1 Configurar monitoreo de aplicación
    - Usar servicio de monitoreo (New Relic, DataDog, etc.)
    - Monitorear CPU, memoria, latencia
    - _Requerimientos: 12.2, 12.4_
  
  - [ ] 6.4.2 Configurar alertas
    - Alertas para errores
    - Alertas para alta latencia
    - Alertas para alta carga
    - _Requerimientos: 12.4_
  
  - [ ] 6.4.3 Configurar dashboards
    - Crear dashboard de métricas
    - Mostrar estado de la aplicación
    - _Requerimientos: 12.2_

- [ ] 6.5 Configurar CI/CD para despliegue
  - [ ] 6.5.1 Crear workflow de despliegue
    - Desplegar automáticamente en push a main
    - Ejecutar pruebas antes de desplegar
    - _Requerimientos: 12.5_
  
  - [ ] 6.5.2 Configurar despliegue azul-verde
    - Mantener dos versiones en producción
    - Cambiar tráfico entre versiones
    - _Requerimientos: 12.5_

- [ ] 6.6 Realizar pruebas en producción
  - [ ] 6.6.1 Probar aplicación en producción
    - Verificar todos los flujos funcionan
    - Verificar rendimiento
    - _Requerimientos: 12.1_
  
  - [ ] 6.6.2 Probar seguridad en producción
    - Verificar HTTPS funciona
    - Verificar CORS está configurado correctamente
    - Verificar rate limiting funciona
    - _Requerimientos: 14.3, 14.4, 14.5_

- [ ] 6.7 Checkpoint - Verificar aplicación en producción
  - Acceder a URL pública
  - Ejecutar flujo de compra completo
  - Verificar no hay errores en logs



## Clase 7: Preparación para Entrevistas Técnicas y Portafolio Profesional

- [ ] 7.1 Documentar arquitectura y decisiones de diseño
  - [ ] 7.1.1 Crear documento de arquitectura detallado
    - Explicar arquitectura hexagonal
    - Mostrar diagramas de componentes
    - Explicar patrones de diseño utilizados
    - _Requerimientos: 12.5_
  
  - [ ] 7.1.2 Documentar decisiones técnicas
    - Por qué NestJS vs Express
    - Por qué MongoDB vs SQL
    - Por qué arquitectura hexagonal
    - _Requerimientos: 12.5_
  
  - [ ] 7.1.3 Crear documento de API
    - Documentar todos los endpoints
    - Incluir ejemplos de solicitud/respuesta
    - Documentar códigos de error
    - _Requerimientos: 12.3_

- [ ] 7.2 Crear documentación de usuario
  - [ ] 7.2.1 Crear guía de usuario
    - Explicar cómo usar la aplicación
    - Incluir capturas de pantalla
    - Explicar flujos principales
    - _Requerimientos: 12.1_
  
  - [ ] 7.2.2 Crear guía de administrador
    - Explicar cómo gestionar productos
    - Explicar cómo gestionar pedidos
    - Incluir ejemplos
    - _Requerimientos: 12.1_

- [ ] 7.3 Crear documentación de desarrollador
  - [ ] 7.3.1 Actualizar README
    - Descripción del proyecto
    - Requisitos del sistema
    - Instrucciones de instalación
    - Instrucciones de ejecución
    - _Requerimientos: 12.1, 12.4_
  
  - [ ] 7.3.2 Crear guía de contribución
    - Explicar estructura del proyecto
    - Explicar convenciones de código
    - Explicar proceso de pull request
    - _Requerimientos: 12.6_
  
  - [ ] 7.3.3 Crear documentación de configuración
    - Explicar variables de entorno
    - Explicar configuración de base de datos
    - Explicar configuración de autenticación
    - _Requerimientos: 12.4_

- [ ] 7.4 Preparar portafolio
  - [ ] 7.4.1 Crear repositorio público en GitHub
    - Hacer repositorio público
    - Agregar descripción y topics
    - Agregar link a aplicación en producción
    - _Requerimientos: 12.1_
  
  - [ ] 7.4.2 Crear README atractivo
    - Incluir descripción del proyecto
    - Incluir capturas de pantalla
    - Incluir tecnologías utilizadas
    - Incluir link a demo en vivo
    - _Requerimientos: 12.1_
  
  - [ ] 7.4.3 Crear documento de lecciones aprendidas
    - Desafíos encontrados
    - Soluciones implementadas
    - Mejoras futuras
    - _Requerimientos: 12.5_

- [ ] 7.5 Preparar presentación técnica
  - [ ] 7.5.1 Crear presentación de diapositivas
    - Descripción del proyecto
    - Arquitectura del sistema
    - Tecnologías utilizadas
    - Desafíos y soluciones
    - Resultados y métricas
    - _Requerimientos: 12.5_
  
  - [ ] 7.5.2 Preparar demo en vivo
    - Crear script de demostración
    - Practicar flujos principales
    - Preparar casos de error
    - _Requerimientos: 12.1_

- [ ] 7.6 Preparar respuestas para entrevistas
  - [ ] 7.6.1 Preparar respuestas sobre arquitectura
    - Por qué hexagonal
    - Ventajas y desventajas
    - Cómo se implementó
    - _Requerimientos: 12.5_
  
  - [ ] 7.6.2 Preparar respuestas sobre tecnologías
    - Por qué NestJS
    - Por qué Angular
    - Por qué MongoDB
    - Alternativas consideradas
    - _Requerimientos: 12.5_
  
  - [ ] 7.6.3 Preparar respuestas sobre desafíos
    - Desafíos técnicos encontrados
    - Cómo se resolvieron
    - Qué aprendiste
    - _Requerimientos: 12.5_

- [ ] 7.7 Optimizar código para entrevistas
  - [ ] 7.7.1 Revisar calidad de código
    - Verificar código sigue convenciones
    - Verificar código está bien documentado
    - Verificar no hay código duplicado
    - _Requerimientos: 12.6_
  
  - [ ] 7.7.2 Agregar ejemplos de código
    - Crear ejemplos de patrones de diseño
    - Crear ejemplos de casos de uso
    - Crear ejemplos de pruebas
    - _Requerimientos: 12.2_



## Clase 8: Presentación y Evaluación del Proyecto Final

- [ ] 8.1 Preparar presentación final
  - [ ] 8.1.1 Crear presentación ejecutiva
    - Resumen del proyecto (5 minutos)
    - Problema que resuelve
    - Solución implementada
    - Resultados
    - _Requerimientos: 12.5_
  
  - [ ] 8.1.2 Crear presentación técnica detallada
    - Arquitectura del sistema (10 minutos)
    - Tecnologías utilizadas
    - Decisiones de diseño
    - Desafíos y soluciones
    - _Requerimientos: 12.5_
  
  - [ ] 8.1.3 Crear presentación de demostración
    - Demo en vivo de la aplicación (10 minutos)
    - Flujo de comprador
    - Flujo de administrador
    - Casos de error
    - _Requerimientos: 12.1_

- [ ] 8.2 Realizar presentación final
  - [ ] 8.2.1 Presentar proyecto a instructores
    - Presentación ejecutiva
    - Presentación técnica
    - Demo en vivo
    - Responder preguntas
    - _Requerimientos: 12.5_
  
  - [ ] 8.2.2 Presentar proyecto a compañeros
    - Compartir experiencias
    - Responder preguntas
    - Recibir feedback
    - _Requerimientos: 12.5_

- [ ] 8.3 Recopilar feedback y métricas
  - [ ] 8.3.1 Recopilar feedback de instructores
    - Fortalezas del proyecto
    - Áreas de mejora
    - Sugerencias para futuro
    - _Requerimientos: 12.5_
  
  - [ ] 8.3.2 Recopilar métricas del proyecto
    - Líneas de código
    - Cobertura de pruebas
    - Tiempo de desarrollo
    - Desempeño de la aplicación
    - _Requerimientos: 12.5_

- [ ] 8.4 Documentar lecciones aprendidas
  - [ ] 8.4.1 Crear documento de retrospectiva
    - Qué salió bien
    - Qué salió mal
    - Qué aprendiste
    - Qué harías diferente
    - _Requerimientos: 12.5_
  
  - [ ] 8.4.2 Crear plan de mejoras futuras
    - Características no implementadas
    - Optimizaciones posibles
    - Escalabilidad
    - Seguridad adicional
    - _Requerimientos: 12.5_

- [ ] 8.5 Finalizar portafolio
  - [ ] 8.5.1 Actualizar GitHub con versión final
    - Hacer último push de cambios
    - Crear release final
    - Agregar tags
    - _Requerimientos: 12.1_
  
  - [ ] 8.5.2 Crear resumen ejecutivo para portafolio
    - Descripción del proyecto
    - Tecnologías utilizadas
    - Resultados alcanzados
    - Link a repositorio y demo
    - _Requerimientos: 12.1_
  
  - [ ] 8.5.3 Agregar proyecto a portafolio personal
    - Agregar a sitio web personal
    - Agregar a LinkedIn
    - Agregar a GitHub profile
    - _Requerimientos: 12.1_

- [ ] 8.6 Preparar para siguientes pasos
  - [ ] 8.6.1 Identificar áreas de especialización
    - Frontend, Backend, DevOps, etc.
    - Basado en intereses y fortalezas
    - _Requerimientos: 12.5_
  
  - [ ] 8.6.2 Crear plan de aprendizaje continuo
    - Tecnologías a aprender
    - Proyectos futuros
    - Certificaciones
    - _Requerimientos: 12.5_
  
  - [ ] 8.6.3 Preparar para búsqueda de empleo
    - Actualizar CV
    - Preparar respuestas de entrevista
    - Practicar coding interviews
    - _Requerimientos: 12.5_

- [ ] 8.7 Checkpoint Final - Proyecto Completado
  - Verificar todos los requerimientos están implementados
  - Verificar todas las pruebas pasan
  - Verificar aplicación está en producción
  - Verificar documentación está completa
  - Verificar portafolio está actualizado

## Notas Generales

- Las tareas marcadas con `*` son opcionales y pueden saltarse para un MVP más rápido
- Cada tarea debe completarse antes de pasar a la siguiente
- Las pruebas deben ejecutarse continuamente durante el desarrollo
- El código debe seguir las convenciones de nombres y estilos definidas
- La documentación debe mantenerse actualizada con los cambios
- Los checkpoints son momentos para revisar el progreso y hacer ajustes si es necesario

