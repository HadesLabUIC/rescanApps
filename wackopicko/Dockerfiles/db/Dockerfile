FROM mysql/mysql-server:5.7
ADD ./mysqld.cnf /etc/my.cnf
ADD ./entrypoint/* /docker-entrypoint-initdb.d/

#ADD create_mysql_admin_user.sh /create_mysql_admin_user.sh
#RUN chmod 755 /create_mysql_admin_user.sh
#RUN /create_mysql_admin_user.sh
