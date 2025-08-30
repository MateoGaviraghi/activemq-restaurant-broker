#!/bin/bash

# Script para detener ActiveMQ Restaurant Broker
echo "🛑 Deteniendo ActiveMQ Restaurant Broker..."

cd "apache-activemq-6.1.7/bin"

if ./activemq stop; then
    echo "✅ ActiveMQ detenido correctamente"
else
    echo "⚠️ Intentando detener forzadamente..."
    # Encontrar y matar el proceso por puerto
    PID=$(netstat -ano | grep :61616 | awk '{print $5}' | head -1)
    if [ ! -z "$PID" ]; then
        taskkill //PID $PID //F
        echo "✅ Proceso detenido forzadamente"
    else
        echo "ℹ️ No se encontró proceso activo"
    fi
fi
