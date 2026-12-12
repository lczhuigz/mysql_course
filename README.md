# MySQL 数据库课程实验项目

湖北文理学院理工学院《数据库原理及应用》课程实验与综合考查资料。本项目包含课程资源、分周实验 SQL、实验报告模板、期末综合考查脚本及 ER 图。

## 项目结构

```text
mysql_course/
├── cource_resources/                 # 课程资源与习题资料
│   ├── db_school.sql                 # db_school 示例数据库
│   ├── comprehensive_exercises/      # 综合练习数据
│   ├── exercise_answers/             # 习题答案文档
│   └── simulated_examination_paper/  # 模拟试卷及参考答案
├── labs/                             # 常规实验
│   ├── lab00/                        # 数据库软件及基本表操作
│   ├── lab01/                        # 数据库与表的建立和维护
│   ├── lab02/                        # 单表查询
│   ├── lab03/                        # 多表及嵌套查询
│   ├── lab04/                        # 索引、约束和视图
│   ├── lab05/                        # 数据库用户与权限管理
│   └── lab_report/                   # 实验报告模板及完成稿
├── final_assessment/                 # 期末综合考查
│   ├── sql/                          # 数据库建模、数据及应用案例脚本
│   ├── ER_diagram/                   # ER 图（drawio 与 PNG）
│   ├── report/                       # 综合考查报告模板及完成稿
│   └── DBS实验期末综合考查与评分标准.docx
├── license                           # MIT License
└── README.md
```

## 实验内容

| 实验 | 目录 | 主要内容 |
| --- | --- | --- |
| Lab00 | `labs/lab00/` | 数据库软件环境、数据库和表的创建、插入、修改、删除 |
| Lab01 | `labs/lab01/` | 创建示例数据库和学生、课程、选课等基本表 |
| Lab02 | `labs/lab02/` | 单表查询与记录筛选 |
| Lab03 | `labs/lab03/` | 多表连接查询和嵌套查询 |
| Lab04 | `labs/lab04/` | 数据更新、索引、约束和视图管理 |
| Lab05 | `labs/lab05/` | 用户创建、角色与权限分配、列级权限及权限回收 |

Lab05 还提供了不同测试用户使用的脚本：`lab05_user1.sql` 至 `lab05_user4.sql`。

## 快速开始

### 环境要求

- Windows
- MySQL 8.x
- MySQL 命令行、Navicat 或其他兼容的 MySQL 客户端

### 使用命令行执行实验

1. 启动 MySQL 服务并登录：

   ```powershell
   mysql -u root -p
   ```

2. 在项目根目录执行实验脚本：

   ```sql
   SOURCE labs/lab00/lab00.sql;
   SOURCE labs/lab01/lab01.sql;
   SOURCE labs/lab02/lab02.sql;
   SOURCE labs/lab03/lab03.sql;
   SOURCE labs/lab04/lab04.sql;
   ```

   在 Windows 的 MySQL 客户端中，请确认当前工作目录与项目根目录一致，或直接使用脚本的绝对路径。

3. 使用示例数据库时可执行：

   ```sql
   SOURCE cource_resources/db_school.sql;
   ```

### Lab05 权限实验

以管理员身份执行 `labs/lab05/lab05.sql` 创建用户并配置权限，然后分别使用 `user1` 到 `user4` 登录并执行对应脚本。

```powershell
mysql -u user1 -p
```

> 部分实验脚本包含 `DROP DATABASE`、`DROP TABLE` 或删除用户操作。执行前请确认目标环境可用于练习，并做好数据备份。

## 期末综合考查

综合考查以“校园一卡通管理系统”为例，包含：

- `schema.sql`：创建校园卡、账户、商户、终端、消费、充值、用户及审计日志等表
- `inject_data.sql`：导入学生、校园卡、账户和交易测试数据
- `application_case.sql`：查询统计、视图、用户权限、AES 加密及事务演示
- `stu001.sql`：以学生用户身份验证视图和表权限

建议按以下顺序执行：

```sql
SOURCE final_assessment/sql/schema.sql;
SOURCE final_assessment/sql/inject_data.sql;
SOURCE final_assessment/sql/application_case.sql;
SOURCE final_assessment/sql/stu001.sql;
```

## 文件说明

- `labs/lab_report/src_report/`：实验报告模板
- `labs/lab_report/finished_report/`：已完成及提交的实验报告
- `final_assessment/report/`：期末综合考查报告模板和完成稿
- `final_assessment/ER_diagram/ER.drawio`：可导入 Draw.io 编辑的 ER 图
- `final_assessment/ER_diagram/ER.drawio.png`：ER 图预览

## 许可协议

本项目采用 MIT License。