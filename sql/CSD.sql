-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- 主机： 1Panel-mysql-mk1n
-- 生成日期： 2025-09-19 06:27:14
-- 服务器版本： 8.4.5
-- PHP 版本： 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- 数据库： `CSD`
--

-- --------------------------------------------------------

--
-- 表的结构 `classtable`
--

CREATE TABLE `classtable` (
  `jid` int NOT NULL COMMENT '每一天的第几节课',
  `_1` varchar(255) NOT NULL COMMENT '周一',
  `_2` varchar(255) NOT NULL COMMENT '周二',
  `_3` varchar(255) NOT NULL COMMENT '周三',
  `_4` varchar(255) NOT NULL COMMENT '周四',
  `_5` varchar(255) NOT NULL COMMENT '周五',
  `_6` varchar(255) NOT NULL COMMENT '周六',
  `_7` varchar(255) NOT NULL COMMENT '周日'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT=' 课表表';

--
-- 转存表中的数据 `classtable`
--

INSERT INTO `classtable` (`jid`, `_1`, `_2`, `_3`, `_4`, `_5`, `_6`, `_7`) VALUES
(1, 'null', ' 程序设计基础(Java)@◇3-7,10-19◇强能楼506◇吴春祥', ' 习近平新时代中国特色社会主义思想概论@◇3-7,10-19◇修德楼104◇段巍', ' 体育与健康(一)@◇3-7,10-19◇学生篮球场（B8）◇朱桂州', 'null', 'null', 'null'),
(2, 'null', ' 程序设计基础(Java)@◇3-7,10-19◇强能楼506◇吴春祥', ' 习近平新时代中国特色社会主义思想概论@◇3-7,10-19◇修德楼104◇段巍', ' 体育与健康(一)@◇3-7,10-19◇学生篮球场（B8）◇朱桂州', 'null', 'null', 'null'),
(3, ' 程序设计基础(Java)@◇3-7,10-19◇强能楼508◇吴春祥', 'null', ' Web应用开发@◇3-7,10-19◇强能楼506◇杨春', 'null', ' 习近平新时代中国特色社会主义思想概论@◇3-7,10-19◇修德楼104◇段巍', 'null', 'null'),
(4, ' 程序设计基础(Java)@◇3-7,10-19◇强能楼508◇吴春祥', 'null', ' Web应用开发@◇3-7,10-19◇强能楼506◇杨春', 'null', ' 习近平新时代中国特色社会主义思想概论@◇3-7,10-19◇修德楼104◇段巍', 'null', 'null'),
(5, ' 职业规划@◇3-4,7,10-11,13-15◇修德楼402◇魏哲东', 'null', ' 毛泽东思想和中国特色社会主义理论体系概论@◇3-7,10-19◇强能楼816◇许小雅', 'null', ' Web应用开发@◇3-7,10-19◇强能楼506◇杨春', 'null', 'null'),
(6, ' 职业规划@◇3-4,7,10-11,13-15◇修德楼402◇魏哲东', 'null', ' 毛泽东思想和中国特色社会主义理论体系概论@◇3-7,10-19◇强能楼816◇许小雅', 'null', ' Web应用开发@◇3-7,10-19◇强能楼506◇杨春', 'null', 'null'),
(7, 'null', 'null', ' 形势与政策(一)@◇13-14◇强能楼816◇许小雅', 'null', ' 大学生心理健康教育(上)@◇10-11◇修德楼119◇陈文俊', 'null', 'null'),
(9, ' 人工智能应用@◇3-7,10-19◇图文楼304◇叶田', 'null', 'null', 'null', 'null', 'null', 'null'),
(10, ' 人工智能应用@◇3-7,10-19◇图文楼304◇叶田', 'null', 'null', 'null', 'null', 'null', 'null');

-- --------------------------------------------------------

--
-- 表的结构 `time`
--

CREATE TABLE `time` (
  `jid` int NOT NULL COMMENT '第几节课',
  `a` time NOT NULL COMMENT '开始时间',
  `b` time NOT NULL COMMENT '结束时间'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='每节课上课和下课的时间表';

--
-- 转存表中的数据 `time`
--

INSERT INTO `time` (`jid`, `a`, `b`) VALUES
(1, '08:30:00', '09:10:00'),
(2, '09:20:00', '10:00:00'),
(3, '10:25:00', '11:05:00'),
(4, '11:15:00', '11:55:00'),
(5, '14:10:00', '14:50:00'),
(6, '15:00:00', '15:40:00'),
(7, '16:05:00', '17:25:00'),
(9, '19:00:00', '19:40:00'),
(10, '19:50:00', '20:30:00'),
(11, '20:30:00', '21:10:00');

--
-- 转储表的索引
--

--
-- 表的索引 `classtable`
--
ALTER TABLE `classtable`
  ADD PRIMARY KEY (`jid`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
