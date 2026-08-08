
-- =====================================================
-- 1. TẠO DATABASE
-- =====================================================

CREATE DATABASE IF NOT EXISTS food_app;
USE food_app;

-- =====================================================
-- 2. TẠO CÁC TABLE
-- =====================================================


-- 2.1 USER
CREATE TABLE IF NOT EXISTS `user` (
    `user_id` INT PRIMARY KEY AUTO_INCREMENT,
    `full_name` VARCHAR(255),
    `email` VARCHAR(255),
    `password` VARCHAR(255)
);


-- 2.2 RESTAURANT
CREATE TABLE IF NOT EXISTS `restaurant` (
    `res_id` INT PRIMARY KEY AUTO_INCREMENT,
    `res_name` VARCHAR(255),
    `image` VARCHAR(255),
    `desc` VARCHAR(255)
);


-- 2.3 FOOD TYPE
CREATE TABLE IF NOT EXISTS `food_type` (
    `type_id` INT PRIMARY KEY AUTO_INCREMENT,
    `type_name` VARCHAR(255)
);


-- 2.4 FOOD
CREATE TABLE IF NOT EXISTS `food` (
    `food_id` INT PRIMARY KEY AUTO_INCREMENT,
    `food_name` VARCHAR(255),
    `image` VARCHAR(255),
    `price` FLOAT,
    `desc` VARCHAR(255),
    `type_id` INT,

    FOREIGN KEY (`type_id`) REFERENCES `food_type` (`type_id`)
);


