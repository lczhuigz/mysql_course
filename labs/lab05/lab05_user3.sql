-- 使用user3连接，并使用school
USE school;

-- 查询 student：应成功
SELECT * FROM student;

-- 增删改：未授权，应失败
INSERT INTO student VALUES('20050501','测试3','女','1991-01-01','河南','测试系','测试专业');
UPDATE student SET sname='李勇3' WHERE sno='20050101';
DELETE FROM student WHERE sno='20050101';

-- 新建其他表：通常失败，因为新建表需要数据库级 CREATE
CREATE TABLE t_user3_test(id INT);

-- drop student：有 DROP 权限，测试前应先备份
-- CREATE TABLE student_bak AS SELECT * FROM student;
-- DROP TABLE student;
-- 恢复：CREATE TABLE student AS SELECT * FROM student_bak;