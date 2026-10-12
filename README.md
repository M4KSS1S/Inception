*This project has been created as part of the 42 curriculum by smaksiss.*

# Description

Inception is a system-administration project focused on building a small
multi-service infrastructure with Docker and Docker Compose.

The project separates every service into its own container:

- Mariadb
- Nginx with TLS
- Wordpress with PHP-FPM

The services communicate through a Docker network, while persistent data is stored in Docker named volumes.

Secrets and passwords are handled through secret files, while other environment variables are stored in the `.env` file.

## Architecture 
```
Client / Browser
       |
       | HTTPS :443
       v
     NGINX
       |
       | FastCGI :9000
       v
WordPress / PHP-FPM
       |
       | MariaDB protocol :3306
       v
    MariaDB
```
Nginx is the only exposed service to the host machine

Wordpress and Mariadb remain inside internal Docker network and communicate using Docker services name.

Two persistent named volumes are used:

- maridb_data stores Mariadb database files.
- wordpress_data stores Wordpress website files.

## Design Choices

Only Nginx port is been exposed because it is the public entry point we have to expose other services been exposed to internal network only to reduce unnecessary attack surface.

# Technical Comparisons
## Virtual Machines vs Docker

Virtual machines run a complete guest operating system and are therefore heavier in terms of memory, storage, and startup time.

Docker containers isolate services while sharing the host kernel. This makes them lighter and easier to start, stop, rebuild, and manage independently.

## Secrets vs Environment Variables

Environment variables are useful for non-sensitive configuration such as domain names, database names, usernames, and email addresses.

Sensitive values such as database and WordPress passwords are stored using Docker secrets. The secrets are mounted into the required containers under /run/secrets/ and are read only when needed.

This reduces the risk of credentials being exposed accidentally through debugging, inspection, or logs.

## Docker Network vs Host Network

The project uses a dedicated Docker network to isolate the services from the host network.

Each container receives its own internal network identity, and Docker DNS allows services to communicate using service names, this avoids hardcoded IP addresses and maintains stronger isolation than host networking.

## Docker Volumes vs Bind Mounts

Docker named volumes provide persistent storage that is managed through Docker and mounted into specific container paths.

Bind mounts directly map host filesystem paths into containers and require the host path and its permissions to be managed manually.

This project uses named volumes as required by the subject, while configuring the local volume driver so that persistent data is stored under:

# Instructions

Before starting the project:

- Install Docker and Docker Compose.

- Add smaksiss.42.fr to /etc/hosts so it resolves to the local machine.

- Create srcs/.env with the required non-sensitive configuration values.

- Create the required password files inside the secrets/ directory.

- Make sure .env and secrets/ are not committed to Git.

Start the project from the repository root:
```bash
make
```

Useful commands:
```bash 
make        # -> build and start the infrastructure
make down   # -> stop and remove the containers
make clean  # -> stop and remove containers while keeping persistent data
make fclean # -> remove containers, volumes, and persistent project data
make re     # -> perform a full reset and rebuild
```
After startup, access:

Website:
https://smaksiss.42.fr

WordPress administration:
https://smaksiss.42.fr/wp-admin

Non-sensitive configuration is stored in:

srcs/.env

Sensitive credentials are stored locally under:

secrets/mysql_password.txt
secrets/mysql_root_password.txt
secrets/wordpress_admin_password.txt
secrets/wordpress_user_password.txt

# Resources

- Docker documentation
- Docker Compose documentation
- NGINX documentation
- MariaDB documentation
- WordPress documentation
- WP-CLI documentation
- PHP-FPM documentation
- OpenSSL documentation

# AI Usage

AI was used as a learning and review assistant during the project.

It helped with:

  - understanding Docker and Docker Compose concepts
  - reviewing shell scripts and configuration files
  - explaining errors and container logs
  - identifying misunderstandings
  - checking project requirements and architecture
  - suggesting relevant documentation and learning resources

All AI-assisted content was reviewed, tested, and understood before being integrated into the project.