-- 使用campuscard数据库
USE campuscard;

-- 学生表数据
INSERT INTO student(student_id, student_no, name_mask, dept) VALUES
(1,'2023001','张*','计算机系'),
(2,'2023002','李*','软件工程系'),
(3,'2023003','王*','网络工程系');

-- 校园卡表数据
INSERT INTO card(card_id, card_no_enc, card_no_mask, card_no_hash, student_id, status) VALUES
(1, AES_ENCRYPT('6222000000000001','card_key_2026'), '6222****0001', SHA2('6222000000000001',256), 1, '正常'),
(2, AES_ENCRYPT('6222000000000002','card_key_2026'), '6222****0002', SHA2('6222000000000002',256), 2, '正常'),
(3, AES_ENCRYPT('6222000000000003','card_key_2026'), '6222****0003', SHA2('6222000000000003',256), 3, '正常');

-- 账户表数据
INSERT INTO account(account_id, card_id, balance) VALUES
(1,1,117.50),
(2,2,191.20),
(3,3,75.00);

-- 商户表数据
INSERT INTO merchant(merchant_id, merchant_name, contact, status) VALUES
(1,'一食堂','张经理','营业'),
(2,'二食堂','李经理','营业'),
(3,'校园超市','王经理','营业');

-- 终端表数据
INSERT INTO terminal(terminal_id, terminal_no, merchant_id, location) VALUES
(1,'T001',1,'一食堂一楼'),
(2,'T002',2,'二食堂二楼'),
(3,'T003',3,'超市收银台');

-- 系统用户表数据
INSERT INTO sys_user(user_id, username, password_hash, role_name, student_id, status) VALUES
(1,'adm001', SHA2('Adm@123456',256), '管理员', NULL, '正常'),
(2,'fin001', SHA2('Fin@123456',256), '财务人员', NULL, '正常'),
(3,'stu001', SHA2('Stu@123456',256), '学生', 1, '正常');

-- 消费记录表数据
INSERT INTO consumption(txn_id, card_id, terminal_id, amount, txn_time, status) VALUES
(1,1,1,12.50,'2026-12-01 08:30:00','成功'),
(2,2,2,8.80,'2026-12-01 12:10:00','成功'),
(3,1,3,20.00,'2026-12-02 18:00:00','成功'),
(4,3,1,5.00,'2026-12-02 09:00:00','成功');

-- 充值记录表数据
INSERT INTO recharge(txn_id, card_id, operator_user_id, amount, method, txn_time) VALUES
(1,1,2,50.00,'微信','2026-12-01 09:00:00'),
(2,2,2,100.00,'银行卡','2026-12-01 10:00:00'),
(3,3,2,30.00,'现金','2026-12-02 11:00:00');

-- 审计日志表数据
INSERT INTO audit_log(user_name, action_type, target_type, target_id, detail) VALUES
('fin001','RECHARGE','recharge','1','为卡1充值50元，方式微信'),
('fin001','RECHARGE','recharge','2','为卡2充值100元，方式银行卡'),
('adm001','GRANT','sys_user','3','授予stu001学生角色权限');