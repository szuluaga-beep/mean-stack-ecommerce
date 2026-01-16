# Documento de Requerimientos: Proyecto Final MEAN Stack - Ecommerce

## Introducción

El Proyecto Final MEAN Stack es una aplicación web full-stack de ecommerce que demuestra dominio de las tecnologías MongoDB, Express, Angular y Node.js. Este proyecto sirve como capstone del programa JavaScript MEAN Mastery, integrando APIs backend avanzadas, interfaces frontend modernas, despliegue de nivel producción y prácticas de pruebas de nivel empresarial. La aplicación es una plataforma real de comercio electrónico que permite a los administradores gestionar productos y a los compradores realizar pedidos sin procesamiento de pagos electrónicos.

## Glosario

- **Sistema**: La aplicación del Proyecto Final MEAN Stack Ecommerce (API backend + UI frontend)
- **Usuario**: Una persona que interactúa con la aplicación (administrador o comprador)
- **Administrador**: Usuario con permisos para crear, actualizar y eliminar productos
- **Comprador**: Usuario que puede ver productos, agregar al carrito y realizar pedidos
- **Producto**: Un artículo disponible para compra con nombre, descripción, precio, imagen y cantidad en stock
- **Carrito de Compras**: Colección temporal de productos seleccionados por un comprador antes de realizar un pedido
- **Pedido**: Una solicitud de compra de productos realizada por un comprador sin procesamiento de pago electrónico
- **API Backend**: Servidor NestJS que proporciona endpoints RESTfull API
- **UI Frontend**: Aplicación Angular con componentes Material Design y atomic design
- **Base de Datos**: Instancia MongoDB que almacena usuarios, productos, carritos y pedidos
- **Autenticación**: Autenticación y autorización basada en JWT y hashing para contraseñas
- **Entorno de Producción**: Aplicación desplegada accesible a través de URL pública con monitoreo y logging

## Requerimientos

### Requerimiento 1: Autenticación y Autorización de Usuarios

**Historia de Usuario:** Como usuario, quiero autenticarme de forma segura en el sistema con roles diferenciados (administrador o comprador), para que mis datos estén protegidos y solo pueda acceder a funcionalidades apropiadas para mi rol.

#### Criterios de Aceptación

1. CUANDO un usuario envía credenciales válidas (correo y contraseña), EL Sistema DEBE autenticar al usuario y devolver un token JWT válido por 24 horas
2. CUANDO un usuario envía credenciales inválidas, EL Sistema DEBE rechazar el intento de autenticación y devolver un mensaje de error descriptivo
3. CUANDO un usuario autenticado realiza una solicitud con un token expirado, EL Sistema DEBE devolver una respuesta 401 No Autorizado
4. CUANDO un usuario cierra sesión, EL Sistema DEBE invalidar su token actual y requerir re-autenticación para solicitudes posteriores
5. CUANDO un usuario intenta acceder a funcionalidades de administrador, EL Sistema DEBE verificar que el usuario tiene rol de administrador y denegar acceso si no lo tiene
6. CUANDO un usuario se registra con una nueva cuenta, EL Sistema DEBE validar el formato del correo, aplicar requisitos de fortaleza de contraseña (mínimo 8 caracteres, mayúscula, minúscula, número), asignar rol de comprador por defecto y crear la cuenta

### Requerimiento 2: Gestión de Productos (Administrador)

**Historia de Usuario:** Como administrador, quiero crear, actualizar y eliminar productos en el catálogo, para que pueda mantener el inventario actualizado y disponible para los compradores.

#### Criterios de Aceptación

1. CUANDO un administrador crea un nuevo producto, EL Sistema DEBE almacenar el producto con nombre, descripción, precio, cantidad en stock, categoría, imagen URL y fecha de creación
2. CUANDO un administrador actualiza un producto existente, EL Sistema DEBE persistir los cambios y actualizar la marca de tiempo de última modificación
3. CUANDO un administrador elimina un producto, EL Sistema DEBE remover el producto del catálogo y de cualquier carrito de compras activo
4. CUANDO un administrador intenta crear un producto con datos incompletos, EL Sistema DEBE rechazar la creación y devolver un mensaje de error indicando los campos requeridos
5. CUANDO un administrador actualiza la cantidad en stock de un producto, EL Sistema DEBE reflejar el cambio inmediatamente en el catálogo
6. CUANDO un administrador ve la lista de productos, EL Sistema DEBE mostrar todos los productos con opciones para editar, eliminar y ver detalles

