FROM odoo:17
ENTRYPOINT ["/bin/sh","-c","printf '[options]\\nadmin_passwd=%s\\n' $(head -c 24 /dev/urandom | od -An -tx1 | tr -d ' \\n') > /tmp/odoo.conf; exec odoo -c /tmp/odoo.conf --http-port=${PORT:-10000} --db_host=${DBHOST} --db_port=5432 --db_user=${DBUSER} --db_password=${DBPASS} --db_sslmode=require --db-filter=^odoo$ --no-database-list --without-demo=all --workers=0 --max-cron-threads=0 --proxy-mode"]
CMD []
