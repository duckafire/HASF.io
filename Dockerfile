FROM alpine:3

RUN apk update --quiet \
 && apk add --quiet apache2 php83-apache2

COPY --chmod=644 ./config/httpd.conf ./etc/apache2/
COPY --chmod=644 ./src/htdocs/.htaccess /var/www/localhost/htdocs/
COPY --chmod=644 ./src/htdocs/server/ /var/www/localhost/htdocs/server/

ENTRYPOINT [ "httpd", "-D", "FOREGROUND", "-E", "/dev/stderr" ]

