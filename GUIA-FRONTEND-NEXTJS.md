# 🍕 ActiveMQ Restaurant Broker - Guía de Instalación para Frontend Next.js

## 📋 Requisitos Previos

- **Java 17 o superior** (OpenJDK recomendado)
- **Node.js 18+** (para desarrollo frontend)
- **Sistema operativo**: Windows, Linux, o macOS
- **RAM mínima**: 2GB disponibles
- **Espacio en disco**: 1GB

## 🎯 Objetivo

Instalar y configurar un broker ActiveMQ que permitirá:

- Enviar pedidos desde el frontend a múltiples restaurantes
- Cada restaurante recibe solo sus pedidos específicos
- Sistema local en cada restaurante para imprimir tickets
- Monitoreo en tiempo real desde la consola web

## 🚀 Instalación Paso a Paso

### Paso 1: Verificar Java

```bash
java -version
```

**Si no tienes Java**, descargar desde: https://adoptium.net/

- Elegir OpenJDK 17 o superior
- Instalar y verificar que funciona

### Paso 2: Crear directorio del proyecto

```bash
# Crear carpeta (puede ser en cualquier ubicación)
mkdir activemq-restaurant-broker
cd activemq-restaurant-broker
```

### Paso 3: Descargar ActiveMQ

**En Windows (PowerShell o Git Bash):**

```bash
curl -L -o apache-activemq-6.1.7-bin.tar.gz "https://archive.apache.org/dist/activemq/6.1.7/apache-activemq-6.1.7-bin.tar.gz"
tar -xzf apache-activemq-6.1.7-bin.tar.gz
del apache-activemq-6.1.7-bin.tar.gz
```

**En Linux/macOS:**

```bash
curl -L -o apache-activemq-6.1.7-bin.tar.gz "https://archive.apache.org/dist/activemq/6.1.7/apache-activemq-6.1.7-bin.tar.gz"
tar -xzf apache-activemq-6.1.7-bin.tar.gz
rm apache-activemq-6.1.7-bin.tar.gz
```

### Paso 4: Configurar el Broker

Abrir el archivo `apache-activemq-6.1.7/conf/activemq.xml` con cualquier editor de texto.

**Cambio 1: Nombre del broker**

```xml
<!-- Buscar esta línea (aprox. línea 33) -->
<broker xmlns="http://activemq.apache.org/schema/core" brokerName="localhost" dataDirectory="${activemq.data}">

<!-- Cambiar "localhost" por "restaurant-broker" -->
<broker xmlns="http://activemq.apache.org/schema/core" brokerName="restaurant-broker" dataDirectory="${activemq.data}">
```

**Cambio 2: Políticas para restaurantes**

```xml
<!-- Buscar la sección destinationPolicy (aprox. línea 35-50) -->
<destinationPolicy>
    <policyMap>
      <policyEntries>
        <!-- REEMPLAZAR todo el contenido entre <policyEntries> por esto: -->

        <!-- Policy for restaurant topics -->
        <policyEntry topic="restaurant.>" producerFlowControl="false" memoryLimit="64mb">
          <pendingMessageLimitStrategy>
            <constantPendingMessageLimitStrategy limit="5000"/>
          </pendingMessageLimitStrategy>
        </policyEntry>

        <!-- Default policy for other topics -->
        <policyEntry topic=">" >
          <pendingMessageLimitStrategy>
            <constantPendingMessageLimitStrategy limit="1000"/>
          </pendingMessageLimitStrategy>
        </policyEntry>

      </policyEntries>
    </policyMap>
</destinationPolicy>
```

**Cambio 3: Optimizar memoria**

```xml
<!-- Buscar systemUsage (aprox. línea 75-85) -->
<systemUsage>
    <systemUsage>
        <memoryUsage>
            <memoryUsage percentOfJvmHeap="80" />
        </memoryUsage>
        <storeUsage>
            <storeUsage limit="10 gb"/>
        </storeUsage>
        <tempUsage>
            <tempUsage limit="2 gb"/>
        </tempUsage>
    </systemUsage>
</systemUsage>
```

**Cambio 4: Conectores optimizados**

```xml
<!-- Buscar transportConnectors (aprox. línea 95-105) -->
<transportConnectors>
    <transportConnector name="openwire" uri="tcp://0.0.0.0:61616?maximumConnections=500&amp;wireFormat.maxFrameSize=104857600"/>
    <transportConnector name="stomp" uri="stomp://0.0.0.0:61613?maximumConnections=100&amp;wireFormat.maxFrameSize=104857600"/>
    <transportConnector name="ws" uri="ws://0.0.0.0:61614?maximumConnections=200&amp;wireFormat.maxFrameSize=104857600"/>
</transportConnectors>
```

### Paso 5: Scripts de Administración

**Crear archivo `start-broker.bat` (Windows):**

