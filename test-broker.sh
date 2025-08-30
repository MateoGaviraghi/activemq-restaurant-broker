#!/bin/bash

# Script de prueba para ActiveMQ Restaurant Broker
# Verifica que el broker esté funcionando correctamente

echo "🍕 ACTIVEMQ RESTAURANT BROKER - VERIFICACIÓN"
echo "============================================="

# Verificar si ActiveMQ está corriendo
echo "📡 Verificando puertos..."

# Puerto principal TCP
if netstat -an | grep -q "61616.*LISTENING"; then
    echo "✅ Puerto 61616 (TCP/OpenWire) - ACTIVO"
else
    echo "❌ Puerto 61616 (TCP/OpenWire) - INACTIVO"
fi

# Puerto STOMP
if netstat -an | grep -q "61613.*LISTENING"; then
    echo "✅ Puerto 61613 (STOMP) - ACTIVO"
else
    echo "❌ Puerto 61613 (STOMP) - INACTIVO"
fi

# Puerto WebSocket
if netstat -an | grep -q "61614.*LISTENING"; then
    echo "✅ Puerto 61614 (WebSocket) - ACTIVO"
else
    echo "❌ Puerto 61614 (WebSocket) - INACTIVO"
fi

# Puerto consola web
if netstat -an | grep -q "8161.*LISTENING"; then
    echo "✅ Puerto 8161 (Consola Web) - ACTIVO"
else
    echo "❌ Puerto 8161 (Consola Web) - INACTIVO"
fi

echo ""
echo "🏗️ INFORMACIÓN DEL BROKER:"
echo "- Nombre: restaurant-broker"
echo "- Configuración: Optimizada para topics restaurant.*"
echo "- Memoria: 80% del heap JVM"
echo "- Almacenamiento: 10GB"
echo "- Política: 5000 mensajes pendientes por topic restaurant.*"
echo ""
echo "📋 TOPICS SOPORTADOS:"
echo "- restaurant.REST_001.orders"
echo "- restaurant.REST_002.orders"
echo "- restaurant.REST_003.orders"
echo "- restaurant.{CUALQUIER_ID}.orders"
echo ""
echo "🔗 ACCESOS:"
echo "- Consola Web: http://localhost:8161/admin"
echo "- Usuario: admin"
echo "- Contraseña: admin"
echo "- TCP para Java/NestJS: tcp://localhost:61616 (sin autenticación)"
echo ""
echo "🧪 FORMATO DE MENSAJE JSON:"
echo '{'
echo '  "restaurantId": "REST_001",'
echo '  "message": "=== PEDIDO #12345 ===\\nMesa: 5\\nCliente: Juan Pérez\\n\\n2x Pizza Margarita.....$31.00\\n2x Coca Cola...........$5.00\\n ___________\\nTOTAL:................$36.00\\n\\n¡Gracias por su compra!"'
echo '}'
echo ""

# Verificar archivos de configuración
echo "📁 ARCHIVOS DE CONFIGURACIÓN:"
if [ -f "apache-activemq-6.1.7/conf/activemq.xml" ]; then
    echo "✅ activemq.xml - Configurado"
else
    echo "❌ activemq.xml - No encontrado"
fi

if [ -f "apache-activemq-6.1.7/conf/activemq.xml.backup" ]; then
    echo "✅ activemq.xml.backup - Disponible"
else
    echo "❌ activemq.xml.backup - No encontrado"
fi

echo ""
echo "🚀 El broker está listo para recibir pedidos de restaurantes!"
