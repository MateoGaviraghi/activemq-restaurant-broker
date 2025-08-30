# 🍕 ActiveMQ Restaurant Broker - LISTO ✅

## ✅ Estado del Proyecto: COMPLETADO

### 🏗️ Arquitectura Implementada

```
[Backend NestJS]
    ↓ JSON: {"restaurantId": "REST_001", "message": "ticket texto"}
[ActiveMQ Broker - restaurant-broker]
    ↓ Topic: restaurant.REST_001.orders
[Sistema Local Tomy] → [Impresora]
```

### 📋 Componentes Instalados y Configurados

#### ✅ ActiveMQ Broker (FUNCIONANDO)

- **Versión**: Apache ActiveMQ 6.1.7
- **Nombre**: restaurant-broker
- **Puerto TCP**: 61616 (para Java clients)
- **Puerto STOMP**: 61613 (protocolo alternativo)
- **Puerto WebSocket**: 61614 (apps web)
- **Consola Web**: http://localhost:8161 (admin/admin)

#### ✅ Configuración Optimizada para Restaurantes

- **Topics dinámicos**: `restaurant.{RESTAURANT_ID}.orders`
- **Memoria por topic**: 64MB
- **Mensajes pendientes**: 5000 por topic
- **Sin bloqueo de productores** (backend nunca se cuelga)
- **Memoria total**: 80% del heap JVM
- **Almacenamiento**: 10GB (realista)

#### ✅ Scripts de Administración

- `start-broker.sh` - Iniciar el broker
- `stop-broker.sh` - Detener el broker
- `restart-broker.sh` - Reiniciar el broker
- `test-broker.sh` - Verificar estado

### 🧪 Formato de Mensaje Ultra Simple

```json
{
  "restaurantId": "REST_001",
  "message": "=== PEDIDO #12345 ===\nMesa: 5\nCliente: Juan Pérez\n\n2x Pizza Margarita.....$31.00\n2x Coca Cola...........$5.00\n ___________\nTOTAL:................$36.00\n\n¡Gracias por su compra!"
}
```

**Ventajas del formato simple:**

- ✅ Solo 2 campos JSON
- ✅ Backend controla formato completo
- ✅ Sistema local solo imprime
- ✅ Genérico para tickets/etiquetas/reportes

### 🚀 Cómo Usar el Broker

#### Para Iniciar/Detener:

```bash
# Iniciar broker
./start-broker.sh

# Verificar estado
./test-broker.sh

# Detener broker
./stop-broker.sh

# Reiniciar broker
./restart-broker.sh
```

#### Para el Backend (Java/NestJS):

```java
// 1. Conectar a tcp://localhost:61616
// 2. Calcular topic: "restaurant." + restaurantId + ".orders"
// 3. Enviar JSON simple con restaurantId + message
// 4. ¡Listo! El sistema local lo recibe automáticamente
```

#### Para Sistema Local (Tomy):

```java
// 1. Conectar a tcp://localhost:61616
// 2. Suscribirse a: "restaurant.MI_RESTAURANT_ID.orders"
// 3. Recibir JSON y extraer campo "message"
// 4. ¡Imprimir directamente!
```

### 🔗 Recursos y Accesos

- **Consola Web**: http://localhost:8161
  - Usuario: `admin`
  - Contraseña: `admin`
- **URL TCP para Java**: `tcp://localhost:61616`
- **Configuración**: `apache-activemq-6.1.7/conf/activemq.xml`
- **Logs**: `apache-activemq-6.1.7/data/activemq.log`

### 📁 Estructura Final del Proyecto

```
activemq-restaurant-broker/
├── apache-activemq-6.1.7/          # ✅ Broker instalado y configurado
│   ├── bin/activemq                # Ejecutable del broker
│   ├── conf/activemq.xml           # ✅ Configuración optimizada
│   ├── conf/activemq.xml.backup    # ✅ Respaldo de configuración original
│   ├── data/                       # Persistencia de mensajes
│   └── lib/                        # Librerías
├── start-broker.sh                 # ✅ Script para iniciar
├── stop-broker.sh                  # ✅ Script para detener
├── restart-broker.sh               # ✅ Script para reiniciar
├── test-broker.sh                  # ✅ Script para verificar estado
├── instruccionesActivarMQbrokers.md # ✅ Documentación original
└── README-BROKER-LISTO.md          # ✅ Este archivo
```

### 🎉 ¡EL BROKER ESTÁ LISTO!

**Para tu backend NestJS y sistemas locales:**

1. **Conectarse a**: `tcp://localhost:61616`
2. **Enviar a topic**: `restaurant.{RESTAURANT_ID}.orders`
3. **Formato JSON**: `{"restaurantId": "REST_001", "message": "texto del ticket"}`
4. **¡Funciona automáticamente!**

---

**💡 Nota importante**: Este broker es independiente y puede recibir conexiones de múltiples backends y sistemas locales simultáneamente. Cada restaurante solo recibe sus propios pedidos gracias al patrón de topics dinámicos.
