FROM alpine:3

RUN    apk update --quiet \
	&& apk add --quiet apache2 php83-apache2

COPY --chmod=644 ./src/ /var/www/localhost/htdocs/

ENTRYPOINT [ "httpd", "-D", "FOREGROUND" ]