### Requerimiento 3: Catálogo de Productos (Comprador)

**Historia de Usuario:** Como comprador, quiero ver un catálogo de productos disponibles con detalles, filtros y búsqueda, para que pueda encontrar fácilmente los productos que deseo comprar.

#### Criterios de Aceptación

1. CUANDO un comprador accede al catálogo, EL Sistema DEBE mostrar todos los productos disponibles (con cantidad en stock > 0) con nombre, precio, imagen y descripción breve
2. CUANDO un comprador busca productos por nombre, EL Sistema DEBE devolver productos que coincidan con la búsqueda de forma case-insensitive
3. CUANDO un comprador filtra por categoría, EL Sistema DEBE mostrar solo productos de la categoría seleccionada
4. CUANDO un comprador ordena los productos, EL Sistema DEBE permitir ordenar por precio (ascendente/descendente) y por nombre (A-Z/Z-A)
5. CUANDO un comprador ve un producto agotado (cantidad en stock = 0), EL Sistema DEBE mostrar el producto como no disponible y deshabilitar la opción de agregar al carrito
6. CUANDO un comprador ve los detalles de un producto, EL Sistema DEBE mostrar nombre, descripción completa, precio, cantidad en stock, categoría e imagen

### Requerimiento 4: Carrito de Compras

**Historia de Usuario:** Como comprador, quiero agregar productos a un carrito, modificar cantidades y eliminar productos, para que pueda preparar mi pedido antes de realizar la compra.

#### Criterios de Aceptación

1. CUANDO un comprador agrega un producto al carrito, EL Sistema DEBE almacenar el producto con la cantidad seleccionada en el carrito del usuario
2. CUANDO un comprador intenta agregar una cantidad mayor a la disponible en stock, EL Sistema DEBE rechazar la acción y mostrar un mensaje indicando la cantidad máxima disponible
3. CUANDO un comprador modifica la cantidad de un producto en el carrito, EL Sistema DEBE actualizar la cantidad y recalcular el total del carrito
4. CUANDO un comprador elimina un producto del carrito, EL Sistema DEBE remover el producto y actualizar el total del carrito
5. CUANDO un comprador ve su carrito, EL Sistema DEBE mostrar todos los productos agregados con cantidad, precio unitario, subtotal por producto y total del carrito
6. CUANDO un comprador vacía el carrito, EL Sistema DEBE remover todos los productos y mostrar un mensaje indicando que el carrito está vacío

### Requerimiento 5: Proceso de Checkout

**Historia de Usuario:** Como comprador, quiero completar el proceso de checkout ingresando información de envío y confirmar mi pedido, para que pueda finalizar mi compra sin procesamiento de pago electrónico.

#### Criterios de Aceptación

1. CUANDO un comprador inicia el checkout, EL Sistema DEBE mostrar un formulario para ingresar información de envío (nombre completo, dirección, ciudad, código postal, teléfono)
2. CUANDO un comprador completa el formulario de envío, EL Sistema DEBE validar que todos los campos requeridos estén completos y tengan formato válido
3. CUANDO un comprador revisa su pedido antes de confirmar, EL Sistema DEBE mostrar resumen del pedido con productos, cantidades, precios y total
4. CUANDO un comprador confirma el pedido, EL Sistema DEBE crear el pedido en la base de datos con estado "Pendiente" y vaciar el carrito del usuario
5. CUANDO un pedido es creado exitosamente, EL Sistema DEBE mostrar un mensaje de confirmación con número de pedido y detalles del envío
6. CUANDO un comprador intenta hacer checkout con carrito vacío, EL Sistema DEBE mostrar un mensaje de error y redirigir al catálogo

