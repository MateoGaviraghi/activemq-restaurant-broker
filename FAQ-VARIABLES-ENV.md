# 🔧 Configuración de Variables ENV para ActiveMQ - RESPUESTAS COMPLETAS

## ❓ Preguntas Frecuentes sobre Variables ENV

### 🔐 **ACTIVEMQ_USERNAME y ACTIVEMQ_PASSWORD**

**RESPUESTA SIMPLE:**

```env
ACTIVEMQ_USERNAME=
ACTIVEMQ_PASSWORD=
```

**✅ DÉJALAS VACÍAS** - Tu broker NO requiere autenticación

---

**¿De dónde salen estos valores?**

1. **Para desarrollo (tu caso actual):**

   - Username: `` (vacío)
   - Password: `` (vacío)
   - **Razón**: El broker está configurado SIN autenticación obligatoria

2. **Si quisieras activar autenticación (opcional):**

   - Se configuran en: `apache-activemq-6.1.7/conf/credentials.properties`
   - Valores por defecto: `system/manager` o `guest/password`

3. **Para producción con seguridad:**
   - Los creas tú editando `credentials.properties`
   - Ejemplo: `restaurant_user/mi_password_segura`

---

### 🔒 **ACTIVEMQ_SSL_KEY_PATH y ACTIVEMQ_SSL_CERT_PATH**

**RESPUESTA SIMPLE:**

```env
ACTIVEMQ_SSL_KEY_PATH=
ACTIVEMQ_SSL_CERT_PATH=
```

**✅ DÉJALAS VACÍAS** - Tu broker NO usa SSL/HTTPS

---

**¿De dónde salen estos valores?**

1. **Para desarrollo (tu caso actual):**

   - SSL Key Path: `` (vacío)
   - SSL Cert Path: `` (vacío)
   - **Razón**: Usas conexiones HTTP/TCP normales (sin encriptar)

2. **Si quisieras activar SSL (opcional para producción):**

   - Necesitarías generar certificados SSL
   - Ejemplo:
     ```env
     ACTIVEMQ_SSL_KEY_PATH=/path/to/server.key
     ACTIVEMQ_SSL_CERT_PATH=/path/to/server.crt
     ```

3. **Para generar certificados SSL (avanzado):**
   ```bash
   # Generar certificado auto-firmado (solo desarrollo)
   openssl req -x509 -newkey rsa:4096 -keyout server.key -out server.crt -days 365 -nodes
   ```

---

## 📄 **Tu archivo .env COMPLETO para desarrollo:**

```env
# ========================================
# 🔗 CONFIGURACIÓN ACTIVEMQ BROKER
# ========================================

# Conexión principal TCP (para producir mensajes)
ACTIVEMQ_HOST=localhost
ACTIVEMQ_PORT=61616
ACTIVEMQ_PROTOCOL=tcp

# Conexión STOMP (alternativa más ligera)
ACTIVEMQ_STOMP_HOST=localhost
ACTIVEMQ_STOMP_PORT=61613

# Credenciales (VACÍAS para desarrollo local)
ACTIVEMQ_USERNAME=
ACTIVEMQ_PASSWORD=

# SSL/TLS (VACÍAS para desarrollo local)
ACTIVEMQ_SSL_KEY_PATH=
ACTIVEMQ_SSL_CERT_PATH=

# ========================================
# 🍕 CONFIGURACIÓN RESTAURANT TOPICS
# ========================================

# Patrón de topics para restaurantes
RESTAURANT_TOPIC_PREFIX=restaurant
RESTAURANT_TOPIC_SUFFIX=orders

# ========================================
# 🌐 CONFIGURACIÓN WEB CONSOLE (solo info)
# ========================================

# URL de la consola de administración
ACTIVEMQ_WEB_CONSOLE=http://localhost:8161/admin
ACTIVEMQ_ADMIN_USER=admin
ACTIVEMQ_ADMIN_PASSWORD=admin

# ========================================
# ⚙️ CONFIGURACIÓN APLICACIÓN
# ========================================

# Puerto donde corre tu API NestJS
PORT=3000

# Ambiente de la aplicación
NODE_ENV=development

# Timeout para conexiones (en milisegundos)
ACTIVEMQ_CONNECTION_TIMEOUT=5000
```

---

## 🚀 **Para diferentes ambientes:**

### 📍 **Desarrollo Local (.env.development)**

```env
# Sin autenticación, sin SSL
ACTIVEMQ_HOST=localhost
ACTIVEMQ_STOMP_HOST=localhost
ACTIVEMQ_STOMP_PORT=61613
ACTIVEMQ_USERNAME=
ACTIVEMQ_PASSWORD=
ACTIVEMQ_SSL_KEY_PATH=
ACTIVEMQ_SSL_CERT_PATH=
```

### 🏢 **Producción (.env.production)**

```env
# Con autenticación y SSL
ACTIVEMQ_HOST=mi-servidor-activemq.com
ACTIVEMQ_STOMP_HOST=mi-servidor-activemq.com
ACTIVEMQ_STOMP_PORT=61614
ACTIVEMQ_USERNAME=restaurant_user
ACTIVEMQ_PASSWORD=password_super_segura
ACTIVEMQ_SSL_KEY_PATH=/etc/ssl/private/activemq.key
ACTIVEMQ_SSL_CERT_PATH=/etc/ssl/certs/activemq.crt
```

---

## ✅ **Verificación: ¿Está todo correcto?**

### 1. **Verificar tu configuración actual:**

```bash
# En tu proyecto NestJS
cat .env | grep ACTIVEMQ
```

### 2. **Probar conexión sin autenticación:**

```bash
# Debe conectar exitosamente
telnet localhost 61613
```

### 3. **Ver logs del broker:**

```bash
# Desde tu carpeta del broker
tail -f apache-activemq-6.1.7/data/activemq.log
```

---

## 🎯 **RESUMEN SÚPER SIMPLE:**

**¿Qué valores poner en tu .env AHORA?**

```env
ACTIVEMQ_USERNAME=          # ← VACÍO (sin autenticación)
ACTIVEMQ_PASSWORD=          # ← VACÍO (sin autenticación)
ACTIVEMQ_SSL_KEY_PATH=      # ← VACÍO (sin SSL)
ACTIVEMQ_SSL_CERT_PATH=     # ← VACÍO (sin SSL)
```

**¡Eso es todo! Tu broker funciona perfectamente sin estas opciones. 🎉**

**Cuando vayas a producción, ahí sí podrás configurar autenticación y SSL si lo necesitas.**
