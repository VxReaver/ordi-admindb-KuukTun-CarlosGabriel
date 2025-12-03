FROM mysql:8.0

# Copiar el script de entrada personalizado
COPY docker-entrypoint-wrapper.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint-wrapper.sh

# Copiar la configuración si está disponible (la compose monta ./config también)
# Nota: si prefieres no copiar, el volumen en compose ya monta el archivo de config
# COPY ../config/mycnf.cnf /etc/mysql/conf.d/

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/docker-entrypoint-wrapper.sh"]
CMD ["mysqld"]
