FROM mysql/mysql-server:5.7
ADD ./mysqld.cnf /etc/my.cnf
ADD ./entrypoint/* /docker-entrypoint-initdb.d/