### Requerimiento 6: Gestión de Pedidos (Administrador)

**Historia de Usuario:** Como administrador, quiero ver y gestionar todos los pedidos realizados, para que pueda procesar y rastrear los envíos.

#### Criterios de Aceptación

1. CUANDO un administrador accede a la sección de pedidos, EL Sistema DEBE mostrar una lista de todos los pedidos con número de pedido, cliente, fecha, estado y total
2. CUANDO un administrador ve los detalles de un pedido, EL Sistema DEBE mostrar información del cliente, productos pedidos, cantidades, precios y dirección de envío
3. CUANDO un administrador actualiza el estado de un pedido, EL Sistema DEBE cambiar el estado (Pendiente, Procesando, Enviado, Entregado, Cancelado) y actualizar la marca de tiempo
4. CUANDO un administrador cancela un pedido, EL Sistema DEBE cambiar el estado a "Cancelado" y restaurar las cantidades de productos al stock
5. CUANDO un administrador filtra pedidos por estado, EL Sistema DEBE mostrar solo los pedidos con el estado seleccionado
6. CUANDO un administrador busca un pedido por número, EL Sistema DEBE devolver el pedido específico con todos sus detalles

### Requerimiento 7: Historial de Pedidos (Comprador)

**Historia de Usuario:** Como comprador, quiero ver el historial de mis pedidos anteriores, para que pueda rastrear mis compras y ver el estado de mis pedidos.

#### Criterios de Aceptación

1. CUANDO un comprador accede a su historial de pedidos, EL Sistema DEBE mostrar todos sus pedidos anteriores con número, fecha, estado y total
2. CUANDO un comprador ve los detalles de un pedido anterior, EL Sistema DEBE mostrar productos pedidos, cantidades, precios, dirección de envío y estado actual
3. CUANDO un comprador ve un pedido con estado "Enviado" o "Entregado", EL Sistema DEBE mostrar la información de envío
4. CUANDO un comprador intenta ver pedidos de otro usuario, EL Sistema DEBE denegar el acceso y mostrar un mensaje de error
5. CUANDO un comprador filtra su historial por estado, EL Sistema DEBE mostrar solo sus pedidos con el estado seleccionado
6. CUANDO un comprador busca un pedido por número, EL Sistema DEBE devolver su pedido específico si existe

### Requerimiento 8: Interfaz de Usuario Frontend con Material Design

**Historia de Usuario:** Como usuario, quiero una interfaz intuitiva y responsiva construida con Angular y Material Design, para que pueda navegar fácilmente por el ecommerce en cualquier dispositivo.

#### Criterios de Aceptación

1. CUANDO la aplicación carga, LA UI Frontend DEBE mostrar un diseño responsivo que se adapte a tamaños de pantalla de escritorio, tablet y móvil
2. CUANDO un usuario navega entre páginas, LA UI Frontend DEBE usar enrutamiento de Angular para cargar contenido sin recargas de página completa
3. CUANDO un usuario interactúa con formularios, LA UI Frontend DEBE proporcionar retroalimentación de validación en tiempo real y componentes Material Design
4. CUANDO un usuario ve el catálogo de productos, LA UI Frontend DEBE mostrar tarjetas de producto con imagen, nombre, precio y botón de agregar al carrito
5. CUANDO un usuario realiza una acción, LA UI Frontend DEBE mostrar estados de carga apropiados y notificaciones de éxito/error
6. CUANDO un usuario no está autenticado, LA UI Frontend DEBE redirigir a la página de inicio de sesión y prevenir acceso a rutas protegidas

### Requerimiento 9: API Backend Avanzada

**Historia de Usuario:** Como desarrollador, quiero una API backend bien estructurada construida con NestJS, para que el frontend pueda comunicarse confiablemente con el sistema.

#### Criterios de Aceptación