-- 2.5 SUB FOOD
CREATE TABLE IF NOT EXISTS `sub_food` (
    `sub_id` INT PRIMARY KEY AUTO_INCREMENT,
    `sub_name` VARCHAR(255),
    `sub_price` FLOAT,
    `food_id` INT,

    FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`)
);


-- 2.6 ORDER
-- ORDER là keyword của SQL nên phải dùng dấu `
CREATE TABLE IF NOT EXISTS `order` (
    `user_id` INT,
    `food_id` INT,
    `amount` INT,
    `code` VARCHAR(255),
    `arr_sub_id` VARCHAR(255),

    FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
    FOREIGN KEY (`food_id`) REFERENCES `food` (`food_id`)
);


-- 2.7 LIKE RESTAURANT
CREATE TABLE IF NOT EXISTS `like_res` (
    `user_id` INT,
    `res_id` INT,
    `date_like` DATETIME,

    FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
    FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`)
);


-- 2.8 RATE RESTAURANT
CREATE TABLE IF NOT EXISTS `rate_res` (
    `user_id` INT,
    `res_id` INT,
    `amount` INT,
    `date_rate` DATETIME,

    FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
    FOREIGN KEY (`res_id`) REFERENCES `restaurant` (`res_id`)
);


-- =====================================================
-- 3. INSERT DỮ LIỆU
-- =====================================================


-- 3.1 USER
INSERT INTO `user`
(`full_name`, `email`, `password`)
VALUES
('Nguyễn Văn An', 'an@gmail.com', '123456'),
('Trần Thị Bình', 'binh@gmail.com', '123456'),
('Lê Minh Cường', 'cuong@gmail.com', '123456'),
('Phạm Thu Dung', 'dung@gmail.com', '123456'),
('Hoàng Quang Huy', 'huy@gmail.com', '123456'),
('Võ Thị Lan', 'lan@gmail.com', '123456'),
('Đặng Minh Khánh', 'khanh@gmail.com', '123456'),
('Nguyễn Ngọc Mai', 'mai@gmail.com', '123456'),
('Trần Hoàng Nam', 'nam@gmail.com', '123456'),
('Lê Minh Phúc', 'phuc@gmail.com', '123456');


-- 3.2 RESTAURANT
INSERT INTO `restaurant`
(`res_name`, `image`, `desc`)
VALUES
(
    'Phở Hương Việt',
    'https://example.com/pho.jpg',
    'Nhà hàng chuyên các món phở Việt Nam'
),
(
    'Bún Bò Huế An Cựu',
    'https://example.com/bunbo.jpg',
    'Nhà hàng chuyên món Huế'
),
(
    'Cơm Tấm Sài Gòn',
    'https://example.com/comtam.jpg',
    'Cơm tấm truyền thống Sài Gòn'
),
(
    'Mì Quảng Quê Nhà',
    'https://example.com/miquang.jpg',
    'Nhà hàng chuyên món Quảng Nam'
),
(
    'Bếp Việt',
    'https://example.com/bepviet.jpg',
    'Các món ăn truyền thống Việt Nam'
);


-- 3.3 FOOD TYPE
INSERT INTO `food_type`
(`type_name`)
VALUES
('Món nước'),
('Cơm'),
('Bánh'),
('Món ăn nhẹ');


-- 3.4 FOOD
INSERT INTO `food`
(`food_name`, `image`, `price`, `desc`, `type_id`)
VALUES
(
    'Phở bò',
    'https://example.com/pho-bo.jpg',
    14.5,
    'Phở bò truyền thống',
    1
),
(
    'Bún bò Huế',
    'https://example.com/bun-bo-hue.jpg',
    15,
    'Bún bò Huế cay thơm',
    1
),
(
    'Cơm tấm sườn',
    'https://example.com/com-tam.jpg',
    13.5,
    'Cơm tấm sườn nướng',
    2
),
(
    'Cơm gà',
    'https://example.com/com-ga.jpg',
    12.5,
    'Cơm gà truyền thống',
    2
),
(
    'Bánh mì thịt',
    'https://example.com/banh-mi.jpg',
    8,
    'Bánh mì thịt và pate',
    3
),
(
    'Bánh xèo',
    'https://example.com/banh-xeo.jpg',
    12,
    'Bánh xèo tôm thịt',
    3
),
(
    'Gỏi cuốn',
    'https://example.com/goi-cuon.jpg',
    7.5,
    'Gỏi cuốn tôm thịt',
    4
),
(
    'Chả giò',
    'https://example.com/cha-gio.jpg',
    8.5,
    'Chả giò chiên giòn',
    4
);


-- 3.5 SUB FOOD
INSERT INTO `sub_food`
(`sub_name`, `sub_price`, `food_id`)
VALUES
('Thêm trứng', 2, 3),
('Thêm sườn', 4, 3),
('Thêm thịt bò', 3, 1),
('Thêm bánh phở', 2, 1),
('Thêm chả', 2, 2),
('Thêm gà', 3, 4),
('Thêm pate', 1.5, 5),
('Thêm tôm', 3, 6),
('Thêm tôm', 2, 7),
('Thêm chả giò', 2, 8);


-- 3.6 ORDER
INSERT INTO `order`
(`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`)
VALUES
(3, 1, 1, 'ORD001', '3'),
(3, 2, 2, 'ORD002', '5'),
(3, 3, 1, 'ORD003', '1,2'),
(3, 4, 1, 'ORD004', '6'),
(3, 5, 2, 'ORD005', '7'),

(1, 1, 1, 'ORD006', '4'),
(1, 3, 2, 'ORD007', '1'),
(1, 7, 2, 'ORD008', '9'),

(2, 2, 1, 'ORD009', '5'),
(2, 6, 1, 'ORD010', '8'),

(4, 4, 1, 'ORD011', '6'),
(4, 8, 2, 'ORD012', '10'),

(5, 5, 1, 'ORD013', '7'),

(6, 7, 2, 'ORD014', '9'),

(7, 1, 1, 'ORD015', '3');


-- 3.7 LIKE RESTAURANT
-- User 1 like 5 nhà hàng
-- User 2 like 4
-- User 3 like 3
-- User 4 like 2
-- User 5 like 1

INSERT INTO `like_res`
(`user_id`, `res_id`, `date_like`)
VALUES
(1, 1, '2026-08-01 10:00:00'),
(1, 2, '2026-08-01 10:05:00'),
(1, 3, '2026-08-01 10:10:00'),
(1, 4, '2026-08-01 10:15:00'),
(1, 5, '2026-08-01 10:20:00'),

(2, 1, '2026-08-02 11:00:00'),
(2, 2, '2026-08-02 11:05:00'),
(2, 3, '2026-08-02 11:10:00'),
(2, 4, '2026-08-02 11:15:00'),

(3, 1, '2026-08-03 12:00:00'),
(3, 2, '2026-08-03 12:05:00'),
(3, 3, '2026-08-03 12:10:00'),

(4, 1, '2026-08-04 13:00:00'),
(4, 2, '2026-08-04 13:05:00'),

(5, 1, '2026-08-05 14:00:00');


-- 3.8 RATE RESTAURANT
INSERT INTO `rate_res`
(`user_id`, `res_id`, `amount`, `date_rate`)
VALUES
(1, 1, 5, '2026-08-01 18:00:00'),
(1, 2, 4, '2026-08-01 18:10:00'),

(2, 1, 4, '2026-08-02 18:00:00'),

(3, 2, 5, '2026-08-03 18:00:00'),

(4, 3, 4, '2026-08-04 18:00:00'),

(6, 3, 4, '2026-08-05 18:00:00'),

(8, 4, 3, '2026-08-06 18:00:00');


-- =====================================================
-- 4. BÀI TẬP SQL
-- =====================================================


-- =====================================================
-- CÂU 1:
-- Tìm 5 người đã like nhà hàng nhiều nhất
-- =====================================================

SELECT
    `user`.`user_id`,
    `user`.`full_name`,
    COUNT(`like_res`.`res_id`) AS `so_luong_like`
FROM `user`
INNER JOIN `like_res`
    ON `user`.`user_id` = `like_res`.`user_id`
GROUP BY
    `user`.`user_id`,
    `user`.`full_name`
ORDER BY `so_luong_like` DESC
LIMIT 5;


-- =====================================================
-- CÂU 2:
-- Tìm 2 nhà hàng có lượt like nhiều nhất
-- =====================================================

SELECT
    `restaurant`.`res_id`,
    `restaurant`.`res_name`,
    COUNT(`like_res`.`user_id`) AS `so_luong_like`
FROM `restaurant`
INNER JOIN `like_res`
    ON `restaurant`.`res_id` = `like_res`.`res_id`
GROUP BY
    `restaurant`.`res_id`,
    `restaurant`.`res_name`
ORDER BY `so_luong_like` DESC
LIMIT 2;


-- =====================================================
-- CÂU 3:
-- Tìm người đã đặt hàng nhiều nhất
-- =====================================================

SELECT
    `user`.`user_id`,
    `user`.`full_name`,
    COUNT(*) AS `so_lan_dat_hang`
FROM `order`
INNER JOIN `user`
    ON `order`.`user_id` = `user`.`user_id`
GROUP BY
    `user`.`user_id`,
    `user`.`full_name`
ORDER BY `so_lan_dat_hang` DESC
LIMIT 1;


-- =====================================================
-- CÂU 4:
-- Tìm người dùng không hoạt động trong hệ thống
-- Không đặt hàng
-- Không like
-- Không đánh giá nhà hàng
-- =====================================================

SELECT
    `user`.`user_id`,
    `user`.`full_name`,
    `user`.`email`
FROM `user`

LEFT JOIN `order`
    ON `user`.`user_id` = `order`.`user_id`

LEFT JOIN `like_res`
    ON `user`.`user_id` = `like_res`.`user_id`

LEFT JOIN `rate_res`
    ON `user`.`user_id` = `rate_res`.`user_id`

WHERE
    `order`.`user_id` IS NULL
    AND `like_res`.`user_id` IS NULL
    AND `rate_res`.`user_id` IS NULL;


