# 🔗 SOLICITUD DE INFORMACIÓN - BROKER ACTIVEMQ EXISTENTE

## 📋 CONTEXTO

El broker ActiveMQ ya está implementado y funcionando. Necesito la información de conexión y configuración para integrarlo con mi aplicación NestJS de restaurantes.

## 🚨 INFORMACIÓN QUE NECESITO:

### 1. 📡 DATOS DE CONEXIÓN:

- **Host/IP del servidor**: (ej: 192.168.1.100, mi-servidor.com)
- **Puerto STOMP**: (generalmente 61613)
- **Puerto TCP/OpenWire**: (generalmente 61616)
- **Puerto consola web**: (generalmente 8161)
- **Usuario y contraseña**: para autenticación STOMP

### 2. 📋 NOMBRES DE COLAS/TOPICS CONFIGURADOS:

- ¿Qué colas están creadas para órdenes?
- ¿Cómo están nombrados los topics por restaurante?
- ¿Hay algún patrón específico? (ej: /queue/orders, /topic/restaurant-{id})
- ¿Usan prefijos específicos? (ej: /topic/, /queue/)

### 3. 📨 CONFIGURACIÓN DE MENSAJES:

- ¿Qué headers son requeridos?
- ¿Los mensajes deben tener algún formato específico?
- ¿Hay TTL (tiempo de vida) configurado?
- ¿Están habilitados los mensajes persistentes?
- ¿Formato JSON, XML, o texto plano?

### 4. 🔐 ACCESOS Y PERMISOS:

- **URL de consola web**: para monitoreo
- **Credenciales de admin**: para ver colas y mensajes
- ¿Hay restricciones de IP?
- ¿Requiere SSL/TLS?
- ¿Autenticación obligatoria?

### 5. 🧪 TESTING:

- ¿Cómo puedo probar que la conexión funciona?
- ¿Hay algún endpoint de health check?
- ¿Puedo enviar un mensaje de prueba?
- ¿Hay herramientas de testing disponibles?

### 6. ⚙️ CONFIGURACIÓN ESPECÍFICA:

- ¿Hay variables de entorno especiales?
- ¿Timeouts configurados?
- ¿Límites de conexiones concurrentes?
- ¿Configuración de clustering?
- ¿Configuración de failover?

### 7. 🏗️ ARQUITECTURA ACTUAL:

- ¿Cuántos brokers hay?
- ¿Hay load balancer?
- ¿Es desarrollo, staging o producción?
- ¿Hay monitoreo configurado?

## 📄 FORMATO DE RESPUESTA PREFERIDO:

```bash
# ===== CONFIGURACIÓN DE CONEXIÓN =====
ACTIVEMQ_HOST=tu-servidor.com
ACTIVEMQ_STOMP_PORT=61613
ACTIVEMQ_TCP_PORT=61616
ACTIVEMQ_USERNAME=usuario
ACTIVEMQ_PASSWORD=contraseña

# ===== URLs IMPORTANTES =====
CONSOLA_WEB=http://tu-servidor.com:8161/admin
HEALTH_CHECK=http://tu-servidor.com:8161/api/jolokia
ADMIN_USER=admin
ADMIN_PASS=admin

# ===== COLAS CONFIGURADAS =====
QUEUE_ORDERS=/queue/restaurant.orders
TOPIC_PATTERN=/topic/restaurant.{restaurantId}
# Ejemplos:
# /topic/restaurant.REST_001.orders
# /topic/restaurant.REST_002.orders

# ===== CONFIGURACIÓN DE MENSAJES =====
MESSAGE_FORMAT=JSON
PERSISTENT_MESSAGES=true
MESSAGE_TTL=3600000
REQUIRED_HEADERS=Content-Type,Destination

# ===== CONFIGURACIÓN AVANZADA =====
MAX_CONNECTIONS=100
CONNECTION_TIMEOUT=30000
SSL_ENABLED=false
CLUSTERING_ENABLED=false
```

## ❓ PREGUNTAS ADICIONALES:

1. **¿Está en producción o desarrollo?**
2. **¿Hay documentación adicional?**
3. **¿Alguna consideración especial para la integración?**
4. **¿Hay restricciones de horarios para testing?**
5. **¿Necesito acceso VPN para conectarme?**
6. **¿Hay logs centralizados para troubleshooting?**
7. **¿Quién es el contacto técnico para soporte?**

## 🎯 OBJETIVO FINAL:

Esta información me permitirá configurar mi aplicación NestJS para:

- ✅ Conectarse correctamente al broker
- ✅ Enviar mensajes de órdenes a restaurantes específicos
- ✅ Implementar reconexión automática
- ✅ Manejar errores apropiadamente
- ✅ Monitorear el estado de las conexiones

## 📋 LISTA DE VERIFICACIÓN:

Por favor, confirma que tienes:

- [ ] Datos de conexión completos
- [ ] Credenciales de acceso
- [ ] Nombres exactos de topics/colas
- [ ] Formato de mensajes esperado
- [ ] URL de consola web funcional
- [ ] Permisos para testing

---

**💬 Nota**: Si no tienes alguna información específica, indica "No configurado" o "Por defecto" para que pueda ajustar mi implementación en consecuencia.
