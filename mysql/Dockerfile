ARG version
FROM mysql:${version:-oraclelinux9}
RUN ["mysqld","-g","daemonoff;"]
CMD mysql_secure_installation --set-root-pass ExpenseApp@1