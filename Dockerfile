# Usa la imagen oficial más reciente de nn como base
FROM n8nio/n8n:lastest

# Cambia temporalmente al usuario root para ejecutar comandos con permisos elevados
USER root

# Crea el direcotrio /data (SI NO EXISTE) y asigna la pripiedad al usuario 'node'
# Esto asegura que n8n tengta acceso de escritrua a este directio 
RUN mkdir - p /data && chown -R node:node /data

# Vuelve al susuario 'node', recomendado para ejecutar la aplicacion de forma segura
USER node

# Declara /data como un volumen persistente
# Esto permite conservar la información de n8n (flujos, credenciales, etc) fuera del contenedor
VOLUME /data

# Expone el puerto 8080, que es donde n8n se ejecutara por defecto
EXPOSE 8080
