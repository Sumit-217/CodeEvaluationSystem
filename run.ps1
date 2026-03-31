$cp = ".;target\classes;C:\Users\SUMIT\.m2\repository\com\mysql\mysql-connector-j\8.0.33\mysql-connector-j-8.0.33.jar"
javac -cp $cp TestDBConnection.java
java -cp $cp TestDBConnection > db_test.log 2>&1
