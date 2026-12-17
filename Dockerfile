FROM alpine:3

RUN apk update --quiet \
 && apk add --quiet apache2 php85-apache2

COPY --chmod=644 ./config/httpd.conf ./etc/apache2/
COPY --chmod=644 ./src/htdocs/.htaccess /var/www/localhost/htdocs/
COPY --chmod=644 ./src/htdocs/server/ /var/www/localhost/htdocs/server/

WORKDIR /var/www/localhost/htdocs

# HTTPD requires of execution permission to
# use project's directories; and CI4 requires
# writing permission to write temporary files.
RUN for dir in $(find . \( -path './*/writable/*' -prune \) -o \( -type d -print \)); do \
		chmod 755 "$dir"; \
	done \
 && for dir in $(find . -path './*/writable/*' -type d); do \
		chmod 777 "$dir"; \
	done

RUN apk add --quiet composer php85-intl php85-dom php85-ctype \
                    php85-xml php85-xmlwriter php85-tokenizer

WORKDIR /var/www/localhost/htdocs/server

COPY --chmod=644 \
	./config/.env \
	./config/composer.json \
	./config/composer.lock \
	.

# Files       - rw- r-- r--
# Directories d rwx r-x r-x
RUN umask 0022 \
 && composer update --quiet

RUN rm ../index.html

ENTRYPOINT [ "httpd", "-D", "FOREGROUND", "-E", "/dev/stderr" ]

