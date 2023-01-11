FROM ubuntu:16.04

RUN apt-get update
RUN apt-get install -y software-properties-common wget
RUN LC_ALL=C.UTF-8 add-apt-repository -y ppa:ondrej/php
RUN apt-get update -y

RUN export DEBIAN_FRONTEND=noninteractive

RUN apt-get install -y tzdata
RUN ln -fs /usr/share/zoneinfo/America/New_York /etc/localtime
RUN dpkg-reconfigure --frontend noninteractive tzdata
RUN apt-get update
RUN apt-get install -y apache2 curl php7.0 php7.0-dev php7.0-mysql php7.0-xml php7.0-soap php7.0-curl php7.0-gd php7.0-intl php7.0-imagick php7.0-imap php7.0-mcrypt php7.0-memcache  php7.0-pspell php7.0-recode php7.0-sqlite3 php7.0-tidy php7.0-xmlrpc php7.0-xsl php7.0-mbstring php7.0-gettext php7.0-xml php7.0-zip xvfb openjdk-9-jre-headless unzip
#RUN apt-get install -y mysql-client mysql-server

ADD ./apache2.conf /etc/apache2/apache2.conf
ADD ./php.ini /etc/php/7/apache2/php.ini

#RUN wget http://pear.php.net/go-pear.phar
RUN wget https://github.com/pear/pearweb_phars/raw/master/go-pear.phar
RUN php7.0 go-pear.phar
RUN sed -i "$ s|\-n||g" /usr/bin/pecl
RUN sed -i "s/\/usr\/bin\/php/\/usr\/bin\/php7.0/g" /usr/bin/pecl
RUN pecl -d php_suffix=7.0 install xdebug-2.5.5

# Install phpmetrics
RUN curl -L https://github.com/phpmetrics/PhpMetrics/releases/download/v2.3.2/phpmetrics.phar -o phpmetrics.phar
RUN chmod +x phpmetrics.phar && mv phpmetrics.phar /usr/local/bin/phpmetrics
RUN chown -R www-data:www-data /var/www/html/*
RUN ls -l /var/www/html/

# Reconfigure xdebug for php7.0
ADD ./php.ini /etc/php/7.0/apache2/php.ini
RUN wget -c http://xdebug.org/files/xdebug-2.8.1.tgz
RUN tar -xvzf xdebug-2.8.1.tgz
WORKDIR xdebug-2.8.1
RUN phpize
RUN ./configure
RUN make
RUN cp modules/xdebug.so /usr/lib/php/20151012

ENTRYPOINT a2enmod rewrite && service apache2 restart && for file in /var/www/html/hotcrp-2.102/coverages/*.json; do rm -r "$file"; done; bash
