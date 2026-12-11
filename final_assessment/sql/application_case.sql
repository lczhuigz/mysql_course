-- 使用campuscard数据库
USE campuscard;

SELECT card_id, card_no_mask, status FROM card WHERE status='正常';

SELECT DATE(txn_time) AS '日期',COUNT(*) AS '笔数',SUM(amount) AS '消费总额' FROM consumption WHERE status='成功' GROUP BY DATE(txn_time) ORDER BY 日期;

SELECT txn_id as "交易id", card_id as "校园卡id", amount as "金额", txn_time as "交易时间"
FROM consumption WHERE card_id = 1 ORDER BY txn_time;
 
SELECT m.merchant_name AS '商户',
       COUNT(*) AS '笔数',
       SUM(c.amount) AS '营业额'
FROM merchant m
JOIN terminal t ON t.merchant_id = m.merchant_id
JOIN consumption c ON c.terminal_id = t.terminal_id
WHERE c.status='成功'
GROUP BY m.merchant_id, m.merchant_name
ORDER BY '营业额' DESC;

SELECT s.student_no AS '学号',s.name_mask AS '姓名',
c.card_no_mask AS '卡号',c.status AS '卡状态',a.balance AS '余额'
FROM student s JOIN card c ON c.student_id = s.student_id
JOIN account a ON a.card_id = c.card_id
ORDER BY s.student_id;

SELECT r.txn_id AS '交易号',r.txn_time AS '时间',
c.card_no_mask AS '卡号',u.username AS '操作员',
r.amount AS '金额',r.method AS '方式'
FROM recharge r JOIN card c ON c.card_id = r.card_id
JOIN sys_user u ON u.user_id = r.operator_user_id
ORDER BY r.txn_time;

CREATE VIEW v_merchant_daily AS
SELECT m.merchant_name AS '商户',
DATE(cons.txn_time) AS '日期',
COUNT(*) AS '笔数',
SUM(cons.amount) AS '营业额'
FROM merchant m
JOIN terminal t ON t.merchant_id = m.merchant_id
JOIN consumption cons ON cons.terminal_id = t.terminal_id
WHERE cons.status='成功'
GROUP BY m.merchant_id, m.merchant_name, DATE(cons.txn_time);

CREATE VIEW v_card_secure AS
SELECT s.student_no AS '学号',
s.name_mask AS '姓名',
c.card_no_mask AS '卡号',
c.status AS '卡状态',
a.balance AS '余额'
FROM student s
JOIN card c ON c.student_id = s.student_id
JOIN account a ON a.card_id = c.card_id
WHERE s.student_no = '2023001';

SELECT * FROM v_merchant_daily ORDER BY '日期', '商户';

SELECT * FROM v_card_secure ORDER BY '学号';

SELECT user_id, username, role_name, password_hash FROM sys_user;

-- 创建用户并授予权限
DROP USER IF EXISTS 'stu001'@'localhost';
CREATE USER 'stu001'@'localhost' IDENTIFIED BY 'Stu@123456';
GRANT SELECT ON campuscard.v_card_secure TO 'stu001'@'localhost';
FLUSH PRIVILEGES;

-- 查看权限
SHOW GRANTS FOR 'stu001'@'localhost';

-- 加密存储演示
SELECT card_id,card_no_mask,HEX(card_no_enc) AS '十六进制密文',
CAST(AES_DECRYPT(card_no_enc,'card_key_2026') AS CHAR) AS '解密后卡号' FROM card;

-- 审计log
SELECT audit_id, user_name, action_type, target_type, target_id, detail, created_at
FROM audit_log ORDER BY audit_id;

-- 执行事务前查询
SELECT card_id, balance FROM account WHERE card_id = 1;
-- 先关闭事务自动提交
SET autocommit = 0 |FALSE;
-- 开始事务
START TRANSACTION;
-- 具体事务
UPDATE account SET balance = balance + 50 WHERE card_id = 1;
INSERT INTO recharge(card_id, operator_user_id, amount, method, txn_time)
VALUES (1, 2, 50.00, '微信', NOW());
INSERT INTO audit_log(user_name, action_type, target_type, target_id, detail)
VALUES ('fin001','RECHARGE','recharge',LAST_INSERT_ID(),'为卡1充值50元');
-- 开始事务
COMMIT;
-- 执行事务后查询
SELECT card_id, balance FROM account WHERE card_id = 1;
