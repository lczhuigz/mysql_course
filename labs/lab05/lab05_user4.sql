-- 使用user3连接，并使用school
USE school;

-- 只查 sname：应成功
SELECT sname FROM student;

-- 查整表：应失败，因为无 sno、ssex 等列权限
SELECT * FROM student;

-- 只改 sname：应成功
UPDATE student SET sname='李勇2' WHERE sname='李勇';

-- 修改主键 sno：应失败
UPDATE student SET sno='20050999' WHERE sname='刘晨';

-- 插入、删除：未授予 INSERT/DELETE，应失败
INSERT INTO student(sname) VALUES('列级测试');
DELETE FROM student WHERE sname='王敏';

-- 新建表、访问其他表：应失败
CREATE TABLE t_user4_test(id INT);
SELECT * FROM t_user2_test;