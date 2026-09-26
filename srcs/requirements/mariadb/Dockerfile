FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*

    
COPY ./conf/server.conf /etc/mysql/mariadb.conf.d/server.conf
    
COPY ./tools/script.sh /tools/script.sh
    
RUN chmod +x /tools/script.sh

CMD [ "/tools/script.sh" ]