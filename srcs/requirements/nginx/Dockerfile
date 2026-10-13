FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y nginx openssl && \
    rm -rf /var/lib/apt/lists/*

COPY conf/nginx.conf /etc/nginx/nginx.conf.template
COPY tools/script.sh /tools/script.sh

RUN chmod +x /tools/script.sh

EXPOSE 443

ENTRYPOINT ["/tools/script.sh"]