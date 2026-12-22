##################################################################################
# MIT License                                                                    #
#                                                                                #
# Copyright (c) 2026-present Bruno C. S. Silva <duckafire@hasf.io>               #
#                                                                                #
# Permission is hereby granted, free of charge, to any person obtaining a copy   #
# of this software and associated documentation files (the "Software"), to deal  #
# in the Software without restriction, including without limitation the rights   #
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell      #
# copies of the Software, and to permit persons to whom the Software is          #
# furnished to do so, subject to the following conditions:                       #
#                                                                                #
# The above copyright notice and this permission notice shall be included in all #
# copies or substantial portions of the Software.                                #
#                                                                                #
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR     #
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,       #
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE    #
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER         #
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,  #
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE  #
# SOFTWARE.                                                                      #
##################################################################################

# GLOBAL #

FROM alpine:3

WORKDIR /var/www/localhost/htdocs/server

RUN apk update --quiet

# INSTALL PHP DEPENDENCIES #

RUN apk add --quiet \
	composer \
	php85-intl php85-ctype php85-tokenizer \
	php85-xml php85-xmlwriter php85-dom

COPY --chmod=444 \
	./config/composer.json \
	./config/composer.lock \
	.

# 644: - rw- r-- r--
# 755: d rwx r-x r-x
RUN umask 0022 \
 && composer update --quiet

# INSTALL SERVER DEPENDENDIES #

RUN apk add --quiet apache2 php85-apache2

COPY --chmod=444 ./config/httpd.conf    /etc/apache2/
COPY --chmod=644 ./config/.env          .
COPY --chmod=444 ./src/htdocs/.htaccess ..
COPY --chmod=444 ./src/htdocs/server/   .

# IsDirectory(f) ? (IsInWritable(f) ? rwx : r-x) : continue;
RUN find . -type d \( -path './*/writable/*' -exec chmod 777 \{\} \; -o -exec chmod 555 \{\} \; \)

# CONFIGURE DOCKER IMAGE #

CMD [ "httpd", "-D", "FOREGROUND", "-E", "/dev/stderr" ]

EXPOSE 8080

