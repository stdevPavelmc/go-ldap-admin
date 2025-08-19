# Docker Deployment Guide for go-ldap-admin

This guide provides instructions for deploying go-ldap-admin using Docker and Docker Compose.

## Prerequisites

- Docker (version 20.10.0 or higher)
- Docker Compose (version 2.0.0 or higher)
- Git

## Quick Start

1. Clone the repository:
   ```bash
   git clone https://github.com/stdevPavelmc/go-ldap-admin.git
   cd go-ldap-admin
   ```

2. Create a `.env` file from the example:
   ```bash
   cp .env.example .env
   ```

3. Edit the `.env` file to customize your configuration:
   ```bash
   nano .env
   ```

4. Start the services:
   ```bash
   docker-compose up -d
   ```

5. Access the application at http://localhost:8888 (or the port you configured)

## Configuration Options

The application can be configured using environment variables in the `.env` file. Here are the key configuration options:

### System Configuration
- `SYSTEM_MODE`: Application mode (debug, release, test)
- `SYSTEM_PORT`: Port on which the application listens
- `SYSTEM_INIT_DATA`: Whether to initialize data on first run

### Database Configuration
- `DATABASE_DRIVER`: Database type (sqlite3 or mysql)
- `DATABASE_SOURCE`: Path to SQLite database file (if using SQLite)

### MySQL Configuration (if using MySQL)
- `MYSQL_USERNAME`: MySQL username
- `MYSQL_PASSWORD`: MySQL password
- `MYSQL_DATABASE`: MySQL database name
- `MYSQL_HOST`: MySQL host
- `MYSQL_PORT`: MySQL port

### LDAP Configuration
- `LDAP_URL`: LDAP server URL
- `LDAP_BASE_DN`: Base DN for LDAP operations
- `LDAP_ADMIN_DN`: Admin DN for LDAP operations
- `LDAP_ADMIN_PASS`: Admin password for LDAP operations
- `LDAP_USER_DN`: User DN for LDAP operations
- `LDAP_USER_INIT_PASSWORD`: Initial password for new LDAP users

### Email Configuration
- `EMAIL_HOST`: SMTP server host
- `EMAIL_PORT`: SMTP server port
- `EMAIL_USER`: SMTP username
- `EMAIL_PASS`: SMTP password
- `EMAIL_FROM`: From name for emails

### Docker Configuration
- `HOST_PORT`: Host port to map to the container's port
- `LDAP_HOST_PORT`: Host port to map to the LDAP container's port
- `TZ`: Timezone for the containers
- `LDAP_ORGANISATION`: Organization name for LDAP
- `LDAP_DOMAIN`: Domain for LDAP
- `LDAP_ADMIN_PASSWORD`: Admin password for LDAP

## Building the Docker Image

If you want to build the Docker image manually:

```bash
docker build -t go-ldap-admin .
```

## Running Without Docker Compose

If you prefer to run the containers without Docker Compose:

1. Create a network:
   ```bash
   docker network create go-ldap-admin
   ```

2. Run the OpenLDAP container:
   ```bash
   docker run -d --name go-ldap-admin-openldap \
     --network go-ldap-admin \
     -p 389:389 \
     -e LDAP_ORGANISATION="Example Inc" \
     -e LDAP_DOMAIN="example.org" \
     -e LDAP_ADMIN_PASSWORD="admin" \
     -v $(pwd)/data/openldap/database:/var/lib/ldap \
     -v $(pwd)/data/openldap/config:/etc/ldap/slapd.d \
     osixia/openldap:1.5.0 --copy-service
   ```

3. Run the go-ldap-admin container:
   ```bash
   docker run -d --name go-ldap-admin \
     --network go-ldap-admin \
     -p 8888:8888 \
     -e LDAP_URL=ldap://go-ldap-admin-openldap:389 \
     -e LDAP_BASE_DN="dc=example,dc=org" \
     -e LDAP_ADMIN_DN="cn=admin,dc=example,dc=org" \
     -e LDAP_ADMIN_PASS="admin" \
     -e LDAP_USER_DN="ou=people,dc=example,dc=org" \
     -e SYSTEM_MODE=release \
     -v $(pwd)/data:/app/data \
     go-ldap-admin
   ```

## Troubleshooting

### LDAP Connection Issues
If the application cannot connect to the LDAP server, check:
- The LDAP container is running: `docker ps | grep openldap`
- The LDAP URL is correct in the `.env` file
- The network connectivity between containers: `docker network inspect go-ldap-admin`

### Database Issues
If using MySQL and experiencing connection issues:
- Ensure the MySQL container is running
- Check the MySQL credentials in the `.env` file
- Verify the database exists: `docker exec -it mysql mysql -u root -p -e "SHOW DATABASES;"`

### Logs
To view logs:
```bash
# For go-ldap-admin
docker logs go-ldap-admin

# For OpenLDAP
docker logs go-ldap-admin-openldap
```

## Data Persistence

Data is persisted in the following locations:
- SQLite database (if used): `./data/go-ldap-admin.db`
- LDAP data: `./data/openldap/database`
- LDAP configuration: `./data/openldap/config`
- Application logs: `./data/logs`

## Backup and Restore

### Backup
```bash
# Stop the containers
docker-compose down

# Backup the data directory
tar -czvf go-ldap-admin-backup-$(date +%Y%m%d).tar.gz data/

# Restart the containers
docker-compose up -d
```

### Restore
```bash
# Stop the containers
docker-compose down

# Extract the backup
tar -xzvf go-ldap-admin-backup-YYYYMMDD.tar.gz

# Restart the containers
docker-compose up -d
```

## Upgrading

To upgrade to a newer version:

```bash
# Pull the latest code
git pull

# Rebuild the containers
docker-compose down
docker-compose build
docker-compose up -d
```

