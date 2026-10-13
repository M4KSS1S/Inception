# Developer Documentation

## Setup

Requirements:

- Docker
- Docker Compose
- Make

Create:

```text
srcs/.env
secrets/
```

Add the project domain to `/etc/hosts`:

```text
127.0.0.1 smaksiss.42.fr
```

The secret files are:

```text
secrets/mysql_password.txt
secrets/mysql_root_password.txt
secrets/wordpress_admin_password.txt
secrets/wordpress_user_password.txt
```

## Build and Run

From the project root:

```bash
make
```

Useful commands:

```bash
make down
make clean
make fclean
make re
```

The stack is managed through:

```text
srcs/docker-compose.yml
```

## Container Management

Check services:

```bash
docker compose -f srcs/docker-compose.yml ps
```

View logs:

```bash
docker compose -f srcs/docker-compose.yml logs
```

Enter a container:

```bash
docker compose -f srcs/docker-compose.yml exec <service> sh
```

## Persistent Data

The project uses two named volumes:

```text
mariadb_data
wordpress_data
```

Their host data is stored in:

```text
/home/smaksiss/data/mariadb
/home/smaksiss/data/wordpress
```

MariaDB mounts its volume at:

```text
/var/lib/mysql
```

WordPress and NGINX share:

```text
/var/www/html/wordpress
```

The data survives container removal and recreation. `make fclean` removes the project volumes and persistent data.
