FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*

    
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
    
COPY ./tools/script.sh /tools/script.sh
    
RUN chmod +x /tools/script.sh

EXPOSE 3306

ENTRYPOINT [ "/tools/script.sh" ]