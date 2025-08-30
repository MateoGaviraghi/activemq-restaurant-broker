# 🍕 ActiveMQ Restaurant Broker

Un broker de mensajería Apache ActiveMQ configurado específicamente para sistemas de restaurantes, permitiendo el envío de pedidos en tiempo real desde aplicaciones web/móviles hacia impresoras de tickets en restaurantes.

## 🎯 Características

- **Broker ActiveMQ 6.1.7** optimizado para restaurantes
- **Topics dinámicos** por restaurante: `restaurant.{RESTAURANT_ID}.orders`
- **Múltiples protocolos**: TCP (61616), STOMP (61613), WebSocket (61614)
- **Consola web de administración** en puerto 8161
- **Scripts de gestión** automatizados
- **Guías de integración** para NestJS y Next.js

## 🚀 Instalación Rápida

### Requisitos

- **Java 17+** (OpenJDK recomendado)
- **2GB RAM** disponibles
- **Puertos libres**: 61616, 61613, 61614, 8161

### Instalación

```bash
# Clonar repositorio
git clone https://github.com/MateoGaviraghi/activemq-restaurant-broker.git
cd activemq-restaurant-broker

# Descargar y configurar ActiveMQ
curl -L -o apache-activemq-6.1.7-bin.tar.gz "https://archive.apache.org/dist/activemq/6.1.7/apache-activemq-6.1.7-bin.tar.gz"
tar -xzf apache-activemq-6.1.7-bin.tar.gz
rm apache-activemq-6.1.7-bin.tar.gz

# Aplicar configuración optimizada
cp activemq.xml apache-activemq-6.1.7/conf/

# Iniciar broker
./start-broker.sh
```

## 🔧 Comandos de Administración

```bash
# Iniciar broker
./start-broker.sh

# Detener broker
./stop-broker.sh

# Reiniciar broker
./restart-broker.sh

# Verificar estado
./test-broker.sh
```

## 🌐 Accesos

- **Consola Web**: http://localhost:8161/admin
- **Credenciales**: admin/admin
- **TCP Broker**: tcp://localhost:61616
- **STOMP**: tcp://localhost:61613
- **WebSocket**: ws://localhost:61614

## 📡 Topics de Restaurantes

El broker maneja topics dinámicos por restaurante:

```
restaurant.REST_001.orders  → Pizza Palace Centro
restaurant.REST_002.orders  → Burger King Norte  
restaurant.REST_003.orders  → Sushi Express Mall
restaurant.{ID}.orders      → Cualquier restaurante
```

## 💻 Integración con Backend

### NestJS

Ver guía completa: [GUIA-BACKEND-NESTJS.md](./GUIA-BACKEND-NESTJS.md)

```typescript
// Enviar pedido a restaurante
await messagingService.sendOrderToRestaurant('REST_001', {
  id: 'ORDER_123',
  tableNumber: 5,
  customerName: 'Juan Pérez',
  items: [
    { name: 'Pizza Margherita', quantity: 1, price: 12.99 }
  ],
  total: 12.99,
  restaurantName: 'Pizza Palace Centro'
});
```

### Variables de Entorno

Ver configuración: [VARIABLES-ENV-BACKEND.md](./VARIABLES-ENV-BACKEND.md)

```env
ACTIVEMQ_HOST=localhost
ACTIVEMQ_STOMP_HOST=localhost
ACTIVEMQ_STOMP_PORT=61613
RESTAURANT_TOPIC_PREFIX=restaurant
RESTAURANT_TOPIC_SUFFIX=orders
```

## 🖥️ Integración con Frontend

### Next.js / React

Ver guía completa: [GUIA-FRONTEND-NEXTJS.md](./GUIA-FRONTEND-NEXTJS.md)

```tsx
// Hook para conectar con ActiveMQ
const { sendOrder, isConnected } = useActiveMQ('ws://localhost:61614');

// Enviar pedido
await sendOrder('REST_001', orderData);
```

## 📋 Estructura del Proyecto

```
activemq-restaurant-broker/
├── apache-activemq-6.1.7/          # Instalación de ActiveMQ
├── activemq.xml                     # Configuración optimizada
├── start-broker.sh                  # Script de inicio
├── stop-broker.sh                   # Script de parada
├── restart-broker.sh                # Script de reinicio
├── test-broker.sh                   # Script de verificación
├── GUIA-BACKEND-NESTJS.md          # Guía para backend
├── GUIA-FRONTEND-NEXTJS.md         # Guía para frontend
├── VARIABLES-ENV-BACKEND.md        # Configuración ENV
├── FAQ-VARIABLES-ENV.md            # Preguntas frecuentes
└── README.md                        # Este archivo
```

## 🛠️ Troubleshooting

### Broker no inicia

```bash
# Verificar Java
java -version

# Verificar puertos
netstat -an | grep 61616
./test-broker.sh

# Ver logs
tail -f apache-activemq-6.1.7/data/activemq.log
```

### Error de conexión

```bash
# Verificar firewall
telnet localhost 61616

# Reiniciar broker
./restart-broker.sh
```

## 📚 Documentación Adicional

- [**Guía Backend NestJS**](./GUIA-BACKEND-NESTJS.md) - Implementación completa para backend
- [**Guía Frontend Next.js**](./GUIA-FRONTEND-NEXTJS.md) - Integración para aplicaciones web
- [**Variables de Entorno**](./VARIABLES-ENV-BACKEND.md) - Configuración detallada
- [**FAQ Variables ENV**](./FAQ-VARIABLES-ENV.md) - Preguntas frecuentes
- [**Información del Broker**](./SOLICITUD-INFO-BROKER.md) - Detalles técnicos

## 🤝 Contribuir

1. Fork el proyecto
2. Crea una rama: `git checkout -b feature/nueva-funcionalidad`
3. Commit tus cambios: `git commit -m 'Agrega nueva funcionalidad'`
4. Push a la rama: `git push origin feature/nueva-funcionalidad`
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia Apache 2.0 - ver [LICENSE](LICENSE) para detalles.

## 👨‍💻 Autor

**Mateo Gaviraghi**
- GitHub: [@MateoGaviraghi](https://github.com/MateoGaviraghi)

## 🆘 Soporte

Si tienes problemas o preguntas:

1. Revisa la [documentación](./FAQ-VARIABLES-ENV.md)
2. Ejecuta `./test-broker.sh` para diagnóstico
3. Abre un [issue](https://github.com/MateoGaviraghi/activemq-restaurant-broker/issues)

---

⭐ Si este proyecto te ayuda, ¡dale una estrella en GitHub!
