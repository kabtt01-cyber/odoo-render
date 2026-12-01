FROM odoo:17
ENTRYPOINT ["/bin/sh","-c","exec odoo --http-port=${PORT:-10000} --db_host=${DBHOST} --db_port=5432 --db_user=${DBUSER} --db_password=${DBPASS} --db_sslmode=require --db-filter=^odoo$ --no-database-list --without-demo=all --workers=0 --max-cron-threads=0 --proxy-mode"]
CMD []