```batch
@echo off
echo 🍕 Iniciando ActiveMQ Restaurant Broker...
cd apache-activemq-6.1.7\bin
activemq.bat start
if %errorlevel% equ 0 (
    echo ✅ ActiveMQ iniciado correctamente
    echo 📡 Broker disponible en: tcp://localhost:61616
    echo 🌐 Consola web: http://localhost:8161/admin
    echo 👤 Usuario: admin / Contraseña: admin
) else (
    echo ❌ Error al iniciar ActiveMQ
    pause
)
```

**Crear archivo `stop-broker.bat` (Windows):**

```batch
@echo off
echo 🛑 Deteniendo ActiveMQ Restaurant Broker...
cd apache-activemq-6.1.7\bin
activemq.bat stop
pause
```

**Crear archivo `start-broker.sh` (Linux/macOS):**

```bash
#!/bin/bash
echo "🍕 Iniciando ActiveMQ Restaurant Broker..."
cd "apache-activemq-6.1.7/bin"
if ./activemq start; then
    echo "✅ ActiveMQ iniciado correctamente"
    echo "📡 Broker disponible en: tcp://localhost:61616"
    echo "🌐 Consola web: http://localhost:8161/admin"
    echo "👤 Usuario: admin / Contraseña: admin"
else
    echo "❌ Error al iniciar ActiveMQ"
fi
```

**Crear archivo `stop-broker.sh` (Linux/macOS):**

```bash
#!/bin/bash
echo "🛑 Deteniendo ActiveMQ Restaurant Broker..."
cd "apache-activemq-6.1.7/bin"
./activemq stop
```

**En Linux/macOS, dar permisos:**

```bash
chmod +x *.sh
```

### Paso 6: Iniciar el Broker

**En Windows:**

```cmd
start-broker.bat
```

**En Linux/macOS:**

```bash
./start-broker.sh
```

### Paso 7: Verificar que Funciona

1. **Verificar puertos**:

```bash
# En Windows
netstat -an | findstr "61616"
netstat -an | findstr "8161"

# En Linux/macOS
netstat -an | grep 61616
netstat -an | grep 8161
```

2. **Abrir consola web**: http://localhost:8161/admin
   - Usuario: `admin`
   - Contraseña: `admin`

## 🔌 Integración con Next.js Frontend

### Instalar dependencias

```bash
npm install ws stompjs
# o
npm install sockjs-client stompjs
```

### Crear hook para mensajería

**hooks/useActiveMQ.js**:

```javascript
import { useState, useEffect, useCallback } from "react";
import { Client } from "@stomp/stompjs";

export const useActiveMQ = () => {
  const [client, setClient] = useState(null);
  const [connected, setConnected] = useState(false);

  useEffect(() => {
    const stompClient = new Client({
      brokerURL: "ws://localhost:61614/stomp",
      connectHeaders: {},
      debug: function (str) {
        console.log("STOMP: " + str);
      },
      reconnectDelay: 5000,
      heartbeatIncoming: 4000,
      heartbeatOutgoing: 4000,
    });

    stompClient.onConnect = function (frame) {
      console.log("Connected: " + frame);
      setConnected(true);
    };

    stompClient.onWebSocketError = function (error) {
      console.error("Error with websocket", error);
      setConnected(false);
    };

    stompClient.onStompError = function (frame) {
      console.error("Broker reported error: " + frame.headers["message"]);
      console.error("Additional details: " + frame.body);
      setConnected(false);
    };

    stompClient.activate();
    setClient(stompClient);

    return () => {
      stompClient.deactivate();
    };
  }, []);

  const sendOrderToRestaurant = useCallback(
    (restaurantId, orderData) => {
      if (client && connected) {
        const topicName = `restaurant.${restaurantId}.orders`;

        // Formatear el ticket para impresión
        const ticketMessage = formatTicket(orderData);

        const message = {
          restaurantId,
          message: ticketMessage,
        };

        client.publish({
          destination: `/topic/${topicName}`,
          body: JSON.stringify(message),
        });

        return true;
      }
      return false;
    },
    [client, connected]
  );

  return {
    connected,
    sendOrderToRestaurant,
  };
};

function formatTicket(orderData) {
  return `
=== PEDIDO #${orderData.id} ===
Mesa: ${orderData.tableNumber || "N/A"}
Cliente: ${orderData.customerName || "Cliente"}
Fecha: ${new Date().toLocaleString()}

${orderData.items
  .map((item) => `${item.quantity}x ${item.name}.....$${item.price.toFixed(2)}`)
  .join("\n")}
 ___________________________
TOTAL:................$${orderData.total.toFixed(2)}

¡Gracias por su compra!
Restaurante: ${orderData.restaurantName}
`;
}
```

### Componente de prueba

**components/OrderSender.jsx**:

