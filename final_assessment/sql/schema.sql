-- 建库
DROP DATABASE IF EXISTS campuscard;
CREATE DATABASE campuscard DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 使用campuscard数据库
USE campuscard;

-- 1. 学生表
CREATE TABLE student (
  student_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '学生id',
  student_no VARCHAR(20) NOT NULL UNIQUE COMMENT '学生号',
  name_mask VARCHAR(50) NOT NULL,
  dept VARCHAR(50)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. 校园卡表
CREATE TABLE card (
  card_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '校园卡id',
  card_no_enc VARBINARY(255) NOT NULL COMMENT '校园卡编号',
  card_no_mask VARCHAR(32) NOT NULL,
  card_no_hash CHAR(64) NOT NULL UNIQUE,
  student_id INT NOT NULL UNIQUE,
  status ENUM('正常','挂失','冻结') NOT NULL DEFAULT '正常',
  CONSTRAINT fk_card_student FOREIGN KEY (student_id) REFERENCES student(student_id),
  INDEX idx_card_status(status) COMMENT '状态索引'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. 资金账户表
CREATE TABLE account (
  account_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '账户id',
  card_id INT NOT NULL UNIQUE COMMENT '外键校园卡id',
  balance DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  CONSTRAINT fk_account_card FOREIGN KEY (card_id) REFERENCES card(card_id),
  CONSTRAINT chk_balance CHECK (balance >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. 商户表
CREATE TABLE merchant (
  merchant_id INT PRIMARY KEY AUTO_INCREMENT COMMENT '商户id',
  merchant_name VARCHAR(100) NOT NULL,
  contact VARCHAR(50),
  status ENUM('营业','停业') NOT NULL DEFAULT '营业'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. 消费终端表
CREATE TABLE terminal (
  terminal_id INT PRIMARY KEY AUTO_INCREMENT,
  terminal_no VARCHAR(30) NOT NULL UNIQUE,
  merchant_id INT NOT NULL,
  location VARCHAR(100),
  CONSTRAINT fk_terminal_merchant FOREIGN KEY (merchant_id) REFERENCES merchant(merchant_id),
  INDEX idx_terminal_merchant(merchant_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. 系统用户表
CREATE TABLE sys_user (
  user_id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash CHAR(64) NOT NULL,
  role_name ENUM('管理员','财务人员','学生') NOT NULL,
  student_id INT NULL UNIQUE,
  status ENUM('正常','禁用') NOT NULL DEFAULT '正常',
  CONSTRAINT fk_user_student FOREIGN KEY (student_id) REFERENCES student(student_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 7. 消费记录表
CREATE TABLE consumption (
  txn_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  card_id INT NOT NULL,
  terminal_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  txn_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status ENUM('成功','撤销') NOT NULL DEFAULT '成功',
  CONSTRAINT fk_cons_card FOREIGN KEY (card_id) REFERENCES card(card_id),
  CONSTRAINT fk_cons_terminal FOREIGN KEY (terminal_id) REFERENCES terminal(terminal_id),
  CONSTRAINT chk_cons_amount CHECK (amount > 0),
  INDEX idx_cons_card_time(card_id, txn_time),
  INDEX idx_cons_terminal(terminal_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 8. 充值记录表
CREATE TABLE recharge (
  txn_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  card_id INT NOT NULL,
  operator_user_id INT NOT NULL,
  amount DECIMAL(10,2) NOT NULL,
  method ENUM('现金','银行卡','微信','支付宝') NOT NULL,
  txn_time DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_rech_card FOREIGN KEY (card_id) REFERENCES card(card_id),
  CONSTRAINT fk_rech_user FOREIGN KEY (operator_user_id) REFERENCES sys_user(user_id),
  CONSTRAINT chk_rech_amount CHECK (amount > 0),
  INDEX idx_rech_card_time(card_id, txn_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 9. 审计日志表
CREATE TABLE audit_log (
  audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_name VARCHAR(50) NOT NULL,
  action_type VARCHAR(30) NOT NULL,
  target_type VARCHAR(30),
  target_id VARCHAR(50),
  detail VARCHAR(500),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_audit_time(created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;