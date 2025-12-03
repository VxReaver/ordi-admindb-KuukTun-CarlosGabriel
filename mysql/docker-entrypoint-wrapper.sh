#!/bin/bash
set -e

# Si existen secrets montados, exportarlos como variables de entorno para el entrypoint original
# NOTA: No exportamos MYSQL_ROOT_PASSWORD si ya existe MYSQL_ROOT_PASSWORD_FILE
# para evitar conflicto con la imagen oficial

if [ -f /run/secrets/mysql_app_password ]; then
  export MYSQL_PASSWORD=$(cat /run/secrets/mysql_app_password)
fi
if [ -f /run/secrets/mysql_app_user ]; then
  export MYSQL_USER=$(cat /run/secrets/mysql_app_user)
fi
if [ -f /run/secrets/mysql_database ]; then
  export MYSQL_DATABASE=$(cat /run/secrets/mysql_database)
fi

# Asegurar permisos del directorio de datos
mkdir -p /var/lib/mysql
chown -R mysql:mysql /var/lib/mysql || true

# Llamar al entrypoint original de la imagen oficial
exec /entrypoint.sh "$@"
