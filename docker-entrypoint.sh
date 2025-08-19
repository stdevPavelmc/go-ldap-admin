#!/bin/bash
set -e

# Generate config.yml from environment variables
cat > /app/config.yml << EOF
# Configuration generated from environment variables
system:
  mode: ${SYSTEM_MODE:-debug}
  url-path-prefix: ${SYSTEM_URL_PATH_PREFIX:-api}
  port: ${SYSTEM_PORT:-8888}
  init-data: ${SYSTEM_INIT_DATA:-true}

logs:
  level: -1
  path: data/logs
  max-size: 50
  max-backups: 100
  max-age: 30
  compress: false

database:
  driver: ${DATABASE_DRIVER:-sqlite3}
  source: ${DATABASE_SOURCE:-data/go-ldap-admin.db}

mysql:
  username: ${MYSQL_USERNAME:-root}
  password: ${MYSQL_PASSWORD:-123456}
  database: ${MYSQL_DATABASE:-go_ldap_admin}
  host: ${MYSQL_HOST:-mysql}
  port: ${MYSQL_PORT:-3306}
  query: parseTime=True&loc=Local&timeout=10000ms
  log-mode: true
  table-prefix: tb
  charset: utf8mb4
  collation: utf8mb4_general_ci

jwt:
  realm: test jwt
  key: secret key
  timeout: 12000
  max-refresh: 12000

rate-limit:
  fill-interval: 50
  capacity: 200

email:
  port: '${EMAIL_PORT:-465}'
  user: '${EMAIL_USER:-user@example.com}'
  from: '${EMAIL_FROM:-Go LDAP Admin}'
  host: '${EMAIL_HOST:-smtp.example.com}'
  pass: '${EMAIL_PASS:-password}'

ldap:
  url: ${LDAP_URL:-ldap://openldap:389}
  max-conn: ${LDAP_MAX_CONN:-10}
  base-dn: "${LDAP_BASE_DN:-dc=example,dc=org}"
  admin-dn: "${LDAP_ADMIN_DN:-cn=admin,dc=example,dc=org}"
  admin-pass: "${LDAP_ADMIN_PASS:-admin}"
  user-dn: "${LDAP_USER_DN:-ou=people,dc=example,dc=org}"
  user-init-password: "${LDAP_USER_INIT_PASSWORD:-123456}"
  group-name-modify: false
  user-name-modify: false
  user-password-encryption-type: "ssha"
  default-email-suffix: "${LDAP_DEFAULT_EMAIL_SUFFIX:-example.org}"

dingtalk:
  flag: "dingtalk"
  app-key: "xxxxxxxxxxxxxxx"
  app-secret: "xxxxxxxxxxxxxxxxxxxxxxxxxxxx"
  agent-id: "12121212"
  enable-sync: false
  dept-sync-time: "0 30 2 * * *"
  user-sync-time: "0 30 3 * * *"
  is-update-syncd: false
  user-leave-range: 0

wecom:
  flag: "wecom"
  corp-id: "xxxx"
  agent-id: 1000003
  corp-secret: "xxxxx"
  enable-sync: false
  dept-sync-time: "0 30 2 * * *"
  user-sync-time: "0 30 3 * * *"
  is-update-syncd: false

feishu:
  flag: "feishu"
  app-id: "xxxxxxx"
  app-secret: "xxxxxxxxxxx"
  enable-sync: false
  dept-sync-time: "0 20 0 * * *"
  user-sync-time: "0 40 0 * * *"
  is-update-syncd: false
EOF

# Wait for dependencies if WAIT_HOSTS is set
if [ -n "$WAIT_HOSTS" ]; then
  /app/wait
fi

# Execute the main application
exec /app/go-ldap-admin

