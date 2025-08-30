#!/bin/bash

# Script para iniciar ActiveMQ Restaurant Broker
echo "🍕 Iniciando ActiveMQ Restaurant Broker..."

cd "apache-activemq-6.1.7/bin"

if ./activemq start; then
    echo "✅ ActiveMQ iniciado correctamente"
    echo "📡 Broker disponible en: tcp://localhost:61616"
    echo "🌐 Consola web: http://localhost:8161"
    echo "👤 Usuario: admin / Contraseña: admin"
else
    echo "❌ Error al iniciar ActiveMQ"
    exit 1
fi
