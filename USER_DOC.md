# User Documentation

## Overview

This project provides a small web infrastructure composed of three main services:

- **NGINX** is the public entry point and serves the website over HTTPS.
- **WordPress with PHP-FPM** runs the website application.
- **MariaDB** stores the WordPress database and other persistent data.

The services run in separate Docker containers and communicate through an internal Docker network.

## Starting and Stopping the Project

From the project root, start the infrastructure with:

```bash
make
```

To stop and remove the containers while keeping persistent data:

```bash
make clean
```

To fully remove containers, volumes, and persistent project data:

```bash
make fclean
```

To rebuild the project from a clean state:

```bash
make re
```

## Accessing the website

- The wordpress website is available at:
https://smaksiss.42.fr

- The wordpress administration panel is available at:
https://smaksiss.42.fr/wp-admin

## Credentials and Configuration

Non-sensitive configuration is stored in:
```
srcs/.env
```

Sensitive passwords and credentials are stored locally inside:
```
secrets/
```

The secret files are mounted into the containers using Docker secrets.

Actual password values should not be commited to the Git repository.

## Checking the Services

To check whether all containers are running:
```
docker compose -f srcs/docker-compose.yml ps
```
The nginx, wordpress and mariadb services should all have an Up status

To inspect service logs:
```
docker compose -f srcs/docker-compose.yml logs
```

To verify that the website responds over HTTPS:
```
curl -k https://smaksiss.42.fr
```