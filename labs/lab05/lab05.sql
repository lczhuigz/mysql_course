-- 创建school数据库和student表并插入测试数据

DROP DATABASE IF EXISTS school;
CREATE DATABASE school DEFAULT CHARACTER SET utf8mb4;

USE school;

DROP TABLE IF EXISTS student;
CREATE TABLE student (
  sno CHAR(8) PRIMARY KEY,
  sname VARCHAR(20) NOT NULL,
  ssex CHAR(2),
  sbirthday DATE,
  saddress VARCHAR(50),
  sdept VARCHAR(30),
  speciality VARCHAR(30)
);

INSERT INTO student VALUES
('20050101','李勇','男','1987-01-12','山东济南','计算机工程系','计算机应用'),
('20050201','刘晨','女','1988-06-04','山东青岛','信息工程系','电子商务'),
('20050301','王敏','女','1989-12-23','江苏苏州','数学系','数学'),
('20050202','张立','男','1988-08-25','河北唐山','信息工程系','电子商务');

SELECT * FROM student;

-- 用户创建

DROP USER IF EXISTS 'user1'@'localhost','user2'@'localhost','user3'@'localhost','user4'@'localhost';

CREATE USER
'user1'@'localhost' IDENTIFIED BY '123456',
'user2'@'localhost' IDENTIFIED BY '123456',
'user3'@'localhost' IDENTIFIED BY '123456',
'user4'@'localhost' IDENTIFIED BY '123456';

-- 用root用户赋予user1所有权限
GRANT ALL PRIVILEGES ON *.* TO 'user1'@'localhost' WITH GRANT OPTION;
FLUSH PRIVILEGES;
-- 查看user1权限
SHOW GRANTS FOR 'user1'@'localhost';
-- 查询user1-4的user、host、password
SELECT user, host, authentication_string FROM mysql.user WHERE user IN ('user1','user2','user3','user4');

-- 授予user2用户为数据库级用户
GRANT ALL PRIVILEGES ON school.* TO 'user2'@'localhost';
FLUSH PRIVILEGES;
-- 查看user2权限
SHOW GRANTS FOR 'user2'@'localhost';


-- 授予user3用户为表级用户，对School中的student表select、create、drop权限，
GRANT SELECT, CREATE, DROP ON school.student TO 'user3'@'localhost';
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'user3'@'localhost';


-- 授予user4用户为列级用户，对School中的student表的sname列授予select和update权限
GRANT SELECT(sname), UPDATE(sname)
ON school.student TO 'user4'@'localhost';
FLUSH PRIVILEGES;

SHOW GRANTS FOR 'user4'@'localhost';
SELECT * FROM mysql.columns_priv WHERE User='user4';

-- 收回用户user3的权限
REVOKE SELECT, CREATE, DROP ON school.student FROM 'user3'@'localhost';
FLUSH PRIVILEGES;

SHOW GRANTS FOR 'user3'@'localhost';
SELECT * FROM mysql.tables_priv WHERE User='user3';
SELECT * FROM mysql.columns_priv WHERE User='user3';


-- 删除用户user1-5，测试删除的效果
DROP USER IF EXISTS 'user1'@'localhost','user2'@'localhost','user3'@'localhost','user4'@'localhost','user5'@'localhost';
FLUSH PRIVILEGES;

SELECT user, host FROM mysql.user WHERE user LIKE 'user%';
SELECT * FROM mysql.columns_priv WHERE User LIKE 'user%';
SELECT * FROM mysql.tables_priv WHERE User LIKE 'user%';
SELECT * FROM mysql.db WHERE User LIKE 'user%';