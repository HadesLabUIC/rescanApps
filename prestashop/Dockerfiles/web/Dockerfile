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
RUN apt-get install -y apache2 curl php7.1 php7.1-dev php7.1-mysql php7.1-xml php7.1-soap php7.1-curl php7.1-gd php7.1-intl php7.1-imagick php7.1-imap php7.1-mcrypt php7.1-memcache  php7.1-pspell php7.1-recode php7.1-sqlite3 php7.1-tidy php7.1-xmlrpc php7.1-xsl php7.1-mbstring php7.1-gettext php7.1-xml php7.1-zip xvfb openjdk-9-jre-headless unzip

ADD ./apache2.conf /etc/apache2/apache2.conf
ADD ./php.ini /etc/php/7.1/apache2/php.ini

#RUN wget http://pear.php.net/go-pear.phar
RUN wget https://github.com/pear/pearweb_phars/raw/master/go-pear.phar
RUN php7.1 go-pear.phar
RUN sed -i "$ s|\-n||g" /usr/bin/pecl
RUN sed -i "s/\/usr\/bin\/php/\/usr\/bin\/php7.1/g" /usr/bin/pecl
RUN pecl -d php_suffix=7.1 install xdebug-2.5.5

# Install phpmetrics
RUN curl -L https://github.com/phpmetrics/PhpMetrics/releases/download/v2.3.2/phpmetrics.phar -o phpmetrics.phar
RUN chmod +x phpmetrics.phar && mv phpmetrics.phar /usr/local/bin/phpmetrics
RUN chown -R www-data:www-data /var/www/html/*
RUN ls -l /var/www/html/

# Reconfigure xdebug for php7.1
ADD ./php.ini /etc/php/7.1/apache2/php.ini
RUN wget -c http://xdebug.org/files/xdebug-2.9.8.tgz
RUN tar -xvzf xdebug-2.9.8.tgz
WORKDIR xdebug-2.9.8
RUN phpize
RUN ./configure
RUN make
RUN cp modules/xdebug.so /usr/lib/php/20160303

ENTRYPOINT a2enmod rewrite && service apache2 restart && for file in  /var/www/html/prestashop_1.7.5.1/coverages/*.json; do rm -r "$file"; done; bash