```jsx
import { useState } from "react";
import { useActiveMQ } from "../hooks/useActiveMQ";

export default function OrderSender() {
  const { connected, sendOrderToRestaurant } = useActiveMQ();
  const [restaurantId, setRestaurantId] = useState("REST_001");
  const [orderData, setOrderData] = useState({
    id: "12345",
    tableNumber: "5",
    customerName: "Juan Pérez",
    items: [
      { name: "Pizza Margarita", quantity: 2, price: 15.5 },
      { name: "Coca Cola", quantity: 2, price: 2.5 },
    ],
    total: 36.0,
    restaurantName: "Pizza Palace Centro",
  });

  const handleSendOrder = () => {
    const success = sendOrderToRestaurant(restaurantId, orderData);
    if (success) {
      alert(`Pedido enviado a restaurante ${restaurantId}`);
    } else {
      alert("Error: No conectado al broker");
    }
  };

  return (
    <div className="p-6 max-w-md mx-auto bg-white rounded-xl shadow-lg">
      <h2 className="text-xl font-bold mb-4">🍕 Enviar Pedido</h2>

      <div className="mb-4">
        <span
          className={`inline-block px-3 py-1 rounded-full text-sm ${
            connected
              ? "bg-green-100 text-green-800"
              : "bg-red-100 text-red-800"
          }`}
        >
          {connected ? "✅ Conectado" : "❌ Desconectado"}
        </span>
      </div>

      <div className="mb-4">
        <label className="block text-sm font-medium mb-2">Restaurante:</label>
        <select
          value={restaurantId}
          onChange={(e) => setRestaurantId(e.target.value)}
          className="w-full p-2 border rounded"
        >
          <option value="REST_001">Pizza Palace Centro</option>
          <option value="REST_002">Burger King Zona Norte</option>
          <option value="REST_003">Sushi Express Mall</option>
        </select>
      </div>

      <div className="mb-4">
        <label className="block text-sm font-medium mb-2">
          Número de Mesa:
        </label>
        <input
          type="text"
          value={orderData.tableNumber}
          onChange={(e) =>
            setOrderData({ ...orderData, tableNumber: e.target.value })
          }
          className="w-full p-2 border rounded"
        />
      </div>

      <button
        onClick={handleSendOrder}
        disabled={!connected}
        className={`w-full py-2 px-4 rounded font-medium ${
          connected
            ? "bg-green-500 hover:bg-green-600 text-white"
            : "bg-gray-300 text-gray-500 cursor-not-allowed"
        }`}
      >
        Enviar Pedido
      </button>

      <div className="mt-4 text-xs text-gray-600">
        <strong>Topic:</strong> restaurant.{restaurantId}.orders
      </div>
    </div>
  );
}
```

## 🧪 Formato de Mensaje

El broker recibe este formato JSON:

```json
{
  "restaurantId": "REST_001",
  "message": "=== PEDIDO #12345 ===\nMesa: 5\nCliente: Juan Pérez\n\n2x Pizza Margarita.....$31.00\n2x Coca Cola...........$5.00\n ___________\nTOTAL:................$36.00\n\n¡Gracias por su compra!"
}
```

## 🏗️ Arquitectura del Sistema

```
[Frontend Next.js]
    ↓ WebSocket/STOMP
[ActiveMQ Broker]
    ↓ Topics: restaurant.{ID}.orders
[Sistema Local] → [Impresora]
```

## 🔄 Topics Dinámicos

- `restaurant.REST_001.orders` → Pizza Palace Centro
- `restaurant.REST_002.orders` → Burger King Zona Norte
- `restaurant.REST_003.orders` → Sushi Express Mall
- `restaurant.{CUALQUIER_ID}.orders` → Cualquier restaurante nuevo

## 🛠️ Comandos de Administración

**Windows:**

```cmd
start-broker.bat     # Iniciar
stop-broker.bat      # Detener
```

**Linux/macOS:**

```bash
./start-broker.sh    # Iniciar
./stop-broker.sh     # Detener
```

## 🌐 Monitoreo y Administración

- **Consola web**: http://localhost:8161/admin
- **Usuario**: admin
- **Contraseña**: admin

En la consola puedes:

- Ver topics activos
- Monitorear mensajes enviados
- Ver conexiones activas
- Estadísticas en tiempo real

## 🚨 Troubleshooting

### Broker no inicia

```bash
# Verificar Java
java -version

# Verificar puertos ocupados
netstat -an | grep 61616
```

### Frontend no conecta

```bash
# Verificar WebSocket
curl -i -N -H "Connection: Upgrade" -H "Upgrade: websocket" -H "Sec-WebSocket-Version: 13" -H "Sec-WebSocket-Key: test" http://localhost:61614/
```

### Ver logs del broker

```bash
# En Windows
type apache-activemq-6.1.7\data\activemq.log

# En Linux/macOS
tail -f apache-activemq-6.1.7/data/activemq.log
```

## ✅ Lista de Verificación Final

1. ✅ Java 17+ instalado
2. ✅ ActiveMQ descargado y configurado
3. ✅ Broker iniciado (puertos 61616, 61613, 61614, 8161)
4. ✅ Consola web accesible
5. ✅ Hook de React creado
6. ✅ Componente de prueba funcionando
7. ✅ Mensajes llegando a topics de restaurantes

**¡Tu frontend Next.js está listo para enviar pedidos! 🎉**

## 🎯 Siguiente Paso

Una vez que tengas esto funcionando, el backend NestJS podrá recibir las órdenes del frontend y reenviarlas a los sistemas locales de cada restaurante a través del broker ActiveMQ.
