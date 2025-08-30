#!/bin/bash

# Script para reiniciar ActiveMQ Restaurant Broker
echo "🔄 Reiniciando ActiveMQ Restaurant Broker..."

# Detener el broker
./stop-broker.sh

echo "⏳ Esperando 3 segundos..."
sleep 3

# Iniciar el broker
./start-broker.sh

echo "🎉 Reinicio completado!"
