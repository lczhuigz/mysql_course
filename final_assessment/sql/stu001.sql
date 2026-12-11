-- 切换至stu001用户查询视图
SELECT * FROM campuscard.v_card_secure;

-- 验证stu001用户对视图以外的表是否有查询权限
SELECT * FROM campuscard.card;