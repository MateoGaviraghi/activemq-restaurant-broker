# 🔐 ActiveMQ Restaurant Broker - Credenciales de Acceso

## 🌐 Consola Web de Administración

**URL**: http://localhost:8161/admin

### 👤 Credenciales por Defecto:

- **Usuario**: `admin`
- **Contraseña**: `admin`

### 🚨 Si tienes error 401 Unauthorized:

1. **Verifica que uses la URL completa**: `http://localhost:8161/admin`
2. **Credenciales correctas**: admin / admin
3. **Si persiste el error**, puedes acceder directamente a:
   - **Tópicos**: http://localhost:8161/admin/topics.jsp
   - **Colas**: http://localhost:8161/admin/queues.jsp
   - **Conexiones**: http://localhost:8161/admin/connections.jsp

### 🔧 Configuración de Usuarios

Los usuarios están definidos en:

- `conf/users.properties`: admin=admin
- `conf/credentials.properties`: system/manager, guest/password

### 🧪 Para Probar el Broker Programáticamente:

```java
// Conexión TCP (sin autenticación)
ConnectionFactory factory = new ActiveMQConnectionFactory("tcp://localhost:61616");
Connection connection = factory.createConnection();
```

```javascript
// Para NestJS con node-activemq o similar
const connection = await connect("tcp://localhost:61616");
```

### 📡 Puertos Disponibles:

- **61616**: TCP/OpenWire (Java, NestJS)
- **61613**: STOMP
- **61614**: WebSocket
- **8161**: Consola Web (requiere login)

### 🍕 Topics de Restaurantes:

- `restaurant.REST_001.orders`
- `restaurant.REST_002.orders`
- `restaurant.{CUALQUIER_ID}.orders`

---

**💡 Nota**: El error 401 en la consola web es normal si no ingresas credenciales. El broker TCP funciona sin autenticación para desarrollo.
