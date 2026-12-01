-- 登录user2,并使用school
USE school;

-- 新建表
CREATE TABLE t_user2_test(id INT PRIMARY KEY, name VARCHAR(20));

-- 对 student 增删改查
SELECT * FROM student;
INSERT INTO student VALUES('20050401','测试','男','1990-01-01','湖北','测试系','测试专业');
UPDATE student SET saddress='山东济南' WHERE sno='20050401';
DELETE FROM student WHERE sno='20050401';

-- 新建用户
CREATE USER 'user2_test'@'localhost' IDENTIFIED BY '123456';