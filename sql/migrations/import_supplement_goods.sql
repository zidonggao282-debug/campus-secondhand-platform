/*
  可选导入脚本：补充项目商品样例（低风险版）
  目标库：pro_secondhand
  说明：
  1) 本脚本不会覆盖 sql/pro_secondhand.sql
  2) 仅新增“补充来源分类”和脱敏商品示例
  3) 不导入用户、订单、地址、支付等敏感/强关联数据
  4) 商品图片统一写入 /web/download/<filename> 形式，与主项目现有图片访问逻辑一致
     需先将 files/supplement-campus-system/ 下图片拷贝到项目根目录 files/ 下
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- =========================
-- 1) 新增补充来源分类（若不存在）
-- =========================
INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`)
SELECT 11, '补充-数码电子', '来自补充项目的数据映射', NULL, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM `type` WHERE `id` = 11);

INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`)
SELECT 12, '补充-日用生活', '来自补充项目的数据映射', NULL, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM `type` WHERE `id` = 12);

INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`)
SELECT 13, '补充-运动户外', '来自补充项目的数据映射', NULL, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM `type` WHERE `id` = 13);

INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`)
SELECT 14, '补充-书籍资料', '来自补充项目的数据映射', NULL, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM `type` WHERE `id` = 14);

INSERT INTO `type` (`id`, `name`, `info`, `icon`, `img`, `status`)
SELECT 15, '补充-其他', '来自补充项目的数据映射', NULL, NULL, 1
WHERE NOT EXISTS (SELECT 1 FROM `type` WHERE `id` = 15);

-- =========================
-- 2) 新增补充商品样例（可重复执行，按名称去重）
-- 图片路径采用 /web/download/<filename>（与主项目现有图片字段格式一致）
-- =========================
INSERT INTO `goods`
(`name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`)
SELECT
  '补充样例-二手机械键盘',
  'http://127.0.0.1:9090/web/download/supplement_0001.jpg',
  'http://127.0.0.1:9090/web/download/supplement_0002.jpg,http://127.0.0.1:9090/web/download/supplement_0003.jpg',
  11,
  129.00,
  199.00,
  '<p>补充来源样例商品：二手机械键盘，成色良好，适合日常学习与办公。</p>',
  '校园内自提',
  '包邮',
  1,
  0,
  '已上架',
  '8成新',
  DATE_FORMAT(NOW(), '%Y-%m-%d')
WHERE NOT EXISTS (SELECT 1 FROM `goods` WHERE `name` = '补充样例-二手机械键盘');

INSERT INTO `goods`
(`name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`)
SELECT
  '补充样例-宿舍收纳水桶',
  'http://127.0.0.1:9090/web/download/supplement_0010.jpg',
  'http://127.0.0.1:9090/web/download/supplement_0011.jpg,http://127.0.0.1:9090/web/download/supplement_0012.jpg',
  12,
  15.00,
  25.00,
  '<p>补充来源样例商品：宿舍日用水桶，轻量便携，支持校内面交。</p>',
  '校园内自提',
  '无须邮寄',
  1,
  0,
  '已上架',
  '9成新',
  DATE_FORMAT(NOW(), '%Y-%m-%d')
WHERE NOT EXISTS (SELECT 1 FROM `goods` WHERE `name` = '补充样例-宿舍收纳水桶');

INSERT INTO `goods`
(`name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`)
SELECT
  '补充样例-训练篮球',
  'http://127.0.0.1:9090/web/download/supplement_0020.jpg',
  'http://127.0.0.1:9090/web/download/supplement_0021.jfif,http://127.0.0.1:9090/web/download/supplement_0022.jpg',
  13,
  45.00,
  89.00,
  '<p>补充来源样例商品：训练篮球，适合宿舍和操场日常训练。</p>',
  '校园操场附近',
  '无须邮寄',
  1,
  0,
  '已上架',
  '8成新',
  DATE_FORMAT(NOW(), '%Y-%m-%d')
WHERE NOT EXISTS (SELECT 1 FROM `goods` WHERE `name` = '补充样例-训练篮球');

INSERT INTO `goods`
(`name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`)
SELECT
  '补充样例-编程入门书籍',
  'http://127.0.0.1:9090/web/download/supplement_0030.jfif',
  'http://127.0.0.1:9090/web/download/supplement_0031.jpg,http://127.0.0.1:9090/web/download/supplement_0032.jpg',
  14,
  28.00,
  56.00,
  '<p>补充来源样例商品：编程学习资料，适合新生自学入门。</p>',
  '图书馆门口面交',
  '无须邮寄',
  1,
  0,
  '已上架',
  '7成新',
  DATE_FORMAT(NOW(), '%Y-%m-%d')
WHERE NOT EXISTS (SELECT 1 FROM `goods` WHERE `name` = '补充样例-编程入门书籍');

INSERT INTO `goods`
(`name`, `img`, `img_list`, `type_id`, `price`, `re_price`, `content`, `place`, `shipment`, `user_id`, `num`, `status`, `quality`, `date`)
SELECT
  '补充样例-宿舍小风扇',
  'http://127.0.0.1:9090/web/download/supplement_0040.jfif',
  'http://127.0.0.1:9090/web/download/supplement_0041.jpg,http://127.0.0.1:9090/web/download/supplement_0042.jfif',
  15,
  35.00,
  79.00,
  '<p>补充来源样例商品：宿舍小风扇，低噪音，夏季常用。</p>',
  '宿舍区面交',
  '无须邮寄',
  1,
  0,
  '已上架',
  '8成新',
  DATE_FORMAT(NOW(), '%Y-%m-%d')
WHERE NOT EXISTS (SELECT 1 FROM `goods` WHERE `name` = '补充样例-宿舍小风扇');

SET FOREIGN_KEY_CHECKS = 1;
