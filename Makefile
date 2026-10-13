COMPOSE = docker compose -f srcs/docker-compose.yml

DATA_DIR = /home/smaksiss/data
MARIADB_DIR = $(DATA_DIR)/mariadb
WORDPRESS_DIR = $(DATA_DIR)/wordpress

all:
	mkdir -p $(MARIADB_DIR)
	mkdir -p $(WORDPRESS_DIR)
	$(COMPOSE) up -d --build --pull never

down:
	$(COMPOSE) down

clean:
	$(COMPOSE) down

fclean:
	$(COMPOSE) down -v
	-docker run --rm -v $(DATA_DIR):/data debian:bookworm /bin/rm -rf /data/mariadb /data/wordpress
	rm -rf $(MARIADB_DIR)
	rm -rf $(WORDPRESS_DIR)

re: fclean all

.PHONY: all down clean fclean re