1. CUANDO un cliente realiza una solicitud a la API, LA API Backend DEBE validar el formato de la solicitud y devolver códigos de estado HTTP apropiados (200, 201, 400, 401, 403, 404, 500)
2. CUANDO la API Backend procesa una solicitud, LA API Backend DEBE implementar manejo de errores apropiado y devolver mensajes de error descriptivos
3. CUANDO la API Backend recibe una solicitud, LA API Backend DEBE registrar los detalles de la solicitud (método, ruta, estado, tiempo de respuesta) para monitoreo
4. CUANDO la API Backend procesa múltiples solicitudes concurrentes, LA API Backend DEBE manejarlas eficientemente sin corrupción de datos
5. CUANDO la API Backend necesita devolver listas de productos o pedidos, LA API Backend DEBE implementar paginación (20 elementos por página por defecto)
6. CUANDO la API Backend recibe entrada inválida, LA API Backend DEBE validar y sanitizar la entrada antes de procesarla

### Requerimiento 10: Diseño de Base de Datos y Persistencia de Datos

**Historia de Usuario:** Como arquitecto de sistemas, quiero un esquema de base de datos MongoDB bien diseñado, para que los datos estén organizados, sean consultables y tengan buen rendimiento.

#### Criterios de Aceptación

1. CUANDO los datos se almacenan en la base de datos, LA Base de Datos DEBE usar índices apropiados en campos consultados frecuentemente (userId, productId, status, email)
2. CUANDO un usuario es eliminado, LA Base de Datos DEBE manejar eliminaciones suaves para mantener integridad referencial con sus pedidos
3. CUANDO la base de datos almacena documentos, LA Base de Datos DEBE aplicar validación de esquema para asegurar integridad de datos
4. CUANDO la base de datos es consultada, LA Base de Datos DEBE devolver resultados dentro de 200ms para consultas típicas
5. CUANDO los datos se almacenan, LA Base de Datos DEBE mantener integridad referencial entre colecciones (usuarios, productos, carritos, pedidos)
6. CUANDO un producto es eliminado, LA Base de Datos DEBE remover referencias del producto en carritos y pedidos

### Requerimiento 11: Estrategia de Pruebas - Unitarias, Integración y E2E

**Historia de Usuario:** Como desarrollador, quiero cobertura de pruebas completa incluyendo pruebas unitarias, de integración y end-to-end, para que la aplicación sea confiable y las regresiones se detecten temprano.

#### Criterios de Aceptación

1. CUANDO se ejecutan pruebas unitarias, LA Suite de Pruebas DEBE verificar funciones individuales y componentes en aislamiento con al menos 80% de cobertura de código
2. CUANDO se ejecutan pruebas de integración, LA Suite de Pruebas DEBE verificar que múltiples componentes funcionen correctamente juntos (endpoints de API con base de datos)
3. CUANDO se ejecutan pruebas end-to-end, LA Suite de Pruebas DEBE verificar flujos de usuario completos (login, búsqueda de productos, agregar al carrito, checkout)
4. CUANDO se ejecutan pruebas, LA Suite de Pruebas DEBE completar todas las pruebas dentro de 5 minutos
5. CUANDO una prueba falla, LA Suite de Pruebas DEBE proporcionar mensajes de error claros indicando qué falló y por qué
6. CUANDO se realiza un commit de código, LA Suite de Pruebas DEBE ejecutarse automáticamente a través del pipeline CI/CD y bloquear fusiones si las pruebas fallan

### Requerimiento 12: Despliegue en Producción y DevOps

**Historia de Usuario:** Como ingeniero DevOps, quiero que la aplicación se despliegue en un entorno de producción con monitoreo, logging y despliegue automatizado, para que el sistema sea confiable y los problemas se identifiquen rápidamente.

#### Criterios de Aceptación

