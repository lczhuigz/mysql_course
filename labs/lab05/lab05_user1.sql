-- 查看当前用户权限
SHOW GRANTS FOR CURRENT_USER;

-- 使用user1新建用户user5
CREATE USER 'user5'@'localhost' IDENTIFIED BY '123456';

-- 查看user5权限
SHOW GRANTS FOR 'user5'@'localhost';