1. CUANDO la aplicación se despliega, EL Entorno de Producción DEBE ser accesible a través de una URL pública con encriptación HTTPS
2. CUANDO la aplicación está en ejecución, EL Entorno de Producción DEBE registrar todos los errores y eventos importantes en un sistema de logging centralizado
3. CUANDO la aplicación experimenta carga alta, EL Entorno de Producción DEBE escalar automáticamente para manejar tráfico aumentado
4. CUANDO ocurre un error en producción, EL Entorno de Producción DEBE enviar alertas al equipo de desarrollo
5. CUANDO se realiza un push de código a la rama principal, EL Pipeline CI/CD DEBE construir, probar y desplegar automáticamente la aplicación
6. CUANDO la aplicación se despliega, EL Entorno de Producción DEBE mantener una estrategia de respaldo de base de datos con respaldos diarios

### Requerimiento 13: Optimización de Rendimiento

**Historia de Usuario:** Como usuario, quiero que la aplicación cargue rápidamente y responda a las interacciones suavemente, para que tenga una buena experiencia de usuario.

#### Criterios de Aceptación

1. CUANDO la aplicación frontend carga, LA UI Frontend DEBE cargar la página inicial dentro de 3 segundos en una conexión 4G
2. CUANDO un usuario interactúa con la UI, LA UI Frontend DEBE responder a las acciones del usuario dentro de 100ms
3. CUANDO la API procesa una solicitud, LA API Backend DEBE responder dentro de 500ms para consultas típicas
4. CUANDO el frontend carga imágenes de productos, LA UI Frontend DEBE usar carga perezosa y compresión para minimizar ancho de banda
5. CUANDO la base de datos es consultada, LA Base de Datos DEBE usar índices y optimización de consultas para minimizar tiempo de respuesta
6. CUANDO la aplicación se despliega, EL Entorno de Producción DEBE usar estrategias de caché (caché HTTP, caché de consultas de base de datos) para mejorar rendimiento

### Requerimiento 14: Mejores Prácticas de Seguridad

**Historia de Usuario:** Como usuario consciente de la seguridad, quiero que la aplicación implemente mejores prácticas de seguridad, para que mis datos estén protegidos contra acceso no autorizado y ataques.

#### Criterios de Aceptación

1. CUANDO un usuario envía datos a la API, EL Sistema DEBE sanitizar y validar toda entrada para prevenir inyección SQL y ataques XSS
2. CUANDO un usuario se autentica, EL Sistema DEBE usar bcrypt o similar para hacer hash de contraseñas y nunca almacenar contraseñas en texto plano
3. CUANDO la API se comunica con el frontend, EL Sistema DEBE usar encriptación HTTPS/TLS para todos los datos en tránsito
4. CUANDO un usuario realiza una solicitud, EL Sistema DEBE implementar CORS (Cross-Origin Resource Sharing) para prevenir solicitudes cross-origin no autorizadas
5. CUANDO la API recibe una solicitud, EL Sistema DEBE implementar limitación de velocidad para prevenir ataques de fuerza bruta y DDoS
6. CUANDO datos sensibles se registran, EL Sistema DEBE enmascarar o excluir información sensible (contraseñas, tokens) de los logs

### Requerimiento 15: Documentación y Experiencia del Desarrollador

**Historia de Usuario:** Como desarrollador, quiero documentación completa y una estructura de proyecto clara, para que pueda entender la base de código y contribuir efectivamente.

#### Criterios de Aceptación

1. CUANDO un desarrollador clona el repositorio, LA Estructura del Proyecto DEBE incluir un README claro con instrucciones de configuración y descripción general del proyecto
2. CUANDO un desarrollador revisa el código, EL Código DEBE incluir comentarios explicando lógica compleja y reglas de negocio
3. CUANDO un desarrollador necesita entender la API, LA Documentación de API DEBE incluir descripciones de endpoints, ejemplos de solicitud/respuesta y códigos de error
4. CUANDO un desarrollador configura el proyecto localmente, EL Proceso de Configuración DEBE estar automatizado con scripts (npm install, siembra de base de datos, configuración de entorno)
5. CUANDO un desarrollador revisa la arquitectura, LA Documentación de Arquitectura DEBE incluir diagramas y explicaciones de componentes del sistema y flujo de datos
6. CUANDO un desarrollador contribuye código, LA Estructura del Proyecto DEBE seguir convenciones de nombres consistentes y directrices de estilo de código
