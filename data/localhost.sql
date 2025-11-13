-- phpMyAdmin SQL Dump
-- version 4.9.5
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 30, 2020 at 09:45 PM
-- Server version: 10.3.22-MariaDB
-- PHP Version: 7.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `riverdeltabd_rdb`
--
CREATE DATABASE IF NOT EXISTS `riverdeltabd_rdb` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `riverdeltabd_rdb`;

-- --------------------------------------------------------

--
-- Table structure for table `copyright`
--

CREATE TABLE `copyright` (
  `id` int(11) UNSIGNED NOT NULL,
  `copyright` varchar(150) NOT NULL,
  `date` date NOT NULL,
  `ip` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `copyright`
--

INSERT INTO `copyright` (`id`, `copyright`, `date`, `ip`) VALUES
(1, 'RiverDeltaBD', '2019-07-09', '127.0.0.1'),
(3, 'MK Tech', '2019-07-09', '127.0.0.1'),
(4, 'MK Tech', '2019-07-09', '127.0.0.1'),
(5, 'MK Tech', '2019-07-09', '127.0.0.1'),
(6, 'MK Tech', '2019-07-09', '127.0.0.1'),
(7, 'MK Tech', '2019-07-09', '127.0.0.1'),
(8, 'MK Tech', '2019-07-09', '127.0.0.1'),
(9, 'MK Tech', '2019-07-09', '127.0.0.1'),
(10, 'MK Tech', '2019-07-09', '127.0.0.1'),
(11, 'MK Tech', '2019-07-09', '127.0.0.1');

-- --------------------------------------------------------

--
-- Table structure for table `newsletter`
--

CREATE TABLE `newsletter` (
  `id` int(11) NOT NULL,
  `first_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `last_name` varchar(50) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `bdate` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `ip` varchar(100) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `flag` int(1) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `newsletter`
--

INSERT INTO `newsletter` (`id`, `first_name`, `last_name`, `email`, `bdate`, `ip`, `flag`) VALUES
(1, 'Md. Masud Ali', 'Reza', 'masud.al@gmail.com', '2019-10-21', '182.48.84.194', 1),
(2, 'AHM Mostafa ', 'Kamal', 'abuhmmk@yahoo.com', '2019-11-04', '103.220.205.71', 1),
(3, '', '', '', '2019-11-26', '46.229.168.134', 1),
(4, '', '', '', '2019-12-17', '151.80.39.240', 1),
(5, '', '', '', '2019-12-19', '46.229.168.143', 1);

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `id` int(11) NOT NULL,
  `pid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `qlt` varchar(1) NOT NULL,
  `price` varchar(1) NOT NULL,
  `value` varchar(1) NOT NULL,
  `review` varchar(1000) NOT NULL,
  `summary` varchar(500) NOT NULL,
  `bdate` varchar(10) NOT NULL,
  `ip` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`id`, `pid`, `name`, `qlt`, `price`, `value`, `review`, `summary`, `bdate`, `ip`) VALUES
(1, 48, 'Md. Masud Ali Reza', '5', '5', '5', 'The product is very good in standard', 'Very Good', '2020-01-12', '182.48.84.194'),
(2, 38, 'Reza', '5', '5', '4', 'Like the producys', 'Very Nice', '2020-01-13', '220.152.112.22'),
(3, 53, 'Raiyan', '5', '4', '5', 'Excellent Prduct', 'Very Nice', '2020-01-13', '220.152.112.22'),
(4, 53, 'Raiyan', '5', '4', '5', 'Excellent Prduct', 'Very Nice', '2020-01-13', '220.152.112.22'),
(5, 99, 'masud', '1', '1', '1', 'Good', 'Very Good', '2020-03-12', '182.48.84.194'),
(6, 99, 'Reez', '1', '1', '1', 'Excellent', 'Good', '2020-03-12', '182.48.84.194'),
(7, 99, 'Raiyan', '5', '5', '5', 'Very Good', 'Very Good', '2020-03-12', '182.48.84.194');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_admin`
--

CREATE TABLE `tbl_admin` (
  `adminId` int(11) UNSIGNED NOT NULL,
  `adminName` varchar(200) NOT NULL,
  `adminUser` varchar(200) NOT NULL,
  `adminEmail` varchar(200) NOT NULL,
  `adminPass` varchar(200) NOT NULL,
  `level` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_admin`
--

INSERT INTO `tbl_admin` (`adminId`, `adminName`, `adminUser`, `adminEmail`, `adminPass`, `level`) VALUES
(1, 'Md. Masud Ali Reza', 'reezraiyan', 'info@riverdeltabd.com', '*A92CB3D230FC9CAAB052D4723C81577BBDC97D17', 1),
(2, 'A H M Mostafa Kamal', 'mostafakamal', 'info@riverdeltabd.com', '*A92CB3D230FC9CAAB052D4723C81577BBDC97D17', 1),
(3, 'ASM Rezaul Karim', 'john', 'info@riverdeltabd.com', '*4E93DA8C8831EB0A4E5C6C756B4034E65F668CC1', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_advice`
--

CREATE TABLE `tbl_advice` (
  `id` int(11) NOT NULL,
  `advice` varchar(120) NOT NULL,
  `ip` varchar(100) NOT NULL,
  `flag` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_advice`
--

INSERT INTO `tbl_advice` (`id`, `advice`, `ip`, `flag`) VALUES
(1, 'Take plenty of water', '', ''),
(2, 'Regular exercise', '', ''),
(3, 'Avoid red meat', '', ''),
(4, 'Dont take spicy food', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_brand`
--

CREATE TABLE `tbl_brand` (
  `brandId` int(11) NOT NULL,
  `brandName` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_brand`
--

INSERT INTO `tbl_brand` (`brandId`, `brandName`) VALUES
(1, 'BATA'),
(2, 'APEX'),
(3, 'Trendy'),
(4, 'General'),
(6, 'Season Plus'),
(7, 'Bay'),
(8, 'Asian Unity'),
(9, 'New Top Ten'),
(10, 'Pink Cats'),
(11, 'Saree House'),
(12, 'Sobaroy'),
(13, 'Glamour Three Piece'),
(14, 'Qbuy'),
(15, 'Bapoon'),
(16, 'Maisha Electronics'),
(17, 'Sejoy'),
(18, 'PRAN'),
(19, 'Golden Harvest'),
(20, 'AHM Mostafa Kamal'),
(21, 'Fire Tablet'),
(22, 'Casio'),
(23, 'Citizen'),
(24, 'Invicta'),
(25, 'Bindu'),
(26, 'River Delta Bd'),
(27, 'Dexe'),
(28, 'Akash Collection'),
(29, 'Argan Oil'),
(30, 'HP'),
(31, 'Lenovo'),
(32, 'HUAWEI'),
(33, 'Sharif Pharma'),
(34, 'Bermis'),
(35, 'Xiaomi'),
(36, 'Sensitive'),
(37, 'Hawaiian'),
(38, 'Sewha'),
(39, 'Ali Leather'),
(40, 'Vinay'),
(41, 'RTC'),
(42, 'AAA DESIGN STUDIO'),
(43, 'Juvi Fashion'),
(44, 'Kilruba'),
(45, 'Libas'),
(46, 'Kalarang Amrut'),
(47, 'Mumtaz Arts'),
(48, 'Firdous'),
(49, 'tynor'),
(50, 'Sterile'),
(51, 'Omnitest'),
(52, 'Tynor'),
(53, 'ShopUp'),
(54, 'TG');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cart`
--

CREATE TABLE `tbl_cart` (
  `cartId` int(11) NOT NULL,
  `sId` varchar(255) NOT NULL,
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `price` int(10) NOT NULL,
  `quantity` int(11) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_cart`
--

INSERT INTO `tbl_cart` (`cartId`, `sId`, `productId`, `productName`, `price`, `quantity`, `image`) VALUES
(1, '0076085034b11af00260856fbf4eef77', 1, 'Human Anatomy for BSc Nursing Students', 150, 1, 'uploads/84a3bdf8e3.jpg'),
(6, '372c4b8e985ad81b7f665592e100bdbc', 8, 'Malhar Lawn (Pakistan)', 2100, 1, 'uploads/16b67b8569.jpg'),
(3, '36aa07501c84e682bfbfc7340ba56522', 1, 'Human Anatomy for BSc Nursing Students', 150, 1, 'uploads/84a3bdf8e3.jpg'),
(4, 'd02b0c20dfe3d78be11aaf366360433f', 1, 'Human Anatomy for BSc Nursing Students', 150, 1, 'uploads/84a3bdf8e3.jpg'),
(7, '372c4b8e985ad81b7f665592e100bdbc', 1, 'Human Anatomy for BSc Nursing Students', 150, 1, 'uploads/84a3bdf8e3.jpg'),
(9, '7803c0d34d254e5c3db312996dd13c01', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/84a3bdf8e3.jpg'),
(10, '139759e1ead96f36248f88388690c6f8', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/84a3bdf8e3.jpg'),
(11, '968e6e1ab132338d3fda76ff8aef9b29', 8, 'Malhar Lawn (Pakistan)', 2300, 1, 'uploads/16b67b8569.jpg'),
(79, 'fbe4f988e8c5f54f1bd0db42b9f5223f', 24, 'Unstitched Dark Green Georgette Embroidery Work Salwar kameez ', 2200, 1, 'uploads/3e8f9a521a.jpg'),
(19, '1f1c6128981a0e1fc841253b38b039d8', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/84a3bdf8e3.jpg'),
(20, '1f1c6128981a0e1fc841253b38b039d8', 3, 'Pakistani Barish', 3200, 1, 'uploads/f311fb5000.jpg'),
(21, '6420534524d030531893f43d0b1cab59', 17, ' Regular Denim Stretchable Jeans Pants', 600, 1, 'uploads/42c347deae.jpg'),
(22, '1f8d54af33f86af3b1f103581ab607ba', 18, 'Pakistani Loan with Jorzet Urna', 2300, 1, 'uploads/01f4877622.jpg'),
(23, 'ae2664570a5bb3c58aabdedabb9f9c15', 14, 'Cotton Striped Long Sleeve T-Shirt for Men', 450, 1, 'uploads/e0f2182606.jpg'),
(24, 'ed09b4f1531734e59ceffa6bf52654bd', 15, 'Stylish semi long Panjabi', 1250, 1, 'uploads/42d4a0af37.jpg'),
(26, '41a1818e86596d88c8ad067a8d27d458', 17, ' Regular Denim Stretchable Jeans Pants', 600, 1, 'uploads/42c347deae.jpg'),
(27, '74d43130fcdddcbb90673053e635b67a', 16, 'Multicolor Cotton Short Sleeve Polo for Men', 490, 1, 'uploads/7e23f1112c.jpg'),
(28, '60d32d7134a1185b547d6b94eda057f8', 2, 'Lawn Pakistani', 1050, 1, 'uploads/f35ae6b8b8.jpg'),
(33, '682225fca1a001ebb8d324408898d74f', 29, 'Hair prem without heat hair straight cream', 1450, 1, 'uploads/a10e975dca.jpg'),
(30, '60d32d7134a1185b547d6b94eda057f8', 3, 'Pakistani Barish', 3200, 1, 'uploads/f311fb5000.jpg'),
(77, '9ed9842e4ee3e1eec0f4871e6091a565', 2, 'Lawn Pakistani', 1050, 1, 'uploads/f35ae6b8b8.jpg'),
(44, '6a796e09957d2d1a91c7dfa84efd8f04', 24, 'Unstitched Dark Green Georgette Embroidery Work Salwar kameez ', 2200, 1, 'uploads/3e8f9a521a.jpg'),
(78, 'dd43ce5cc533a3e3b64d01a932d4eb17', 2, 'Lawn Pakistani', 1050, 1, 'uploads/f35ae6b8b8.jpg'),
(64, '64ac4bd23bdd5c28632112be65fd63af', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/011120191572586780.jpg'),
(63, '06d2af60850ff0bcf96ca64a07e56b9c', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/011120191572586780.jpg'),
(80, '9c748854f92aecf1622ab28ca1526b81', 23, 'Lawn from Pakistan', 2100, 1, 'uploads/9c0dfabd19.jpg'),
(81, '9c748854f92aecf1622ab28ca1526b81', 24, 'Unstitched Dark Green Georgette Embroidery Work Salwar kameez ', 2200, 2, 'uploads/3e8f9a521a.jpg'),
(82, 'e45326ed452d7fcd273319746c5d1f5d', 15, 'Stylish semi long Panjabi', 1250, 1, 'uploads/011120191572586521.jpg'),
(85, '547444f33ba32cf9de557fae67a8bc94', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/011120191572586780.jpg'),
(84, '7d0cedc82e52a4706252bcf09e349894', 1, 'Human Anatomy for BSc Nursing Students', 155, 1, 'uploads/011120191572586780.jpg'),
(86, '57176748b00a2fe2ca7ad9210223e890', 3, 'Pakistani Barish', 3200, 1, 'uploads/f311fb5000.jpg'),
(87, '0a75a12803c6b353660072f6e89e9f1b', 2, 'Gorgeous Unstitched Lawn ', 1640, 1, 'uploads/No-code-1150--1640.jpg'),
(88, '7d0cedc82e52a4706252bcf09e349894', 36, 'MY JELLY', 420, 1, 'uploads/b9e499ed56.jpg'),
(89, '43c5bb2e3ca132402dd56d14dd9a4aff', 2, 'Gorgeous Unstitched Lawn ', 1640, 1, 'uploads/No-code-1150--1640.jpg'),
(90, 'e675c794289e1217da0f79f8eeb038a2', 24, 'Unstitched Red Embroidery Work Salwar kameez ', 954, 1, 'uploads/3204-660-954.jpg'),
(91, '6246d5b421967312ed2a706fa3bfae29', 2, 'Gorgeous Unstitched Lawn ', 1640, 1, 'uploads/No-code-1150--1640.jpg'),
(96, '0383ebdd57400ef81d98e4ff9865fbb0', 25, 'Unstitched Salwar Kameez For Women', 940, 1, 'uploads/B-204-650-940.jpg'),
(101, 'b556816b7cbc14ebbce0fa88cee02b81', 53, 'Redmi Note 8 Pro', 21000, 1, 'uploads/7e16a1180e.jpg'),
(103, 'b219bee749b4f6448bcb2fe594be7caa', 47, 'Human Anatomy for BSc Nursing Students', 170, 1, 'uploads/011120191572586827.jpg'),
(107, 'c4491876228000d9e15f113983263707', 58, 'Genuine Leather Wallet', 870, 1, 'uploads/48aeec6427.jpg'),
(106, '3e0aab91cca2eb1a992ed5682161c331', 56, 'Hi Speedy Color Cream Hair Color', 390, 1, 'uploads/d6830a6fa4.jpg'),
(108, '0042bcd9df988fc2a75178a86f9a4f39', 60, 'Semi-Stitched Cotton 3 pcs 08 - Multicolor - RTC', 1350, 1, 'uploads/ef43dbdc4b.jpg'),
(109, '0042bcd9df988fc2a75178a86f9a4f39', 62, 'Juvi Fashion Eshaal', 2350, 1, 'uploads/d64e604c28.jpg'),
(110, 'b384f7b5271bdb397d098d902fd91560', 67, 'Mumtaz Arts Kasheeda Kari ', 1550, 1, 'uploads/0a422ee09d.jpg'),
(111, 'cf0f6daacf0b1e31205b3451e46f0fe2', 32, 'USB 3.1 Pendrive 32GB-Silver', 380, 1, 'uploads/fd80008ce4.jpg'),
(112, 'be61ab2f2ae21f48e4aeec12fd93edf8', 68, 'Human Anatomy for BSc Nursing Students', 200, 1, 'uploads/290120201580290204.jpg'),
(113, 'e81006e98f60db40060f17161614fdd9', 68, 'Human Anatomy for BSc Nursing Students', 200, 1, 'uploads/290120201580290204.jpg'),
(114, '6bc5a5be936f124984e704fe535d94a3', 68, 'Human Anatomy for BSc Nursing Students', 200, 1, 'uploads/290120201580290204.jpg'),
(115, '33f41b1fdde1a3c017b961c08c1c7812', 68, 'Human Anatomy for BSc Nursing Students', 200, 1, 'uploads/290120201580290204.jpg'),
(116, '6bc5a5be936f124984e704fe535d94a3', 69, 'Firdous Exclusive Collection', 1380, 1, 'uploads/b788cfc2ee.jpg'),
(117, '0b62dc1c3d008cf69ada0b0034b88ba6', 68, 'Human Anatomy for BSc Nursing Students', 200, 1, 'uploads/290120201580290204.jpg'),
(118, '77c0dd8c905bf66600cca381031720ed', 78, 'Contoured L.S. Belt  ', 1088, 1, 'uploads/b7fe60913d.jpg'),
(119, '0322ea18787a71c10b28c1f10e99dd8e', 76, 'Wrist Brace With Thumb ', 315, 1, 'uploads/d230759f71.jpg'),
(120, 'cabce08659ee096d001e72685d872d34', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(121, '12499327d855214ce417a0b4765ee367', 68, 'Human Anatomy for BSc Nursing Students', 180, 2, 'uploads/290120201580290204.jpg'),
(122, 'ba6ed49ed485a948857f13d2c7a000ff', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(123, '41ee15ffaa991f0d430eb6c5d8d2aff3', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(124, 'a9fd6d341f2b42af3a8796a5ebb0896e', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(125, '6addb9ec84c5497d33d78b3e24c72e8a', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(126, '679311778eee9d4aa756a49592c67edd', 56, 'Hi Speedy Color Cream Hair Color', 390, 1, 'uploads/d6830a6fa4.jpg'),
(127, 'bc58ee5871489a1320fd8373347b089d', 124, 'Beef : Strip-loin ', 560, 1, 'uploads/a31f57ab33.png'),
(128, '9011b73a8ccbb0b4f4c17f55aeed4378', 124, 'Beef : Strip-loin ', 560, 3, 'uploads/a31f57ab33.png'),
(131, '1220167454c0b2b3f80c8cd6abede03e', 117, 'Fashionable Semi Long Panjabi For Men PN 003-1SMACK', 350, 1, 'uploads/bf8f962ef8.jpg'),
(132, 'ca1734d05c2c2994d6c2f36f1e23c8a7', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(133, '9a7a1cc1ae3912fd0679543912a22aa2', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(134, 'e7b98e342b9df073f2f9994c6597046c', 66, 'Vinay Fashion Kaseesh Mehfil', 2800, 1, 'uploads/483b7d04d1.jpg'),
(135, '75f532f7ac7a172bd3f953da2b0ac105', 124, 'Beef : Strip-loin ', 560, 1, 'uploads/a31f57ab33.png'),
(136, '2f4d83263a54c6f1c4287375aa8baa5b', 124, 'Beef : Strip-loin ', 560, 1, 'uploads/a31f57ab33.png'),
(137, 'd357b0d95fb67d3859a2242e3916e133', 124, 'Beef : Strip-loin ', 560, 1, 'uploads/a31f57ab33.png'),
(138, 'd357b0d95fb67d3859a2242e3916e133', 71, 'Anti-Theft Classic Mini Shoulder Bag', 999, 1, 'uploads/c961186b14.jpg'),
(139, 'd357b0d95fb67d3859a2242e3916e133', 69, 'Firdous Exclusive Collection', 1380, 1, 'uploads/b788cfc2ee.jpg'),
(140, '169477928de6285069362ec3b0a33d47', 81, 'Gardenia PDL', 1200, 1, 'uploads/6701efa0d5.jpg'),
(141, 'd5d9cce4c580105631102a53ab852b41', 68, 'Human Anatomy for BSc Nursing Students', 180, 1, 'uploads/290120201580290204.jpg'),
(142, 'b6ceef7d079a73e6ed63508b4ff9ed5b', 124, 'Beef : Strip-loin ', 560, 1, 'uploads/a31f57ab33.png');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `catId` int(11) NOT NULL,
  `catName` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`catId`, `catName`) VALUES
(19, 'Food'),
(24, 'Books'),
(7, 'Jewellery'),
(8, 'Mens Fashion'),
(28, 'Womens Fashion'),
(15, 'Guitar'),
(17, 'Electronics'),
(18, 'Medicine and Health Care'),
(22, 'Home and Lifestyle'),
(30, 'Health and Beauty'),
(25, 'Amazon'),
(26, 'Shirts'),
(31, 'Health &amp; Beauty'),
(12, 'Watch'),
(33, 'Medical Accessories'),
(34, 'Smart Phone'),
(35, 'Leather Products'),
(36, ''),
(37, 'Anti-Theft Bags'),
(38, 'Food');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_compare`
--

CREATE TABLE `tbl_compare` (
  `id` int(11) NOT NULL,
  `cmrId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `price` float(10,2) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_compare`
--

INSERT INTO `tbl_compare` (`id`, `cmrId`, `productId`, `productName`, `price`, `image`) VALUES
(4, 0, 24, 'Unstitched Dark Green Georgette Embroidery Work Salwar kameez ', 2200.00, 'uploads/3e8f9a521a.jpg'),
(3, 0, 2, 'Lawn Pakistani', 1050.00, 'uploads/f35ae6b8b8.jpg'),
(6, 7, 15, 'Stylish semi long Panjabi', 1250.00, 'uploads/011120191572586521.jpg'),
(7, 5, 1, 'Human Anatomy for BSc Nursing Students', 155.00, 'uploads/011120191572586780.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_customer`
--

CREATE TABLE `tbl_customer` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(100) NOT NULL,
  `country` varchar(100) NOT NULL,
  `zip` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `pass` varchar(300) NOT NULL,
  `mk` varchar(30) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_customer`
--

INSERT INTO `tbl_customer` (`id`, `name`, `address`, `city`, `country`, `zip`, `phone`, `email`, `pass`, `mk`) VALUES
(3, 'Reez Raiyan', '114/116 Mazar Road', 'Dhaka', 'Bangladesh', '1216', '01632327672', 'reez@y.com', '*7B844B41A3799185EBF33B603FA8C632E65CA3EF', 'r'),
(4, 'R', 'Mazar Road, Mirpur-1, Dhaka', 'Dhaka', 'Bangladesh', '1230', 'Rahman', 'reeraiyan@gmail.com', '*5CF5A137D772FB7F068616FC1A872B5FB911F102', 'r'),
(5, 'Dr AHM Mostafa Kamal', '53/E Azimpur Govt Colony', 'Dhaka', 'Bangladesh', '1205', '01718133080', 'abuhmmk@yahoo.com', '*A8F72D48C437B72A336C85D4591EA7057343290F', 'abu321'),
(15, 'Zulfikar Ali', 'Mohsin villa, cholontika housing,Shah ali baghdatis, mirpur 1,dhaka', 'Dhaka', 'Bangladesh', '1216', '01729320374', 'Julfikarsohag2000@gmail.com', '*8B3CF0AF640A16A9BF2764553385F8D77C708BA7', 'julfikar1999'),
(7, 'Nahid Sultana', '312/4/H, Lalkuthi First Colony, Shapla Housing 4th Floor, Mirpur-1, Dhaka-1216', 'Dhaka', 'Bangladesh', '1216', '01632327673', 'nahidsultanarr@gmail.com', '*7B844B41A3799185EBF33B603FA8C632E65CA3EF', 'r'),
(16, 'Md. Shofi Ahmed', '312/4/H, Lalkuthi First Colony, Shapla Housing 4th Floor, Mirpur-1, Dhaka-1216', 'Dhaka', 'Bangladesh', '1216', '01632327672', 'masud_al@yahoo.com', '*7B844B41A3799185EBF33B603FA8C632E65CA3EF', 'r'),
(12, 'Shaon Chakraborty', 'Course: BSc Nursing\r\nYear: 1st\r\nRoll: 22\r\nRoom Number: b2\r\nHostel Name:Barisal Nursing College Boys Hostel ', 'Barishal', 'Bangladesh', '123456', '01877610039', 'shaoncb09@gmail.com', '*C028D57A35259BC0A48B7D81730A99A6EBEBB3D1', 'Sho999cbran'),
(17, 'Nazrul Islam', '23/E,1st colony Lalkuthi, Mirpur 1', 'Dhaka ', 'Bangladesh', '1216', '01675171614', 'mdnik.bd@gmail.com', '*831957677DF3B91F902AAFCB6668EB1F8505C92D', 'sumonnik'),
(18, 'Kristian Murray', '6173 Rebecca Route', 'Brayanside', 'Bangladesh', '91789-6809', '1-627-814-8180', 'olena.iesina@gmail.com', '*39BC84BBE390373381FB2EBA22470E0781131AFB', 'dVAAKnHZ2vozc5h'),
(19, 'Sayeed', '4/27, zoo road, mirpur-1', 'dhaka', 'Bangladesh', '1216', '01850543585', 'alamfahad@yahoo.com', '*BE8952C4CD2ACFF9B61DBD45ADB710F765696241', 'sayeed'),
(20, 'Viviane Becker', '38474 Effertz Heights', 'Leschtown', 'Bangladesh', '15806', '388.573.7048', 'info@bulkweedinbox.com', '*183C61C5C137A54ED740A962430DA0AA0466316C', 'gn2Gfg4sxbPzAma'),
(21, 'Mr. Vivian Wintheiser', '9625 Konopelski Overpass', 'Port Asa', 'Bangladesh', '76785-6741', '(233) 060-1493', 'bellmoreelectricinc@gmail.com', '*FC9CE3F129F5B83BCAE7478795013E142A9D1744', 'mdtWSsq9kFY4jSy'),
(22, 'Mrs. Kareem Gutkowski', '3894 Cordie Crossroad', 'North Lamarland', 'Bangladesh', '21682-4373', '501.700.2720', 'goldenarrow@libero.it', '*B7AF52DACDFC6C0AB0785A7AE035AC63A48E955D', 'YiuHxWFc9LPOGJB'),
(23, 'Giovani Cole', '3134 Feil Junctions', 'Port Beaulahshire', 'Bangladesh', '81891-3850', '1-287-821-2239', 'g.berkowitz@yahoo.com', '*A270C0504F54AA5B0CABDC324751A598EAC2D38D', 'R8miZJRTZSFwzDT'),
(24, 'Marianne Kassulke', '64000 Magdalen Garden', 'North Suzanneland', 'Bangladesh', '94872', '1-709-586-0651 x26662', 'raskinlipper@aol.com', '*976E05A0A8DBD660B5C0508A8E3C2F70863F6469', 'A5mFKibcDWYTl53'),
(25, 'Mose Reichert Jr.', '41717 Trinity Creek', 'Kearaberg', 'Bangladesh', '96562', '(267) 536-1750', 'heal.rebecca@yahoo.com', '*B3F61AB31178FF76EA3E7D4AE82442B9E9720E1C', 'kapuoINKaEwnEmW'),
(26, 'Macy Klocko', '9909 Willms Ports', 'Bradenport', 'Bangladesh', '82804-7551', '(308) 274-0404 x030', 'mthrtnk@aol.com', '*AF8FB20D1F689457033AD70363632C000C8DD788', '2dMXnToGe74pxhz'),
(27, 'Kory Bartell', '852 Gerry Curve', 'New Amelia', 'Bangladesh', '89622', '(124) 130-2136 x68487', 'roberto.polato@email.it', '*3DAD77C3A34C8184E88DD9E7972BCF46817E6593', '4yqyJgzj4NY_EYu'),
(28, 'Sam Farrell Sr.', '97022 Kshlerin Mountain', 'Pfefferview', 'Bangladesh', '26122-8735', '(108) 600-3483', 'chuckczh@gmail.com', '*5FA110FE66BA13ABFB859B1D4FB6F12B8E5949A6', 'Et6CzJCVNnKUBNq'),
(29, 'Bertrand Pollich', '779 Elvis Glens', 'Abbieside', 'Bangladesh', '02222', '(348) 821-1373 x7934', 'joepacut@gmail.com', '*4FFA291AFB6EC4F8D1E0BA54953A762A58661D2B', 'YFkrfOsV3Eq1ADF'),
(30, 'Vanessa Kunde', '04171 Kuvalis Forges', 'Port Hubert', 'Bangladesh', '04482', '(100) 650-8877 x045', 'dhgluxy@gmail.com', '*5423BB1BD04E99F55C20BE394514974D8956E308', 'ojqtEtY5FUPagTo'),
(31, 'Sim Fay Jr.', '7350 Gleichner Fords', 'South Domenickview', 'Bangladesh', '56006', '184.697.8924', 'saminov78@yahoo.com', '*4C51E1C06681963CE5864020E6584FE80B68A4FB', 'AWWZHjB4JxAurIW'),
(32, 'Joanie Torp', '667 Thompson Cape', 'East Josue', 'Bangladesh', '29827', '(567) 758-6573 x1561', 'support@functionalfp.com', '*A3299E453B5AF13E8016F1AE089F2F4F516BCEF4', 'AZGE9PQUJm1dFQU'),
(33, 'John Karim', 'Shams Dream, House 50a, road 6/A, Sector 5, Dolipara', 'Uttara', 'Bangladesh', '1230', '01794235901', 'john', '*4E93DA8C8831EB0A4E5C6C756B4034E65F668CC1', 'karim'),
(34, 'John Karim', 'Shams Dream, House 50a, road 6/A, Sector 5, Dolipara', 'Uttara', 'Bangladesh', '1230', '01794235901', 'rk@pos.com', '*5182007CD3BFD7DA8E0F39E60FD9AA468853726B', 'rk@pos.com'),
(35, 'Andrew VonRueden', '35344 Grant Mountains', 'Lake Agnes', 'Bangladesh', '08685-5046', '182.369.2406 x27320', 'kong@elkhart.k12.in.us', '*D2D26B43243167EF7F5537959705083A7036B717', 'rcxEtd0iO48kK5W'),
(36, 'Devyn Ledner', '66599 Vincenzo Hollow', 'Sylvanport', 'Bangladesh', '75799', '14128575599', 'cbuchanan10@hotmail.co.uk', '*49A56F72DDB697FF8167B1E25CDFA1FA45D4625C', 'CWXy9V6jxHbbYMd'),
(37, 'Mabel Carroll', '180 Rosina Springs', 'North Caryport', 'Bangladesh', '28334', '11340217118', 'lilluc1998@gmail.com', '*0AEFAA087DC1DC86991FEAF54F4B806134ABF224', 'vxi96cPvjtjGchF'),
(38, 'Lewis Greenholt I', '4031 Kiel Gateway', 'East Vaughn', 'Bangladesh', '44850-8542', '19120306635', 'amaxsween@yahoo.com', '*6A3DF038B535534D3D19890B2561F08284BFA2BC', 'bAh4m9ur7Ipw4YQ'),
(39, 'Jannatul', 'Satirpara  ', 'Narsingdi ', 'Bangladesh', '1600', '01624180787', 'Jannatulnesa786@gmail ', '*D65798AAC0E5C6DF3F320F8A30E026E7EBD73A95', 'password1234'),
(40, 'Rhianna Willms', '095 Maegan Springs', 'Mohrfurt', 'Bangladesh', '03633', '15174447484', 'juliusmarv@gmail.com', '*35DEBA6C8CCB8ECB3A6D81BE202A43D51C90E854', 'uuP0_9fqq9P3QC3'),
(41, 'Gerson Batz', '2397 Marcelle Junction', 'Bartonfurt', 'Bangladesh', '87186-9153', '18568204854', 'accounting@jaffagroup.com', '*9EC55881A2F1E7BE455D40E05F6267A95F4094C4', '9QeVtM7WqIV8_xg'),
(42, 'Darrell Kuhlman DDS', '258 Jo Key', 'Stehrview', 'Bangladesh', '13223-2497', '17059020461', 'kennethcobin0@gmail.com', '*28E0277B4EDD41AF249CD2A204237DF501198038', 'b_3UUSYsxRYIJzv'),
(43, 'Felicita Klein', '597 Raymond Gardens', 'Dorothyburgh', 'Bangladesh', '19085', '18071415829', 'dundas.adeline@hotmail.com', '*5FC65DB7C7F8A8551429737E7E177BE4995C0FBD', '5qbhImpQlllTM4R'),
(44, 'Ms. Jeremy Trantow', '0815 Jeramy Vista', 'Port Narcisochester', 'Bangladesh', '17030', '14280798722', 'rrmachinerymoving@gmail.com', '*0C7E54F2337BECE87287C7EE2D5BC0F8E0B8A77D', 'wVv8BmBwCWtP5hH'),
(45, 'Alverta Rempel', '666 Berge Pike', 'Autumnfort', 'Bangladesh', '24816', '18683522963', 'erikareser@aol.com', '*73726A217514C85779122E75E75DCAFC2C4E9ED0', 'N2uiILpQ1t0gS4A'),
(46, 'Verda Rippin DDS', '9998 Cierra Heights', 'McLaughlinmouth', 'Bangladesh', '42540', '15998386108', 'erkfam@comcast.net', '*DC563BC1C3875237207BEC99DCE11476F58BBF4F', 'qeAGE57E2fGK0LL');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_diag`
--

CREATE TABLE `tbl_diag` (
  `id` int(11) NOT NULL,
  `dtest` varchar(120) NOT NULL,
  `ip` varchar(100) NOT NULL,
  `flag` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_diag`
--

INSERT INTO `tbl_diag` (`id`, `dtest`, `ip`, `flag`) VALUES
(1, 'CBC', '', ''),
(2, 'Blood Sugar- Fasting, 2HABF', '', ''),
(3, 'S. Total Lipid Profile', '', ''),
(4, 'S.Creatinine', '', ''),
(5, 'SGPT', '', ''),
(6, 'S. Bilirubin\r\n', '', ''),
(7, 'CxR', '', ''),
(8, 'Urine R/M/E', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_dose`
--

CREATE TABLE `tbl_dose` (
  `id` int(11) NOT NULL,
  `descr` varchar(120) NOT NULL,
  `ip` varchar(100) NOT NULL,
  `flag` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_dose`
--

INSERT INTO `tbl_dose` (`id`, `descr`, `ip`, `flag`) VALUES
(1, 'Once daily, before meal- 15 days', '', ''),
(2, ' 7 days', '', ''),
(3, 'Once daily, at bed time-15 days', '', ''),
(4, 'Thrice daily, after meal, if fever/pain', '', ''),
(5, 'Once daily, after meal , Till next review', '', ''),
(6, 'Once daily, after launch, Till next review', '', ''),
(7, 'Twice daily, after meal- 7 days', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_drug`
--

CREATE TABLE `tbl_drug` (
  `d_id` int(11) NOT NULL,
  `d_name` varchar(100) NOT NULL,
  `d_group` varchar(100) NOT NULL,
  `d_date` date NOT NULL,
  `d_ip` varchar(100) NOT NULL,
  `flag` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_drug`
--

INSERT INTO `tbl_drug` (`d_id`, `d_name`, `d_group`, `d_date`, `d_ip`, `flag`) VALUES
(1, 'Acedone-Z Tab.\r', '', '2019-07-26', '', ''),
(2, 'Acedone-Z Susp.\r', '', '2019-07-26', '', ''),
(3, 'Acedone-Z Plus Susp.\r', '', '2019-07-26', '', ''),
(4, 'AlgexTab.\r', '', '2019-07-26', '', ''),
(5, 'Algex Susp.\r', '', '2019-07-26', '', ''),
(6, 'Alucil-S Tab.\r', '', '2019-07-26', '', ''),
(7, 'Alucil-S Susp.\r', '', '2019-07-26', '', ''),
(8, 'Ancidplus (DS) Susp.\r', '', '2019-07-26', '', ''),
(9, 'Antacid Max Tab.\r', '', '2019-07-26', '', ''),
(10, 'Antameal Tab.\r', '', '2019-07-26', '', ''),
(11, 'Antanil Tab.\r', '', '2019-07-26', '', ''),
(12, 'Antanil Susp.\r', '', '2019-07-26', '', ''),
(13, 'Antanil Plus Tab\r', '', '2019-07-26', '', ''),
(14, 'Antanil Plus Susp.\r', '', '2019-07-26', '', ''),
(15, 'Apcocid Tab.\r', '', '2019-07-26', '', ''),
(16, 'Apedrox Susp.\r', '', '2019-07-26', '', ''),
(17, 'Avlocid Tab.\r', '', '2019-07-26', '', ''),
(18, 'Avlocid Liq\r', '', '2019-07-26', '', ''),
(19, 'Avlocid MS Tab.\r', '', '2019-07-26', '', ''),
(20, 'Avlocid MS Susp.\r', '', '2019-07-26', '', ''),
(21, 'Avlocid Plus Tab.\r', '', '2019-07-26', '', ''),
(22, 'Avlocid Plus Susp.\r', '', '2019-07-26', '', ''),
(23, 'Biocid Tab.\r', '', '2019-07-26', '', ''),
(24, 'Biocid MS Susp.\r', '', '2019-07-26', '', ''),
(25, 'Biocid Plus Tab.\r', '', '2019-07-26', '', ''),
(26, 'Biocid Plus Susp.\r', '', '2019-07-26', '', ''),
(27, 'Cytocid Susp.\r', '', '2019-07-26', '', ''),
(28, 'Digecid Plus Chew. Tab.\r', '', '2019-07-26', '', ''),
(29, 'Digecid Plus Susp.\r', '', '2019-07-26', '', ''),
(30, 'Droxigel Plus Tab.\r', '', '2019-07-26', '', ''),
(31, 'Droxigel-S Susp.\r', '', '2019-07-26', '', ''),
(32, 'Droxigel-Plus Susp.\r', '', '2019-07-26', '', ''),
(33, 'Duomeal Tab.\r', '', '2019-07-26', '', ''),
(34, 'Duomeal Susp.\r', '', '2019-07-26', '', ''),
(35, 'Entacyd Tab.\r', '', '2019-07-26', '', ''),
(36, 'Entacyd Susp.\r', '', '2019-07-26', '', ''),
(37, 'Entacyd Plus Tab.\r', '', '2019-07-26', '', ''),
(38, 'Entacyd Plus Susp.\r', '', '2019-07-26', '', ''),
(39, 'Epazel Plus Susp.\r', '', '2019-07-26', '', ''),
(40, 'Flatameal-DS Susp.\r', '', '2019-07-26', '', ''),
(41, 'Freecid Plus Susp.\r', '', '2019-07-26', '', ''),
(42, 'G-Antacid Tab.\r', '', '2019-07-26', '', ''),
(43, 'G-Antacid Susp.\r', '', '2019-07-26', '', ''),
(44, 'G-Antacid MH Tab.\r', '', '2019-07-26', '', ''),
(45, 'Gastid Chew. Tab. \r', '', '2019-07-26', '', ''),
(46, 'Gastid Susp.\r', '', '2019-07-26', '', ''),
(47, 'HydrocidSusp.\r', '', '2019-07-26', '', ''),
(48, 'Jpdrox Tab.\r', '', '2019-07-26', '', ''),
(49, 'Jpdrox-S Tab.\r', '', '2019-07-26', '', ''),
(50, 'Jpdrox Susp.\r', '', '2019-07-26', '', ''),
(51, 'Kdrox Plus Tab.\r', '', '2019-07-26', '', ''),
(52, 'Lactameal Tab.\r', '', '2019-07-26', '', ''),
(53, 'Lactameal Susp.\r', '', '2019-07-26', '', ''),
(54, 'Magacil Susp.\r', '', '2019-07-26', '', ''),
(55, 'Magacil Plus Susp.\r', '', '2019-07-26', '', ''),
(56, 'Magadrox Plus Tab.\r', '', '2019-07-26', '', ''),
(57, 'Magadrox Plus Susp.\r', '', '2019-07-26', '', ''),
(58, 'Magalrat Plus Tab.\r', '', '2019-07-26', '', ''),
(59, 'Magalrat Plus Susp.\r', '', '2019-07-26', '', ''),
(60, 'Maganta Plus Tab.\r', '', '2019-07-26', '', ''),
(61, 'Magaplus Susp.\r', '', '2019-07-26', '', ''),
(62, 'Magaplus-X Susp.\r', '', '2019-07-26', '', ''),
(63, 'Magnogel Tab.\r', '', '2019-07-26', '', ''),
(64, 'Magnogel Susp.\r', '', '2019-07-26', '', ''),
(65, 'Marlox Tab.\r', '', '2019-07-26', '', ''),
(66, 'Marlox Plus Tab.\r', '', '2019-07-26', '', ''),
(67, 'Marlox Plus Susp.\r', '', '2019-07-26', '', ''),
(68, 'Megasim Susp.\r', '', '2019-07-26', '', ''),
(69, 'Mucogel Susp.\r', '', '2019-07-26', '', ''),
(70, 'Neutral-S Susp.\r', '', '2019-07-26', '', ''),
(71, 'Nilcid Susp.\r', '', '2019-07-26', '', ''),
(72, 'Nocid Tab.\r', '', '2019-07-26', '', ''),
(73, 'Nocid Plus Tab.\r', '', '2019-07-26', '', ''),
(74, 'Nocid-N Susp.\r', '', '2019-07-26', '', ''),
(75, 'Nocid Plus Susp.\r', '', '2019-07-26', '', ''),
(76, 'Novelta Chew. Tab.\r', '', '2019-07-26', '', ''),
(77, 'Novelta Susp.\r', '', '2019-07-26', '', ''),
(78, 'Oxecone Tab.\r', '', '2019-07-26', '', ''),
(79, 'Oxecone -M Tab.\r', '', '2019-07-26', '', ''),
(80, 'Oxecone S Tab.\r', '', '2019-07-26', '', ''),
(81, 'Oxecone Susp.\r', '', '2019-07-26', '', ''),
(82, 'Oxecone M Susp.\r', '', '2019-07-26', '', ''),
(83, 'Oxecone MS Chew. Tab.\r', '', '2019-07-26', '', ''),
(84, 'Oxecone MS Susp.\r', '', '2019-07-26', '', ''),
(85, 'Oxecone S Susp.\r', '', '2019-07-26', '', ''),
(86, 'Peptacid Tab.\r', '', '2019-07-26', '', ''),
(87, 'Peptacid Susp.\r', '', '2019-07-26', '', ''),
(88, 'Stomacid Tab.\r', '', '2019-07-26', '', ''),
(89, 'Stomacid susp.\r', '', '2019-07-26', '', ''),
(90, 'Sugel Tab.\r', '', '2019-07-26', '', ''),
(91, 'Sugel susp.\r', '', '2019-07-26', '', ''),
(92, 'Xcid Chew. Tab.\r', '', '2019-07-26', '', ''),
(93, 'Adecine Tab 500mg\r', '', '2019-07-29', '', ''),
(94, 'Amiflox Tab 250mg\r', '', '2019-07-29', '', ''),
(95, 'Amiflox Tab 750mg\r', '', '2019-07-29', '', ''),
(96, 'Amiflox Tab 500mg\r', '', '2019-07-29', '', ''),
(97, 'Amiflox DS Tab 250mg/5ml\r', '', '2019-07-29', '', ''),
(98, 'Anicipro Tab 250mg\r', '', '2019-07-29', '', ''),
(99, 'Anicipro Tab 500mg\r', '', '2019-07-29', '', ''),
(100, 'Anicipro Tab 750mg\r', '', '2019-07-29', '', ''),
(101, 'Angyr Tab 500mg\r', '', '2019-07-29', '', ''),
(102, 'Angyr Tab 250mg\r', '', '2019-07-29', '', ''),
(103, 'Aprocin Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(104, 'Aprocin Tab 500mg\r', '', '2019-07-29', '', ''),
(105, 'Aprocin Powder 125mg/5ml\r', '', '2019-07-29', '', ''),
(106, 'Aprocin Tab 750mg\r', '', '2019-07-29', '', ''),
(107, 'Aprocin IV Infusion 200mg/100ml\r', '', '2019-07-29', '', ''),
(108, 'Bactiflox Tab 500mg\r', '', '2019-07-29', '', ''),
(109, 'Bactiflox Tab 250mg\r', '', '2019-07-29', '', ''),
(110, 'Bactin Tab 250mg\r', '', '2019-07-29', '', ''),
(111, 'Bactin Tab 500mg\r', '', '2019-07-29', '', ''),
(112, 'Bactin Tab 750mg\r', '', '2019-07-29', '', ''),
(113, 'Benprox Syrup 250mg/5ml\r', '', '2019-07-29', '', ''),
(114, 'Benprox Tab 500mg\r', '', '2019-07-29', '', ''),
(115, 'Benprox Tab 750mg\r', '', '2019-07-29', '', ''),
(116, 'Beuflox Suspension 125mg\r', '', '2019-07-29', '', ''),
(117, 'Beuflox Tab 250mg\r', '', '2019-07-29', '', ''),
(118, 'Beuflox Tab 500mg\r', '', '2019-07-29', '', ''),
(119, 'Beuflox Tab 750mg\r', '', '2019-07-29', '', ''),
(120, 'C-Flox Tab 500mg\r', '', '2019-07-29', '', ''),
(121, 'Ceprocon Tab 500mg\r', '', '2019-07-29', '', ''),
(122, 'Ceprocon Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(123, 'Cero Tab 500mg\r', '', '2019-07-29', '', ''),
(124, 'Cibact Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(125, 'Cibact Tab 500mg\r', '', '2019-07-29', '', ''),
(126, 'Ciflocin Tab 500mg\r', '', '2019-07-29', '', ''),
(127, 'Ciflox Tab 500mg\r', '', '2019-07-29', '', ''),
(128, 'Cilocin Tab 500mg\r', '', '2019-07-29', '', ''),
(129, 'Cilocin DS 250mg\r', '', '2019-07-29', '', ''),
(130, 'Cilocin XR Suspension 250mg\r', '', '2019-07-29', '', ''),
(131, 'Cip Tab 500mg\r', '', '2019-07-29', '', ''),
(132, 'Cip Tab 750mg\r', '', '2019-07-29', '', ''),
(133, 'Cipcin Eye Drop 300mg/100ml\r', '', '2019-07-29', '', ''),
(134, 'Cipcin Suspension 250mg/5ml\r', '', '2019-07-29', '', ''),
(135, 'Cipcin Tab 250mg\r', '', '2019-07-29', '', ''),
(136, 'Cipcin Tab 500mg\r', '', '2019-07-29', '', ''),
(137, 'Cipcin Tab 750mg\r', '', '2019-07-29', '', ''),
(138, 'Cipcin IV infusion 200mg/100ml\r', '', '2019-07-29', '', ''),
(139, 'Ciplon IV Infusion 200mg/100m\r', '', '2019-07-29', '', ''),
(140, 'Ciplon tab 500mg\r', '', '2019-07-29', '', ''),
(141, 'Ciplon tab 250mg\r', '', '2019-07-29', '', ''),
(142, 'Ciploxin Tab 250mg\r', '', '2019-07-29', '', ''),
(143, 'Ciploxin Tab 500mg\r', '', '2019-07-29', '', ''),
(144, 'Ciploxia-500 Tab 500mg\r', '', '2019-07-29', '', ''),
(145, ' Ciploxia-500 Suspension 250mg\r', '', '2019-07-29', '', ''),
(146, 'Ciprin Tab 500mg\r', '', '2019-07-29', '', ''),
(147, 'Ciprin Sus. 250mg\r', '', '2019-07-29', '', ''),
(148, 'Cipro Tab 500mg\r', '', '2019-07-29', '', ''),
(149, 'Cipro A Tab 250mg\r', '', '2019-07-29', '', ''),
(150, 'Cipro A Tab 500mg\r', '', '2019-07-29', '', ''),
(151, 'Cipro A Tab 750mg\r', '', '2019-07-29', '', ''),
(152, 'Cipro A Power 250mg/5ml\r', '', '2019-07-29', '', ''),
(153, 'Cipro A IV Infusion 200mg/100ml\r', '', '2019-07-29', '', ''),
(154, 'Cipro B Tab 500mg\r', '', '2019-07-29', '', ''),
(155, 'Cipro C Tab 500mg\r', '', '2019-07-29', '', ''),
(156, 'Cipro-I Sus. 250mg\r', '', '2019-07-29', '', ''),
(157, 'Cipro-I Tab. 750mg\r', '', '2019-07-29', '', ''),
(158, 'Cipraid-500 tab. 500mg\r', '', '2019-07-29', '', ''),
(159, 'Ciprobey Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(160, 'Ciprobey 500 Tab 500mg\r', '', '2019-07-29', '', ''),
(161, 'Ciprocap Sus. 250mg\r', '', '2019-07-29', '', ''),
(162, 'Ciprocap Sus. 500mg\r', '', '2019-07-29', '', ''),
(163, 'Ciprocin Tab. 250mg\r', '', '2019-07-29', '', ''),
(164, 'Ciprocin Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(165, 'Ciprocin Tab. 500mg\r', '', '2019-07-29', '', ''),
(166, 'Ciprocin Tab. 750mg\r', '', '2019-07-29', '', ''),
(167, 'Ciprocin IV Infusion 200mg/100ml\r', '', '2019-07-29', '', ''),
(168, 'Ciprodyl Tab. 500mg\r', '', '2019-07-29', '', ''),
(169, 'Ciprofloxacin Tab. 250mg\r', '', '2019-07-29', '', ''),
(170, 'Ciprofloxacin Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(171, 'Ciprogen 500 Tab. 500mg\r', '', '2019-07-29', '', ''),
(172, 'Ciproguard Tab 500mg\r', '', '2019-07-29', '', ''),
(173, 'Ciproguard Tab igm\r', '', '2019-07-29', '', ''),
(174, 'Ciprol Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(175, 'Ciprol Tab. 500mg\r', '', '2019-07-29', '', ''),
(176, 'Ciprolyn Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(177, 'Ciprolyn Tab. 250mg\r', '', '2019-07-29', '', ''),
(178, 'Ciprolyn Tab. 500mg\r', '', '2019-07-29', '', ''),
(179, 'Ciprom Tab. 250mg\r', '', '2019-07-29', '', ''),
(180, 'Ciprom Tab. 500mg\r', '', '2019-07-29', '', ''),
(181, 'Ciprom DS Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(182, 'Cipromet Tab. 250mg\r', '', '2019-07-29', '', ''),
(183, 'Cipromet Tab. 500mg\r', '', '2019-07-29', '', ''),
(184, 'Cipron Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(185, 'Cipron Tab 500mg\r', '', '2019-07-29', '', ''),
(186, 'Cipronaaf Tab. 500mg\r', '', '2019-07-29', '', ''),
(187, 'Cipronil Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(188, 'Cipronil Tab. 500mg\r', '', '2019-07-29', '', ''),
(189, 'Cipronil Tab. 750mg\r', '', '2019-07-29', '', ''),
(190, 'Cipronor Oral sus. 250mg/5ml\r', '', '2019-07-29', '', ''),
(191, 'Cipronor Tab. 500mg\r', '', '2019-07-29', '', ''),
(192, 'Ciproquin Tab. 500\r', '', '2019-07-29', '', ''),
(193, 'Ciprotec Powder 250mg/5ml\r', '', '2019-07-29', '', ''),
(194, 'Ciprotec Tab. 500mg\r', '', '2019-07-29', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_dr_profile`
--

CREATE TABLE `tbl_dr_profile` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `edu` varchar(200) NOT NULL,
  `caddress` varchar(200) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `mobile` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date` date NOT NULL,
  `ip` varchar(100) NOT NULL,
  `image` varchar(200) NOT NULL,
  `did` varchar(100) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `user` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_dr_profile`
--

INSERT INTO `tbl_dr_profile` (`id`, `name`, `edu`, `caddress`, `phone`, `mobile`, `email`, `date`, `ip`, `image`, `did`, `specialization`, `user`) VALUES
(2, 'Dr. Kumar Sangakara', 'MBBS', 'Mirpur Tolarbag, Dhaka-1216', '988XXXX', '01727XXXXXX', 'san@gmail.com', '2019-07-21', '', '', '1214563', 'Specialized in Medicine', 'reez'),
(3, 'Dr. AHM Mostafa Kamal', 'MBBS, MPhil(Anatomy)', 'Azimpur Govt. Colony<br>Azimpur, Dhaka-1205', '988XXXX', '01718133080', 'info@ahmmostafakamal.com', '2019-07-21', '', '', 'A-29142', 'Specialized in Anatomy', 'kamal');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_order`
--

CREATE TABLE `tbl_order` (
  `id` int(11) NOT NULL,
  `cmrId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` float NOT NULL,
  `image` varchar(255) NOT NULL,
  `dt` datetime NOT NULL DEFAULT current_timestamp(),
  `status` int(11) NOT NULL DEFAULT 0,
  `cusName` varchar(100) DEFAULT NULL,
  `bankAC` varchar(20) DEFAULT NULL,
  `cvv` varchar(20) DEFAULT NULL,
  `exp_date` varchar(20) DEFAULT NULL,
  `bank_info` varchar(50) DEFAULT NULL,
  `flag` varchar(20) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_order`
--

INSERT INTO `tbl_order` (`id`, `cmrId`, `productId`, `productName`, `quantity`, `price`, `image`, `dt`, `status`, `cusName`, `bankAC`, `cvv`, `exp_date`, `bank_info`, `flag`) VALUES
(25, 17, 47, 'Human Anatomy for BSc Nursing Students', 1, 155, 'uploads/011120191572586827.jpg', '2019-12-23 07:08:01', 0, '', '', '', '', NULL, 'on'),
(26, 7, 53, 'Redmi Note 8 Pro', 1, 21000, 'uploads/7e16a1180e.jpg', '2020-01-14 22:57:52', 0, '', '', '', '', NULL, 'on'),
(23, 15, 3, 'Unstitched Lawn', 1, 940, 'uploads/P-204-650-940.jpg', '2019-12-05 12:31:30', 1, '', '', '', '', NULL, 'on'),
(27, 5, 56, 'Hi Speedy Color Cream Hair Color', 1, 390, 'uploads/d6830a6fa4.jpg', '2020-01-26 02:54:40', 0, '', '', '', '', NULL, 'on'),
(28, 5, 55, 'Hawaiian Soft Toothbrush with Environmental Protection(3 pcs)', 1, 180, 'uploads/d129dde46d.jpg', '2020-01-26 02:54:40', 1, '', '', '', '', NULL, 'on'),
(30, 7, 124, 'Beef : Strip-loin ', 3, 1680, 'uploads/a31f57ab33.png', '2020-04-28 04:37:46', 0, '', '', '', '', NULL, 'on');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_patient`
--

CREATE TABLE `tbl_patient` (
  `p_id` int(11) UNSIGNED NOT NULL,
  `p_name` varchar(100) NOT NULL,
  `p_sex` varchar(6) NOT NULL,
  `p_age` varchar(10) NOT NULL,
  `p_phone` varchar(50) NOT NULL,
  `p_email` varchar(100) NOT NULL,
  `p_address` varchar(120) NOT NULL,
  `p_weight` varchar(20) NOT NULL,
  `p_date` date NOT NULL,
  `p_ip` varchar(100) NOT NULL,
  `p_pid` varchar(20) NOT NULL,
  `p_bp` varchar(50) NOT NULL,
  `p_image` varchar(250) NOT NULL,
  `p_type` varchar(5) NOT NULL,
  `p_height` varchar(20) NOT NULL,
  `past_history` varchar(100) NOT NULL,
  `drug_history_1` varchar(100) NOT NULL,
  `drug_history_2` varchar(100) DEFAULT NULL,
  `drug_history_3` varchar(100) DEFAULT NULL,
  `type_1` varchar(20) NOT NULL,
  `allergy` varchar(150) DEFAULT NULL,
  `pulse` varchar(100) DEFAULT NULL,
  `temperature` varchar(50) DEFAULT NULL,
  `heart` varchar(100) DEFAULT NULL,
  `lung` varchar(100) DEFAULT NULL,
  `pae` varchar(150) DEFAULT NULL,
  `user` varchar(50) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_patient`
--

INSERT INTO `tbl_patient` (`p_id`, `p_name`, `p_sex`, `p_age`, `p_phone`, `p_email`, `p_address`, `p_weight`, `p_date`, `p_ip`, `p_pid`, `p_bp`, `p_image`, `p_type`, `p_height`, `past_history`, `drug_history_1`, `drug_history_2`, `drug_history_3`, `type_1`, `allergy`, `pulse`, `temperature`, `heart`, `lung`, `pae`, `user`) VALUES
(14, 'Abu Hena', 'Male', '35', '01757XXXXXX', 'x@xeon.com', '114/116 Mirpur Mazar Road, Mirpur, Dhaka-1216', '65', '2019-07-21', '182.48.84.194', '2107201953', '130/100', 'uploads/6aa8b77606.jpg', 'NEW', '5f10i', 'Headche', 'Napa', '', '', 'Smoker', 'Allergy', 'pulse rate', '98', NULL, NULL, NULL, 'reez'),
(15, 'Mr.X', 'Male', '28yr', '321', 'abu@yahoo.com', 'Azimpur, Dhaka', '67 kg', '2019-07-21', '103.220.205.71', '2107201962', '120/80 mm of Hg', 'uploads/c5ea187cfc.gif', 'NEW', '5 ft 9 inch', 'PUD, HTN', 'Amlopin 5 mg', '', '', 'Smoker', 'NA', '78', '98', NULL, NULL, NULL, 'reez'),
(16, 'Mr z', 'Male', '35', '01757XXXXXX', 'v@v,com', 'Mirpur', '65', '2019-07-22', '103.205.134.180', '2207201916', '120/80', 'uploads/8e218b4548.png', 'NEW', '5f10I', 'Past History', 'Napa', '', '', 'Smoker', 'Allergy', '', '98', NULL, NULL, NULL, 'reez'),
(17, 'Mr zzzzzzz', 'Male', '45', '1718133080', 'abuhmmk@yahoo.com', '53/E, Azimpur Govt Colony, Nearer to Agronee Girls School', '60', '2019-07-22', '103.220.205.71', '2207201953', '120/80', 'uploads/7682d81cd1.png', 'NEW', '5', '', '', '', '', 'Select Type', '', '', '', NULL, NULL, NULL, 'kamal'),
(23, 'Mrs Jorina Begum', 'Female', '34 yrs', '01777777777777', 'jorina@gmail.com', 'Mirpur, Dhaka', '52 ', '2019-07-25', '103.220.205.71', '2507201923', '120/80', 'uploads/9852789bf0.png', 'NEW', '5 ft 2 inch', 'PUD', 'Ranitidin', '', '', 'Non smoker', 'No known allergy', '89', '98', NULL, NULL, NULL, 'kamal'),
(22, 'Parvej Mahmud', 'Male', '35', '01757XXXXXX', 'x@xeon.com', 'Sundarganj, Gaibandha', '65', '2019-07-25', '182.48.84.194', '2507201964', '130/100', 'uploads/dd6dd57a22.jpg', 'NEW', '5f10i', 'Headche', 'Tenil 10mg', '', '', 'Smoker', 'Allergy', 'pulse rate', '98', NULL, NULL, NULL, 'reez'),
(24, 'Joya Pervin', 'Female', '39', '01757XXXXXX', 'joya@bd.com', 'Dhanmondi, Dhaka', '49', '2019-07-26', '182.48.84.194', '2607201976', '120/100', 'uploads/e1117fdd19.jpg', 'NEW', '5f2I', 'Athma', 'Tenil 10mg', '', '', 'Non smoker', 'Allergy', '', '99', NULL, NULL, NULL, 'reez'),
(25, 'John Karim', 'Male', '49', '01794235901', 'johnkarim71@gmail.com', 'uttara, Dhaka', '69', '2019-07-26', '103.86.196.5', '2607201927', '120/80', 'uploads/b96da76c27.jpg', 'NEW', '5 feet 4 inch', 'no', '', '', '', 'Non smoker', '', '76', '', NULL, NULL, NULL, 'reez'),
(26, 'Mr. Donalt Trump', 'Male', '56 ', '+99999999', 'dtrump@gmail.com', 'Washi Dc', '88 kg', '2019-07-26', '103.220.205.71', '2607201911', '160/99', 'uploads/2035b4c604.jpg', 'NEW', '5 ft 6 inch', 'drug addict', 'marijuyana', '', '', 'Smoker', 'Allergy to muslim', '89', '104', NULL, NULL, NULL, 'kamal'),
(27, 'Rahul Devonath', 'Male', '45 yrs', '8888888888888', 'rd@yahoo.com', 'Uttar pradesh', '67 kg', '2019-07-28', '103.220.205.71', '2807201991', '120/80', 'uploads/da664d022c.jpg', 'NEW', '5 ft 6 inch', '', '', '', '', 'Non smoker', 'No known allergy', '87', '98', NULL, NULL, NULL, 'kamal'),
(28, 'Mrs Kohinoor Begum', 'Female', '33 yrs', '017......', 'akb@gmail.com', 'Mirpur', '50', '2019-08-19', '103.220.205.71', '1908201923', '120/80', 'uploads/d7b5643817.gif', 'NEW', '5ft 6inch', '', '', '', '', 'Non smoker', 'No known allergy', '88', '98', NULL, NULL, NULL, 'kamal'),
(29, 'Mrs Zindigi', 'Female', '34 ', '77777777', 'zindigi@yahoo.com', 'Gulshan 2', '52 ', '2019-08-20', '103.220.205.71', '2008201973', '120/80', 'uploads/3267b70d56.jpg', 'NEW', '5 ft 2 inch', 'PUD', 'Ranitidin', '', '', 'Non smoker', 'No known allergy', '89', '99', NULL, NULL, NULL, 'kamal'),
(30, 'Md. Abdul Kader', 'Male', '78', '1111111111111111', 'a@yahoo.com', 'Bikrompur', '67', '2019-09-04', '103.44.73.199', '0409201929', '135/85', 'uploads/8dd2d17de6.jpg', 'NEW', '5ft 9inch', '', 'PUD', '', '', 'Non smoker', 'No known Allergy', '89', '98', NULL, NULL, NULL, 'kamal'),
(31, 'Halima Begum', 'Female', '35', '222222', 'h@yahoo.com', 'Bikrompur', '55', '2019-09-04', '103.44.73.199', '0409201999', '120/80', 'uploads/a21c87cb1f.jpg', 'NEW', '5ft 9inch', '', 'seclo ', '', '', 'Non smoker', 'No known Allergy', '80', '98', NULL, NULL, NULL, 'kamal'),
(32, 'Md. Raiyan Ali Reza', 'Male', '6', '01757118848', 'masud_al@yahoo.com', '114/116 Mirpur Mazar Road, Mirpur, Dhaka-1216', '15', '2019-09-13', '182.48.84.194', '1309201917', '', 'uploads/ab80429872.jpg', 'NEW', '', 'Cenamine', '', '', '', 'Select Type', '', '', '', NULL, NULL, NULL, 'kamal'),
(33, 'Dr. Md Rafiqul Alam', 'Male', '59', '017', '', 'Mathertak', '70', '2019-09-23', '103.44.73.199', '2309201983', '135/85', 'uploads/8b923da123.jpg', 'NEW', '', '', 'Omeprazol', '', '', 'Non smoker', 'No known Allergy', '72', '98', NULL, NULL, NULL, 'kamal'),
(34, 'Mr x', 'Male', '56', '0166788', '', 'Dhaka', '70', '2019-09-25', '119.30.39.11', '2509201979', '120/80', 'uploads/d191e29dcd.png', 'NEW', '', 'PUD', 'Ranitidin', '', '', 'Non smoker', 'No known allergy', '89', '98', NULL, NULL, NULL, 'kamal');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_presc`
--

CREATE TABLE `tbl_presc` (
  `id` int(11) NOT NULL,
  `pname` varchar(100) NOT NULL,
  `psex` varchar(6) NOT NULL,
  `pbp` varchar(50) DEFAULT NULL,
  `pweight` varchar(50) DEFAULT NULL,
  `pheight` varchar(50) DEFAULT NULL,
  `page` varchar(10) DEFAULT NULL,
  `pid` varchar(10) NOT NULL,
  `sym` varchar(100) DEFAULT NULL,
  `dia_1` varchar(100) DEFAULT NULL,
  `dia_2` varchar(100) DEFAULT NULL,
  `dia_3` varchar(100) DEFAULT NULL,
  `advice` varchar(200) DEFAULT NULL,
  `drug` varchar(150) DEFAULT NULL,
  `drug1` varchar(150) DEFAULT NULL,
  `drug2` varchar(150) DEFAULT NULL,
  `drug3` varchar(150) DEFAULT NULL,
  `drug4` varchar(150) DEFAULT NULL,
  `drug5` varchar(150) DEFAULT NULL,
  `drug6` varchar(150) DEFAULT NULL,
  `drug7` varchar(100) DEFAULT NULL,
  `drug8` varchar(100) DEFAULT NULL,
  `drug9` varchar(100) DEFAULT NULL,
  `item_delete` varchar(1) DEFAULT NULL,
  `dose` varchar(100) DEFAULT NULL,
  `dose1` varchar(100) DEFAULT NULL,
  `dose2` varchar(100) DEFAULT NULL,
  `dose3` varchar(100) DEFAULT NULL,
  `dose4` varchar(100) DEFAULT NULL,
  `dose5` varchar(100) DEFAULT NULL,
  `dose6` varchar(100) DEFAULT NULL,
  `dose7` varchar(100) DEFAULT NULL,
  `dose8` varchar(100) NOT NULL,
  `dose9` varchar(100) DEFAULT NULL,
  `user` varchar(100) DEFAULT NULL,
  `ip` varchar(100) DEFAULT NULL,
  `pdate` varchar(50) NOT NULL,
  `flag` varchar(2) DEFAULT NULL,
  `advice1` varchar(100) DEFAULT NULL,
  `advice2` varchar(100) DEFAULT NULL,
  `advice3` varchar(100) DEFAULT NULL,
  `advice4` varchar(100) DEFAULT NULL,
  `dia_4` varchar(100) DEFAULT NULL,
  `dia_5` varchar(100) DEFAULT NULL,
  `sym1` varchar(150) DEFAULT NULL,
  `sym2` varchar(150) DEFAULT NULL,
  `sym3` varchar(150) DEFAULT NULL,
  `sym4` varchar(150) DEFAULT NULL,
  `sym5` varchar(150) DEFAULT NULL,
  `sym6` varchar(150) DEFAULT NULL,
  `disease` varchar(200) DEFAULT NULL,
  `heart` varchar(150) DEFAULT NULL,
  `lung` varchar(150) DEFAULT NULL,
  `pae` varchar(150) DEFAULT NULL,
  `others` varchar(100) DEFAULT NULL,
  `lmp` varchar(100) NOT NULL,
  `edd` varchar(100) NOT NULL,
  `para` varchar(100) NOT NULL,
  `gravid` varchar(200) NOT NULL,
  `aolc` varchar(10) NOT NULL,
  `mf` varchar(50) NOT NULL,
  `period` varchar(9) NOT NULL,
  `anaemia` varchar(100) NOT NULL,
  `oedema` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_presc`
--

INSERT INTO `tbl_presc` (`id`, `pname`, `psex`, `pbp`, `pweight`, `pheight`, `page`, `pid`, `sym`, `dia_1`, `dia_2`, `dia_3`, `advice`, `drug`, `drug1`, `drug2`, `drug3`, `drug4`, `drug5`, `drug6`, `drug7`, `drug8`, `drug9`, `item_delete`, `dose`, `dose1`, `dose2`, `dose3`, `dose4`, `dose5`, `dose6`, `dose7`, `dose8`, `dose9`, `user`, `ip`, `pdate`, `flag`, `advice1`, `advice2`, `advice3`, `advice4`, `dia_4`, `dia_5`, `sym1`, `sym2`, `sym3`, `sym4`, `sym5`, `sym6`, `disease`, `heart`, `lung`, `pae`, `others`, `lmp`, `edd`, `para`, `gravid`, `aolc`, `mf`, `period`, `anaemia`, `oedema`) VALUES
(26, 'Joya Pervin', 'Female', '120/100', '', '', '39', '2607201976', 'Hedache', 'CBC', 'Blood Sugar- Fasting, 2HABF', 'S. Bilirubin', 'Take plenty of water', 'AlgexTab.', 'Acedone-Z Tab.', '', '', '', '', '', '', '', '', '0', 'Once daily, at bed time-15 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', '', 'reez', '182.48.84.194', '26-07-2019', '0', 'Regular exercise', 'Avoid red meat', '', '', '', '', 'Pain in whole body', '', '', '', '', '', 'Dengue Fever', '', '', '', 'Pain in leg & Ulcer on Back', '', '', '', '', '', '', '', '', ''),
(2, 'Md. Beltos', 'Male', '140/80', '70', '5f6i', '39', '1907201972', 'Allergy: No Known Allergy/ Penicillin ', 'S. Total Lipid Profile', 'S.Creatinine', 'S.Creatinine', 'Regular exercise', 'Tab. Adata 10 mg', 'Tab.Cefotil 500 mg', 'Tab. Tenil 3 mg', 'Tab. Napa 500 mg', 'Tab. Napa 500 mg', 'Tab. Napa 500 mg', 'Acetram', 'Adryl', '', '', '0', 'Once daily, before meal- 15 days', ' 7 days', 'Twice daily, after meal- 7 days', 'Once daily, at bed time-15 days', 'Thrice daily, after meal, if fever/pain', 'Twice daily, after meal- 7 days', 'Once daily, at bed time-15 days', 'Once daily, before meal- 15 days', '', '', 'Md. Masud Ali Reza', '182.48.84.194', '19-07-2019', '0', 'Dont take spicy food', 'Complete Rest', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(5, 'Mr X', 'Male', '130/100', '55KG', '5f10I', '34', '1907201993', 'Feverish', 'Blood Sugar- Fasting, 2HABF', 'S. Total Lipid Profile', 'S. Total Lipid Profile', 'Regular exercise', 'Syp. Entacyd', 'Tab. Coralcal 500 mg', 'Tab. Adata 10 mg', 'Tab. Tenil 3 mg', 'Zobia gold', 'Zobia gold', 'Ace Plus', 'Adryl', '', '', '0', ' 7 days', 'Thrice daily, after meal, if fever', 'Once daily, before meal- 15 days', ' 7 days', 'Thrice daily, after meal, if fever/pain', 'Once daily, before meal- 15 days', 'Once daily, at bed time-15 days', 'Thrice daily, after meal, if fever/pain', '', '', 'Md. Masud Ali Reza', '103.205.134.180', '19-07-2019', '0', 'Take plenty of water', 'Avoid red meat', 'Dont take spicy food', 'Complete rest', 'S. Bilirubin', 'CBC', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(6, 'Mr Amir Hossain', 'Male', '120/80 mm of Hg', '67 kg', '5ft 5inch', '45 yrs', '1907201948', 'Fever -15 days  Cough- 7 days', 'CBC', 'Urine R/M/E', 'Urine R/M/E', 'AAAAAAAAAAAA', 'Tab. Cotrim DS', '', '', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '19-07-2019', '0', 'Take plenty of water', 'Regular exercise', 'Dont take spicy food', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(20, 'Mr.X', 'Male', '120/80 mm of Hg', '', '', '28yr', '2107201962', 'aaaaaaaaaaaaaaa', 'S. Total Lipid Profile', 'S.Creatinine', '', 'Take plenty of water', 'tab. mmm', 'ace ', '', '', '', '', '', '', '', '', '0', 'Once daily, after launch, Till next review', 'Once daily, before meal- 15 days', '', '', '', '', '', '', '', '', 'AHM Mostafa Kamal', '103.220.205.71', '21-07-2019', '0', 'Avoid red meat', '', '', '', '', '', 'xxxxxxx', 'bbbbb', 'Bladder- Burning sensation', 'Bladder- Voided', '', '', 'Dyspepsia', 'NAD', 'NAD', 'n', 'cut injury on leg 2cmX2cm', '', '', '', '', '', '', '', '', ''),
(8, 'Golap', 'Female', '120/80 mm of Hg', '33 yrs', '5 ft 9 inch', '12 yrs', '2007201949', 'Fever for 5 days', 'CBC', 'CxR', 'CxR', 'Take plenty of water', 'Tab.Cefotil 500 mg', 'Tab. Napa 500 mg', '', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', '', 'AHM Mostafa Kamal', '103.220.205.71', '20-07-2019', '0', 'Regular exercise', 'Avoid red meat', '', '', '', '', 'Fever for 5 days', 'Fever for 5 days', 'Fever for 5 days', 'Fever for 5 days', '', '', NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(9, 'Golap', 'Female', '120/80 mm of Hg', '33 yrs', '5 ft 9 inch', '12 yrs', '2007201949', 'Hedache', 'CBC', 'S.Creatinine', 'S.Creatinine', 'Regular exercise', 'Ace Plus', 'Adryl', 'Tab. Napa 500 mg', '', '', '', '', '', '', '', '0', 'Once daily, before meal- 15 days', 'Once daily, at bed time-15 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', 'AHM Mostafa Kamal', '103.220.205.71', '20-07-2019', '0', 'Dont take spicy food', 'Avoid red meat', '', '', '', '', '', '', '', '', '', '', NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(10, 'Golap', 'Female', '120/80 mm of Hg', '33 yrs', '5 ft 9 inch', '12 yrs', '2007201949', 'prob1', 'CBC', 'Blood', 'S. Bilirubin', 'a1', 'Ace Plus', 'Acetram', 'Adryl', 'Tab. Tenil 3 mg', 'Tab.Cefotil 500 mg', 'Tab.Cefotil 500 mg', 'Tab. Adata 10 mg', 'Tab. Napa 500 mg', '', '', '0', 'Once daily, before meal- 15 days', ' 7 days', 'Once daily, at bed time-15 days', 'Once daily, before meal- 15 days', 'Once daily, after launch, Till next review', ' 7 days', ' 7 days', 'Once daily, at bed time-15 days', '', '', 'kamal', '103.220.205.71', '20-07-2019', '0', 'a2', 'a3', 'a4', 'Take plenty of water', 'Blood Sugar- Fasting, 2HABF', 'CBC', 'prob2', 'prob3', 'prob4', 'prob6', 'prob7', '', NULL, NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(11, 'Mr Mujib', 'Male', '130/85', '67 kg', '5 ft 9 inch', '45 yrs', '2007201976', 'nn', 'CBC', 'S.Creatinine', 'S. Total Lipid Profile', 'Take plenty of water', 'Ace Plus', 'Tab. Adata 10 mg', 'Acetram', '', '', '', '', '', '', '', '0', 'Thrice daily, after meal, if fever/pain', 'Once daily, before meal- 15 days', 'Once daily, after meal , Till next review', '', '', '', '', '', '', '', 'AHM Mostafa Kamal', '103.220.205.71', '20-07-2019', '0', 'Regular exercise', 'Avoid red meat', '', '', 'Blood Sugar- Fasting, 2HABF', '', 'aaa', 'aaa', 'aaa', 'aaass', 'wwww', 'dddd', 'Fever', NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(13, 'Shohel', 'Male', '133/78', '67 kg', '5ft 1 inch', '49 yrs', '2007201964', 'Loose motion 5 days', 'S Electrolytes', '', '', 'Take plenty of water', 'Tab. Ciprozid DS 500 mg', 'ORS', 'Cap. Seclo 20 mg', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', 'After each motion', 'Thrice daily, before meal, 15 days', '', '', '', '', '', '', '', 'AHM Mostafa Kamal', '103.220.205.71', '20-07-2019', '0', 'Dont take spicy food', '', '', '', '', '', 'General Weakness', 'Vertigo', '', '', '', '', 'Diarrhoea', NULL, NULL, NULL, '', '', '', '', '', '', '', '', '', ''),
(22, 'Mr. P', 'Male', '135/90 mm of Hg', '', '', '56', '2207201940', 'Epigastric pain-2 yers', '', '', '', '', 'Cap. Seclo 20 mg ', '', '', '', '', '', '', '', '', '', '0', 'Twice daily, before meal---15 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '22-07-2019', '0', '', '', '', '', '', '', 'Bowel-Moved', 'Bladder-Voided', '', '', '', '', 'Dyspepsia', 'NAD', 'NAD', 'NAD', '', '', '', '', '', '', '', '', '', ''),
(21, 'Mr zzzzzzz', 'Male', '120/80', '', '', '45', '2207201953', 'Hjj', 'Vhhj', '', '', 'Ghjj', 'Rrfcvb', 'Gbnnn', 'Ghnn', '', '', '', '', '', '', '', '0', 'Ghjn', 'Bhjj', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '22-07-2019', '0', 'Fghjm', '', '', '', '', '', 'Ghhnhj', 'Hnnk', '', '', '', '', 'Ddfff', 'N', 'N', 'N', '', '', '', '', '', '', '', '', '', ''),
(18, 'Mr Morshed Ali Khan Bahadur Chowdhury', 'Male', '145/89', '', '', '99', '2007201938', 'Dyspnoea---2 months', 'Cxr', 'ECG', 'S. Total Lipid Profile', 'Dont take spicy food', 'Tab. Kilback 500 mg', '', '', '', '', '', '', '', '', '', '0', '1 tab 12 hourly--10 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '20-07-2019', '0', 'Avoid red meat', 'Regular exercise', '', '', 'Blood Sugar- Fasting, 2HABF', '', 'General Weakness- 6 months', 'Bowel- Moved', 'Bladder- Burning sensation', '', '', '', 'CHF', 'NAD', 'Wheez+, Basal Cresp++', 'NAD', 'Pain in leg & Ulcer on Back', '', '', '', '', '', '', '', '', ''),
(19, 'Abu Hena', 'Male', '130/100', '', '', '35', '2107201953', 'Feverish', 'CBC', 'S.Creatinine', 'S. Bilirubin', 'Take plenty of water', 'Ace', 'Tab. Napa', '', '', '', '', '', '', '', '', '0', 'Once daily, before meal- 15 days', 'Once daily, after meal , Till next review', '', '', '', '', '', '', '', '', 'reez', '182.48.84.194', '21-07-2019', '0', 'Dont take spicy food', 'Regular exercise', 'Avoid red meat', '', 'Blood Sugar- Fasting, 2HABF', '', 'Pain in whole body', 'Headache', 'Vomiting', '', '', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', '', '', '', '', '', '', '', '', ''),
(23, 'Abu Hena', 'Male', '130/100', '', '', '35', '2107201953', 'Ferver', 'CBC', 'S.Creatinine', 'CxR', 'Regular exercise', 'Tab. Ace 500 mg', 'Tab. Ace 500 mg', 'Syp. Ace', 'Ace suppositories 250 mg', 'Ace suppositories 500 mg', 'Ace suppositories 500 mg', 'Ace suppositories 500 mg', 'Ace suppositories 500 mg', '', '', '0', 'Twice daily, after meal- 7 days', 'Once daily, after meal , Till next review', 'Once daily, after launch, Till next review', 'Once daily, before meal- 15 days', 'Twice daily, after meal- 7 days', 'Once daily, before meal- 15 days', ' 7 days', 'Once daily, after meal , Till next review', '', '', 'reez', '182.48.84.194', '23-07-2019', '0', 'Dont take spicy food', 'Dont take spicy food', 'Regular exercise', 'Regular exercise', 'CBC', 'CBC', 'Pain in whole body', 'Headache', 'Vomiting', 'Pain', 'No sleep', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', '', '', '', '', '', '', '', '', ''),
(24, 'Parvej Mahmud', 'Male', '130/100', '', '', '35', '2507201964', 'Allergy: No Known Allergy/ Penicillin ', 'CBC', 'S.Creatinine', 'CxR', 'Regular exercise', 'Ace suppositories 250 mg', 'Syp. Ace', '', '', '', '', '', '', '', '', '0', 'Once daily, before meal- 15 days', 'Once daily, at bed time-15 days', '', '', '', '', '', '', '', '', 'reez', '182.48.84.194', '25-07-2019', '0', 'Dont take spicy food', 'Avoid red meat', '', '', '', '', 'Pain in whole body', '', '', '', '', '', 'Dengue Fever', 'Heart', 'Lung', '', 'Pain in leg & Ulcer on Back', '', '', '', '', '', '', '', '', ''),
(25, 'Mrs Jorina Begum', 'Female', '120/80', '', '', '34 yrs', '2507201923', 'Body ache. 5days', 'CBC, LFT', 'Endoscopy of upper GIT', '', 'Soft non spicy food', 'Seclo tab. 20mg', 'Algin tab.50mg', 'Lexotanil tab 3 mg', '', '', '', '', '', '', '', '0', 'before meal -4 wks', 'Thrice daily before meal -1 wk', 'Once daily at bed time -2wks', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '25-07-2019', '0', 'Take plenty of water ', 'Review after 2 weeks', '', '', '', '', 'Disturb sleep 15 days', 'Bowel-Moved', 'Bladder- Voided', '', '', '', 'Fibromyalgia, PUD', 'NAD', 'NAD', 'Tender epigastric region', '', '', '', '', '', '', '', '', '', ''),
(27, 'John Karim', 'Male', '120/80', '', '', '49', '2607201927', 'Headache', '', '', '', 'à¦¬à§‡à¦¶à¦¿ à¦¬à§‡à¦¶à¦¿ à¦ªà¦¾à¦¨à¦¿ à¦–à¦¾à¦¬à§‡à¦¨', '1. tab Paracetamo', '2. azithromicine', '3. Pentonix', '', '', '', '', '', '', '', '0', '1 tablet 3 times a day after meal for 3 days', '1 tab after meal 3 days', '1 tab 3 times a day before meal 3 days', '', '', '', '', '', '', '', 'reez', '103.86.196.5', '26-07-2019', '0', '', '', '', '', '', '', 'loose motion', 'rash ', '', '', '', '', 'Fever 2 days', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(28, 'Mr. Donalt Trump', 'Male', '160/99', '', '', '56', '2607201911', 'Disturbed sleep - 20 yrs', 'Cxr', 'S.Creatinine', 'S. Total Lipid Profile', 'Avoid jellousy', 'Antacid Max Tab.', 'Avlocid MS Susp.', 'Magacil Plus Susp.', '', '', '', '', '', '', '', '0', 'Once daily, after meal , Till next review', 'Once daily, before meal- 15 days', 'Twice daily, after meal- 7 days', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '26-07-2019', '0', '', '', '', '', '', '', 'Bowel- constipated', 'Bladder- Voided', '', '', '', '', 'Mental', 'Cardiomegaly', 'NAD', 'Heavy Fat', 'Cut mark on left chamber of heart', '', '', '', '', '', '', '', '', ''),
(29, 'Rahul Devonath', 'Male', '120/80', '', '', '45 yrs', '2807201991', 'Loose motion - 5 days', 'S Electrolyte', '', '', 'Complete bed rest until revised', 'ORS', '', '', '', '', '', '', '', '', '', '0', 'after each motiom', '', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '28-07-2019', '0', '', '', '', '', '', '', 'General weakness', 'Bladder- Voided', '', '', '', '', 'Acute Watery Diarrhoea', '', '', 'NAD', '', '', '', '', '', '', '', '', '', ''),
(30, 'Rahul Devonath', 'Male', '120/80', '', '', '45 yrs', '2807201991', 'Fever- 1 month', 'CBC', 'USG of Whole abdomen', '', '', 'Cipcin Tab 500mg', 'Napa Tab 500 mg', '', '', '', '', '', '', '', '', '0', 'Twice daily, - 7 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '29-07-2019', '0', '', '', '', '', '', '', 'Anorexia- 15 days', '', '', '', '', '', 'PUO', 'NAD', 'NAD', 'NAD', '', '', '', '', '', '', '', '', '', ''),
(31, 'Rahul Devonath', 'Male', '135/85', '', '', '45 yrs', '2807201991', 'Fever- 7 days', '', '', '', 'Avoid cold food / drinks', 'Cipro Tab 500mg', 'Napa Tab 500mg', '', '', '', '', '', '', '', '', '0', 'Twice daily- 7 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '07-08-2019', '0', '', '', '', '', '', '', 'Dry cough-5days', '', '', '', '', '', 'Winter flu', '', '', '', '', '', '', '', '', '', '', '', '', ''),
(32, 'Rahul Devonath', 'Male', '125/75', '', '', '45 yrs', '2807201991', 'Epigastric pain-10 days', 'RBS', '', '', 'Take regular exercise', 'Leptic Tab 0.5 mg', 'G-Antacid Tab.', '', '', '', '', '', '', '', '', '0', 'Once daily, at bed time-15 days', 'Twice daily, after meal- 7 days', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '09-08-2019', '0', '', '', '', '', '', '', 'Disturbed sleep- 12 days', 'Bowel- moved', 'Bladder- voided', '', '', '', 'Anxiety Neurosis & PUD', '', '', 'NAD', '', '', '', '', '', '', '', '', '', ''),
(33, 'Mrs Jorina Begum', 'Female', '120/80', '', '', '34 yrs', '2507201923', 'Allergy: No Known Allergy/ Penicillin ', 'Blood Sugar- Fasting, 2HABF', 'S. Total Lipid Profile', 'S.Creatinine', 'Take plenty of water', 'Acedone-Z Tab.', 'Acedone-Z Plus Susp.', '', '', '', '', '', '', '', '', '0', 'Once daily, after meal , Till next review', 'Once daily, at bed time-15 days', '', '', '', '', '', '', '', '', 'kamal', '182.48.84.194', '19-08-2019', '0', 'Regular exercise', 'Avoid red meat', 'Dont take spicy food', '', '', '', '', '', '', '', '', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', 'LMP', 'EDD', 'Para', 'Gravid', '11', '', '', '', ''),
(34, 'Mrs Kohinoor Begum', 'Female', '120/80', '', '', '33 yrs', '1908201923', 'Nausea', 'CBC', 'Blood grouping', '', 'Complete bed rest', 'Entacyd Tab.', 'Cefim-3 Tab 200mg', '', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', 'Twice daily, - 7 days', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '19-08-2019', '0', '', '', '', '', '', '', 'Anorexia', 'Bowel- moved ', 'Bladder- voided', '', '', '', '3rd Gravida', '', '', 'Nad', '', '12th January-2019', '9th Oct 2019', '4', '3rd', '4 years', '4', '', '', ''),
(35, 'Mrs Jorina Begum', 'Female', '110/80', '', '', '34 yrs', '2507201923', 'Allergy: No Known Allergy/ Penicillin ', 'Blood Sugar- Fasting, 2HABF', 'S. Total Lipid Profile', 'S.Creatinine', 'Take plenty of water', 'Acedone-Z Tab.', 'Algex Susp.', '', '', '', '', '', '', '', '', '0', 'Once daily, before meal- 15 days', 'Once daily, after launch, Till next review', '', '', '', '', '', '', '', '', 'kamal', '182.48.84.194', '20-08-2019', '0', 'Regular exercise', 'Avoid red meat', 'Dont take spicy food', '', '', '', 'Pain in whole body', 'Headache', '', '', '', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', '25-Jul-2019', '8-Aug-2019', 'Para', 'Gravid', '11', '4', '', '', ''),
(36, 'Mrs Zindigi', 'Female', '120/80', '', '', '34', '2008201973', 'Nausea-15 days', 'CBC', 'Blood group', 'Blood Sugar- Fasting, 2HABF', 'Complete bed rest', 'Folison Tab', 'Entacyd Tab.', '', '', '', '', '', '', '', '', '0', 'Once daily, after meal , Till next review', 'Thrice daily, after meal - 7days', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '20-08-2019', '0', '', '', '', '', '', '', 'General weakness-7 days', 'Bowel- moved', 'Bladder-voided', '', '', '', '1st Trimester of pregnancy', 'NAD', 'NAD', 'NAD', '', '1-Apr-2019', '9-Dec-2019', '1', '2', '3', '4', 'Regular', 'Anaemia', 'Oedema'),
(37, 'Mrs Jorina Begum', 'Female', '120/80', '', '', '34 yrs', '2507201923', 'Allergy: No Known Allergy/ Penicillin ', 'Blood Sugar- Fasting, 2HABF', '', '', 'Regular exercise', 'Acedone-Z Tab.', '', '', '', '', '', '', '', '', '', '0', 'Once daily, before meal- 15 days', '', '', '', '', '', '', '', '', '', 'kamal', '182.48.84.194', '21-08-2019', '0', '', '', '', '', '', '', 'Pain in whole body', '', '', '', '', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', '1-Aug-2019', '', 'Para', 'Gravid', '11', '4', 'Regular', 'Anaemia', 'Oe'),
(38, 'Mrs Jorina Begum', 'Female', '120/80', '', '', '34 yrs', '2507201923', 'Allergy: No Known Allergy/ Penicillin ', 'Blood Sugar- Fasting, 2HABF', '', '', 'Take plenty of water', 'Algex Susp.', '', '', '', '', '', '', '', '', '', '0', 'Once daily, at bed time-15 days', '', '', '', '', '', '', '', '', '', 'kamal', '182.48.84.194', '21-08-2019', '0', '', '', '', '', '', '', '', '', '', '', '', '', 'Dengue Fever', 'Heart', 'Lung', 'P/A/E', 'Pain in leg & Ulcer on Back', '1-Aug-2019', '', 'Para', 'Gravid', '11', '4', 'Irregular', 'Anaemia', 'Oe'),
(39, 'Mrs Jorina Begum', 'Female', '120/80', '', '', '34 yrs', '2507201923', 'Allergy: No Known Allergy/ Penicillin ', '', '', '', '', 'Acedone-Z Tab.', '', '', '', '', '', '', '', '', '', '0', 'Once daily, at bed time-15 days', '', '', '', '', '', '', '', '', '', 'kamal', '182.48.84.194', '21-08-2019', '0', '', '', '', '', '', '', '', '', '', '', '', '', 'Dengue Fever', '', '', '', '', '1-Aug-2019', '2020-05-07', 'Para', 'Gravid', '11', '4', 'Regular', 'Anaemia', 'Oe'),
(40, 'Md. Abdul Kader', 'Male', '135/85', '', '', '78', '0409201929', 'Unable to walk', 'CBC', 'Blood Sugar- Fasting, 2HABF', 'S.Creatinine', '', 'Cefim-3 DS Cap 400 mg', '', '', '', '', '', '', '', '', '', '0', 'Twice daily - 7 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.44.73.199', '04-09-2019', '0', '', '', '', '', 'SGPT', '', 'Disturbed sleep', 'Bowel- Moved', 'Bladder-voided', '', '', '', 'CVD', 'NAD', 'Basal Creps++', 'NAD', '', '', '10-06-2020', '', '', '', '', '', '', ''),
(41, 'Halima Begum', 'Female', '120/80', '', '', '35', '0409201999', 'Fever 5 days', '', '', '', '', 'Cefim-3 DS Cap 400 mg', '', '', '', '', '', '', '', '', '', '0', 'Twice daily- 7 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.44.73.199', '04-09-2019', '0', '', '', '', '', '', '', 'Cough', 'General weakness', '', '', '', '', 'P TB', 'NAD', '', '', '', '1-Sep-2019', '07-06-2020', '3', '5', '2', '7', 'Irregular', 'Mild', 'Nill'),
(42, 'Halima Begum', 'Female', '120/80', '', '', '35', '0409201999', 'Fever', '', '', '', 'Take plenty of water', 'Cefim-3 Cap 200mg', 'Napa DT Tab 500 mg', '', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', 'Thrice daily, after meal, if fever/pain', '', '', '', '', '', '', '', '', 'kamal', '103.44.73.199', '04-09-2019', '0', '', '', '', '', '', '', 'Cough', '', '', '', '', '', ' Cold Fever', '', '', '', '', '', '10-06-2020', '', '', '', '', 'Irregular', '', ''),
(43, 'Halima Begum', 'Female', '120/70', '', '', '35', '0409201999', 'fever', '', '', '', '', 'Cefim-3 Tab 200mg', '', '', '', '', '', '', '', '', '', '0', 'Twice daily, after meal- 7 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.44.73.199', '04-09-2019', '0', '', '', '', '', '', '', 'Cough', '', '', '', '', '', 'Cold Fever', '', '', '', '', '', '10-06-2020', '', '', '', '', 'Irregular', '', ''),
(44, 'Md. Raiyan Ali Reza', 'Male', '', '', '', '6', '1309201917', 'Cold-3 days', '', '', '', 'Avoid cold food', 'Cef-3  forte powder for suspension 200mg/5ml', 'Alatrol Syp', '', '', '', '', '', '', '', '', '0', '1 TSF Twice daily- 7 days', '1 TSF Thrice daily', '', '', '', '', '', '', '', '', 'kamal', '103.220.205.71', '13-09-2019', '0', '', '', '', '', '', '', 'Rhinorrhoea- 2 days', 'Ear discharge, occasionally foul smell-2 days', 'Bowel-moved', 'Bladder-voided', '', '', 'Common cold with CSOM', 'NAD', 'NAD', '', '', '', '19-06-2020', '', '', '', '', '', '', ''),
(45, 'Dr. Md Rafiqul Alam', 'Male', '135/85', '', '', '59', '2309201983', 'Upper abdomen pain', 'RBS', '', '', '', 'Seclo 20 mg Tab', '', '', '', '', '', '', '', '', '', '0', 'Twice daily, before meal-  42 days', '', '', '', '', '', '', '', '', '', 'kamal', '103.44.73.199', '23-09-2019', '0', '', '', '', '', '', '', '', '', '', '', '', '', 'PUD', 'NAD', 'NAD', 'NAD', '', '', '29-06-2020', '', '', '', '', '', '', ''),
(46, 'Mr x', 'Male', '120/80', '', '', '56', '2509201979', 'Fever', 'RBS', '', '', 'Avoid red meat', 'Cefim-3 DS Cap 400 mg', '', '', '', '', '', '', '', '', '', '0', 'Once daily, at bed time-15 days', '', '', '', '', '', '', '', '', '', 'kamal', '119.30.39.11', '25-09-2019', '0', '', '', '', '', '', '', '', '', '', '', '', '', 'Common cold', 'NAD', 'NAD', '', '', '', '01-07-2020', '', '', '', '', '', '', ''),
(47, 'Master Raiyan', 'M', '', '', '', '6', '', 'Rinorrhoea', '', '', '', '', 'Syp. Loratin', 'Tab. Monas 5 mg', '', '', '', '', '', '', '', '', '0', '1 tsf daily..... contd', '1 tab daily......contd', '', '', '', '', '', '', '', '', 'mostafakamal', '103.220.205.71', '22-11-2019', '0', '', '', '', '', '', '', '', '', '', '', '', '', 'Allergic Rhinitis', 'NAD', 'NAD', 'NAD', '', '', '28-08-2020', '', '', '', '', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_product`
--

CREATE TABLE `tbl_product` (
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `catId` int(11) NOT NULL,
  `brandId` int(11) NOT NULL,
  `body` text NOT NULL,
  `price` float NOT NULL,
  `image` varchar(255) NOT NULL,
  `type` tinyint(4) NOT NULL DEFAULT 0,
  `image1` varchar(120) DEFAULT NULL,
  `image2` varchar(120) DEFAULT NULL,
  `image3` varchar(120) DEFAULT NULL,
  `image4` varchar(120) DEFAULT NULL,
  `image5` varchar(120) DEFAULT NULL,
  `subcatName` varchar(50) DEFAULT NULL,
  `productType` varchar(50) DEFAULT NULL,
  `image6` varchar(100) DEFAULT NULL,
  `image7` varchar(100) DEFAULT NULL,
  `image8` varchar(100) DEFAULT NULL,
  `image9` varchar(100) DEFAULT NULL,
  `pricePre` varchar(11) DEFAULT NULL,
  `link` varchar(800) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_product`
--

INSERT INTO `tbl_product` (`productId`, `productName`, `catId`, `brandId`, `body`, `price`, `image`, `type`, `image1`, `image2`, `image3`, `image4`, `image5`, `subcatName`, `productType`, `image6`, `image7`, `image8`, `image9`, `pricePre`, `link`) VALUES
(16, 'Multicolor Cotton Short Sleeve Polo for Men', 8, 25, '', 490, 'uploads/011120191572586426.jpg', 1, 'uploads/011120191572586426.jpg', NULL, NULL, NULL, NULL, 'Polo', '', NULL, NULL, NULL, NULL, '0', NULL),
(44, 'Medical Apron For Students and Doctors', 33, 26, '<ul>\r\n<li><span>Cotton</span></li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.28867685CRe8D3\">Product Type : Apron ( Medical,School &amp; College,Lab,Diagonostic centre etc.)</li>\r\n<li>Main Meterials : Mixed Cotton</li>\r\n<li>Color : White</li>\r\n<li>Comfortable to use</li>\r\n<li>Nice Shape</li>\r\n<li>Size: 34,36,38,40,42 is available. cotton apron.</li>\r\n<li><span>Apron commonly use for medical, School &amp; College and Laboratories. It\'s comfortable &amp; nice shape white color.</span></li>\r\n\r\n</ul>', 450, 'uploads/211220191576937470.jpg', 2, 'uploads/211220191576937853.jpg', 'uploads/e3e1b3728a.jpg', '', NULL, NULL, 'Apron', '', NULL, NULL, NULL, NULL, NULL, NULL),
(17, ' Regular Denim Stretchable Jeans Pants', 8, 26, '<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.46ee6bbcc1XKkM\">Main Material:98% cotton 2% Spandex</li>\r\n<li>Gender: Men</li>\r\n<li>Color: Deep Blue</li>\r\n<li>Fade: Washed</li>\r\n<li>Waist: Mid-rise</li>\r\n<li>Wash &amp; Care: Machine Wash</li>\r\n<li>Stretch: Stretchable</li>\r\n<li>Fit: Regular</li>\r\n</ul>', 600, 'uploads/011120191572585978.jpg', 1, 'uploads/011120191572585978.jpg', NULL, NULL, NULL, NULL, 'Jeans', '', NULL, NULL, NULL, NULL, NULL, NULL),
(18, 'Pakistani Loan with Jorzet Urna', 28, 26, '<p>Pakistani Loan with Jorzet Urna</p>', 2300, 'uploads/01f4877622.jpg', 4, 'uploads/311020191572520523.jpg', 'uploads/311020191572520547.jpg', 'uploads/311020191572520557.jpg', NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, NULL, NULL),
(25, 'Unstitched Salwar Kameez For Women', 28, 26, '<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.5c601994StfzFM\">Product Type: Salwar Kameez</li>\r\n<li>Color: Navy Blue</li>\r\n<li>Gender: Women</li>\r\n<li>Main Material: Cotton</li>\r\n<li>Country Of Origin: Bangladesh</li>\r\n</ul>', 940, 'uploads/B-204-650-940.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, '1240', NULL),
(12, 'AstroAI Digital Tire Pressure Gauge 150 PSI 4 Settings Car Truck Bicycle Backlit LCD Non-Slip Grip, Silver (1 Pack)', 25, 4, '<ul class=\"a-unordered-list a-vertical a-spacing-none\">\r\n<li><span class=\"a-list-item\">Check out our VIDEO on the left side and take a quick tour of AstroAI tire gauge! Backlit LCD display and Lighted nozzle for visibility in dimly light areas</span></li>\r\n<li><span class=\"a-list-item\">Designed to maintain correct tire pressure, reduce tire wear and extend tire life; digital display reading instantly and clearly being shown, no longer do the guesswork of analog gauges</span></li>\r\n<li><span class=\"a-list-item\">Nozzle easily forms a seal with the valve stem on schrader valves, giving quick and accurate readings in 0.5 increments; 4 settings with range: 0-150PSI / 0-10Bar / 0-10Kgf/cm&sup2; or 0-1000KPA</span></li>\r\n<li><span class=\"a-list-item\">Simply press \"ON/UNIT/OFF\" button to turn on the tool, select the range, and automatically shut off in 30-40 seconds to save the power; Non-slip texture makes it easy to hold onto and the ergonomic design is both suitable for men and women\'s hands</span></li>\r\n<li><span class=\"a-list-item\">1 Year Warranty and battery included; Perfect car accessories gifts for men; Versatile use for cars, trucks, motorcycles, bicycles etc but not compatible with presta stems</span></li>\r\n</ul>', 0, 'uploads/011120191572587176.jpg', 0, 'uploads/011120191572587176.jpg', NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, 'https://www.amazon.com/AstroAI-Digital-Tire-Pressure-Gauge/dp/B01J8DLGU2/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=47de11926fb7f3975cd73e0e68a88ba0&creativeASIN=B01J8DLGU2'),
(14, 'Cotton Striped Long Sleeve T-Shirt for Men', 8, 25, '<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.6deb5837pfxvOQ\">Comfortable to wear</li>\r\n<li>Unique design</li>\r\n<li>Trendy and stylish look</li>\r\n<li>Main Material: Cotton</li>\r\n<li>Collar type: Round Neck</li>\r\n</ul>', 450, 'uploads/011120191572586637.jpg', 1, 'uploads/011120191572586643.jpg', '', NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(15, 'Stylish semi long Panjabi', 8, 25, '<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.37e448f3rXmbR8\">Stylish semi long panjabi</li>\r\n<li>Fabrics : Indian cotton</li>\r\n<li>Product Type: Panjabi</li>\r\n<li>Color.Beryl</li>\r\n<li>Main Material: Cotton</li>\r\n<li>Gender: Men</li>\r\n<li>Fashionable and comfortable for summer</li>\r\n</ul>', 1250, 'uploads/011120191572586521.jpg', 1, 'uploads/011120191572586504.jpg', 'uploads/011120191572586511.jpg', 'uploads/011120191572586521.jpg', 'uploads/011120191572586531.jpg', NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, '1750', NULL),
(11, 'Invicta Men\'s 6981 Pro Diver Analog Swiss Chronograph Black Polyurethane Watch', 12, 24, '<ul class=\"a-unordered-list a-vertical a-spacing-none\">\r\n<li><span class=\"a-list-item\">Imported</span></li>\r\n<li><span class=\"a-list-item\">Boasting both high tech and high style, this watch from Invicta Men\'s Pro Diver collection is sure to satisfy with its sleek black and gold color scheme accented with a trio of subdials and a unidirectional bezel.</span></li>\r\n<li><span class=\"a-list-item\">Japanese quartz movement with analog display</span></li>\r\n<li><span class=\"a-list-item\">Protective mineral crystal dial window</span></li>\r\n<li><span class=\"a-list-item\">Water resistant to 330 feet (100 M): suitable for snorkeling, as well as swimming, but not diving</span></li>\r\n<li><span class=\"a-list-item\">Case Size: 48mm. Band Length: 240mm</span></li>\r\n</ul>', 10000, 'uploads/invicta.jpg', 0, 'uploads/011120191572587263.jpg', 'uploads/011120191572587272.jpg', NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, 'https://www.amazon.com/Invicta-6981-Analog-Chronograph-Polyurethane/dp/B003MYYJD0/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=32b752939a4e87147e6da1837333407f&creativeASIN=B003MYYJD0'),
(7, 'Shop Amazon - Cuisinart Products - Gift Ideas', 25, 4, '<h4 style=\"box-sizing: border-box; padding: 0px 0px 4px; margin: 0px; text-rendering: optimizelegibility; font-weight: 400; font-size: 1.125rem; line-height: 1.255; color: #ff9900; font-family: \'Amazon Ember\', Arial, sans-serif; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: #f8f8f8; text-decoration-style: initial; text-decoration-color: initial;\"><a style=\"box-sizing: border-box; text-decoration: none; color: #0066c0;\" href=\"https://www.amazon.com/Cuisinart-Kitchen-Housewares/b?ie=UTF8&amp;node=291362&amp;ref_=assoc_tag_ph_1414085586568&amp;_encoding=UTF8&amp;camp=1789&amp;creative=9325&amp;linkCode=pf4&amp;tag=masudalir-20&amp;linkId=%7B%7Blink_id%7D%7D\" target=\"_blank\">Shop Amazon - Cuisinart Products - Gift Ideas</a></h4>', 0, 'uploads/011120191572587594.jpg', 0, 'uploads/011120191572587594.jpg', NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, 'https://www.amazon.com/pest-control-traps-repellents-lures/b/?ie=UTF8&node=553844&ref_=assoc_tag_ph_1410300735731&_encoding=UTF8&camp=1789&creative=9325&linkCode=pf4&tag=masudalir-20&linkId=%7B%7Blink_id%7D%7D'),
(26, 'Unstitched Salwar Kameez For Women', 28, 26, '<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.3cf67360OzvjIS\">Product Type: Salwar Kameez</li>\r\n<li>Color: Red</li>\r\n<li>Gender: Women</li>\r\n<li>Main Material: Georgette</li>\r\n<li>Country Of Origin: Bangladesh</li>\r\n</ul>', 940, 'uploads/G-204-650-910.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, '1240', NULL),
(28, 'Dexe Hair Building Fiber', 30, 27, '<h2 class=\"pdp-mod-section-title outer-title\" data-spm-anchor-id=\"a2a0e.pdp.0.i2.49d26566hafyKM\">Product details of Dexe Hair Building Fiber</h2>\r\n<div class=\"pdp-product-detail\" data-spm=\"product_detail\">\r\n<div class=\"pdp-product-desc height-limit\">\r\n<div class=\"html-content pdp-product-highlights\">\r\n<ul>\r\n<li>Specification:&nbsp;</li>\r\n<li>Type: Hair building fibers</li>\r\n<li>Color: Black</li>\r\n<li>Net Weight: 3.7oz</li>\r\n<li>Suitable for : Men and Women</li>\r\n<li>Efficacy: Convenience/natural looking/fast&nbsp;</li>\r\n</ul>\r\n</div>\r\n<div class=\"html-content detail-content\">\r\n<p>Color:<span>Black</span></p>\r\n<p><span>Scientific Basis</span><br />Our hair building fibers is an amazing, and natural product that instantly eliminates the appearance of thin hair for both men and women. It is a finely textured natural substance that binds to your existing hair and forms a complete layer of \"hair\" above your scalp on where your natural hair is.&nbsp;<br /><br /><span>Specification:&nbsp;</span><br />Type: Hair building fibers<br />Color: Black<br />Net Weight: 3.7oz<br />Suitable for : Men and Women<br />Efficacy: Convenience/natural looking/fast&nbsp;</p>\r\n</div>\r\n</div>\r\n</div>', 650, 'uploads/4f6958ed9c.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Hair Care', '', NULL, NULL, NULL, NULL, NULL, NULL),
(29, 'Hair prem without heat hair straight cream', 30, 28, '<h2 class=\"pdp-mod-section-title outer-title\" data-spm-anchor-id=\"a2a0e.pdp.0.i3.432b218cC89mqY\">Product details of Hair prem without heat hair straight cream</h2>\r\n<div class=\"pdp-product-detail\" data-spm=\"product_detail\">\r\n<div class=\"pdp-product-desc \">\r\n<div class=\"html-content pdp-product-highlights\">\r\n<ul>\r\n<li>Hair prem</li>\r\n<li>#without_heat_hair_straight_cream</li>\r\n<li>Ã Â¦Â¯Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¾ Ã Â¦ÂÃ Â¦â€“Ã Â¦Â¨Ã Â¦â€œ Ã Â¦Å“Ã Â¦Â¾Ã Â¦Â¨Ã Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾ Hair perm cream Ã Â¦ÂÃ Â¦Â° Ã Â¦â€¢Ã Â¦Â¥Ã Â¦Â¾ Ã Â¦Â¤Ã Â¦Â¾Ã Â¦Â¦Ã Â§â€¡Ã Â¦Â° Ã Â¦ÂªÃ Â§ÂÃ Â¦Â°Ã Â¦Â¤Ã Â¦Â¿ Ã Â¦â€ Ã Â¦Â®Ã Â¦Â¾Ã Â¦Â° Ã Â¦â€ Ã Â¦Â«Ã Â¦Â¸Ã Â§â€¹Ã Â¦Â¸ Ã Â¦â€ºÃ Â¦Â¾Ã Â§Å“Ã Â¦Â¾ Ã Â¦â€ Ã Â¦Â° Ã Â¦â€¢Ã Â¦Â¿Ã Â¦â€ºÃ Â§Â Ã Â¦Â¹Ã Â¦Å¡Ã Â§ÂÃ Â¦â€ºÃ Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾Ã Â¥Â¤</li>\r\n<li>Ã Â¦â€¢Ã Â§â€¹Ã Â¦Â¨ Ã Â¦Â¹Ã Â¦Â¿Ã Â¦Å¸/Ã Â¦Â®Ã Â§â€¡Ã Â¦Â¶Ã Â¦Â¿Ã Â¦Â¨ Ã Â¦â€ºÃ Â¦Â¾Ã Â§Å“Ã Â¦Â¾ Ã Â¦Â®Ã Â¦Â¾Ã Â¦Â¤Ã Â§ÂÃ Â¦Â° 45 Ã Â¦Â®Ã Â¦Â¿Ã Â¦Â¨Ã Â¦Â¿Ã Â¦Å¸Ã Â§â€¡ Ã Â¦ÂÃ Â¦Â°Ã Â¦â€¢Ã Â¦Â®</li>\r\n<li>Ã Â¦Â¸Ã Â§â€¹Ã Â¦Å“Ã Â¦Â¾ Ã Â¦Å¡Ã Â§ÂÃ Â¦Â² Ã Â¦Å¡Ã Â¦Â¾Ã Â¦â€œ Ã Â¦â€¢Ã Â§â€¡ Ã Â¦â€¢Ã Â§â€¡?</li>\r\n<li>Ã Â¦Å¡Ã Â¦Â¿Ã Â¦Â°Ã Â§ÂÃ Â¦Â¨Ã Â¦Â¿ Ã Â¦â€œ hair perm cream Ã Â¦Â¦Ã Â¦Â¿Ã Â§Å¸Ã Â§â€¡ Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â¸Ã Â¦Â¾Ã Â§Å¸ Ã Â¦Â¬Ã Â¦Â¸Ã Â§â€¡Ã Â¦â€¡ Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦ÂªÃ Â¦Â¾Ã Â¦Â°Ã Â¦Â¬Ã Â¦Â¾Ã Â¥Â¤ Ã Â§Â§ Ã Â¦Â¬Ã Â¦â€ºÃ Â¦Â° Ã Â¦Â¥Ã Â¦Â¾Ã Â¦â€¢Ã Â¦Â¬Ã Â§â€¡Ã Â¥Â¤</li>\r\n<li>Ã Â¦â€¢Ã Â§â€¹Ã Â¦Â¨ Ã Â¦Â¸Ã Â¦Â¾Ã Â¦â€¡Ã Â¦Â¡ Ã Â¦â€¡Ã Â¦Â«Ã Â§â€¡Ã Â¦â€¢Ã Â§ÂÃ Â¦Å¸ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾Ã Â¥Â¤</li>\r\n<li>Thailand Ã Â¦Â¥Ã Â§â€¡Ã Â¦â€¢Ã Â§â€¡ Imported Ã Â¦Â¯Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¾ Ã Â¦â€¢Ã Â¦Â¿Ã Â¦Â¨Ã Â¦Â¾</li>\r\n<li>Straightner Ã Â¦Â¬Ã Â§ÂÃ Â¦Â¯Ã Â¦Â¬Ã Â¦Â¹Ã Â¦Â¾Ã Â¦Â° Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦Å¡Ã Â¦Â¾Ã Â¦â€¡Ã Â¦Â¨Ã Â¦Â¾.</li>\r\n<li>Ã Â¦Â­Ã Â§Å¸Ã Â§â€¡ Ã Â¦Â¥Ã Â¦Â¾Ã Â¦â€¢Ã Â§â€¡ Ã Â¦Å¡Ã Â§ÂÃ Â¦Â² Ã Â¦ÂªÃ Â¦Â°Ã Â§â€¡ Ã Â¦Â¯Ã Â¦Â¾Ã Â¦â€œÃ Â§Å¸Ã Â¦Â¾Ã Â¦Â°</li>\r\n<li>Ã Â¦Â¹Ã Â§Å¸Ã Â¦Â¤Ã Â§â€¹ Ã Â¦â€¦Ã Â¦Â¨Ã Â§â€¡Ã Â¦â€¢Ã Â§â€¡ Ã Â¦Â®Ã Â¦Â¨Ã Â§â€¡ Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¬Ã Â§â€¡ How Can It\'s Possible</li>\r\n<li>Ã Â¦ÂÃ Â¦Å¸Ã Â¦Â¾ Ã Â¦â€¢Ã Â¦Â¿ Ã Â¦Â¸Ã Â¦Â¤Ã Â§ÂÃ Â¦Â¯Ã Â¦Â¿.?</li>\r\n<li>Ã Â¦ÂÃ Â¦â€¡ Cream Ã Â¦Å¸Ã Â¦Â¿ Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â¨Ã Â¦Â¾Ã Â¦Â¨Ã Â§â€¹ Ã Â¦Â¹Ã Â§Å¸ Without Straightner Straight Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¾Ã Â¦Â°</li>\r\n<li>Ã Â¦Å“Ã Â¦Â¨Ã Â§ÂÃ Â¦Â¯.</li>\r\n<li>Ã Â¦ÂÃ Â¦Å¸Ã Â¦Â¾ Rebonding Cream Ã Â¦Â¥Ã Â§â€¡Ã Â¦â€¢Ã Â§â€¡ Ã Â¦â€œ Powerful. Ã Â¦ÂÃ Â¦Å¸Ã Â¦Â¿ 3in one cream Ã Â¦Â¯Ã Â¦Â¾Ã Â¦Â° Ã Â¦Â®Ã Â¦Â§Ã Â§ÂÃ Â¦Â¯Ã Â§â€¡ Ã Â¦â€ Ã Â¦â€ºÃ Â§â€¡ Ã Â§Â© Ã Â¦Å¸Ã Â¦Â¿ Ã Â¦â€°Ã Â¦ÂªÃ Â¦Â¾Ã Â¦Â¦Ã Â¦Â¾Ã Â¦Â¨Ã Â¥Â¤ Straight cream Protein with newtrelaizar</li>\r\n<li>Ã Â¦Â¶Ã Â§ÂÃ Â¦Â§Ã Â§Â Ã Â¦Â®Ã Â¦Â¾Ã Â¦Â¤Ã Â§ÂÃ Â¦Â° Hair Brush</li>\r\n<li>Ã Â¦Â¦Ã Â¦Â¿Ã Â§Å¸Ã Â§â€¡ Ã Â¦Å¡Ã Â§ÂÃ Â¦Â² Ã Â¦â€ Ã Â¦â€ºÃ Â§Å“Ã Â¦Â¾Ã Â¦Â¤Ã Â§â€¡ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡ Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â° Ã Â¦ÂªÃ Â¦Â¾Ã Â¦Â¨Ã Â¦Â¿ Ã Â¦Â¸Ã Â§ÂÃ Â¦ÂªÃ Â§ÂÃ Â¦Â°Ã Â§â€¡ Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡ Ã Â¦Â¤Ã Â¦Â¾Ã Â¦Â¤Ã Â§â€¡</li>\r\n<li>Hair Ã Â¦Å¸Ã Â¦Â¾ Straight Ã Â¦Â¥Ã Â¦Â¾Ã Â¦â€¢Ã Â§â€¡ Ã Â¦Â¤Ã Â¦â€“Ã Â¦Â¨Ã Â¦â€¡ Ã Â¦Â®Ã Â§â€¡Ã Â¦Â¡Ã Â¦Â¿Ã Â¦Â¸Ã Â¦Â¿Ã Â¦Â¨ Ã Â¦Å¸Ã Â¦Â¾ Ã Â¦â€¢Ã Â¦Â¾Ã Â¦Å“ Ã Â¦â€¢Ã Â¦Â°Ã Â§â€¡ Ã Â¦Â«Ã Â§â€¡Ã Â¦Â²Ã Â§â€¡.</li>\r\n<li>45 Minutes -2 hours Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â° Brush Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡.</li>\r\n<li>Ã Â¦Â¬Ã Â¦Â¿Ã Â¦Â¸Ã Â§ÂÃ Â¦Â¤Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¿Ã Â¦Â¤ Ã Â¦Â¨Ã Â§â€¡Ã Â¦â€œÃ Â¦Â¯Ã Â¦Â¼Ã Â¦Â¾Ã Â¦Â° Ã Â¦ÂªÃ Â¦Â° Ã Â¦Â¸Ã Â§ÂÃ Â¦Å¸Ã Â§â€¡Ã Â¦Âª Ã Â¦Â¬Ã Â¦Â¾Ã Â¦â€¡ Ã Â¦Â¸Ã Â§ÂÃ Â¦Å¸Ã Â§â€¡Ã Â¦Âª Ã Â¦Â¬Ã Â¦Â²Ã Â§â€¡ Ã Â¦Â¦Ã Â§â€¡Ã Â¦â€œÃ Â§Å¸Ã Â¦Â¾ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡..</li>\r\n</ul>\r\n</div>\r\n<div class=\"html-content detail-content\">\r\n<p>Hair prem<br />#without_heat_hair_straight_cream<br />Ã Â¦Â¯Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¾ Ã Â¦ÂÃ Â¦â€“Ã Â¦Â¨Ã Â¦â€œ Ã Â¦Å“Ã Â¦Â¾Ã Â¦Â¨Ã Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾ Hair perm cream Ã Â¦ÂÃ Â¦Â° Ã Â¦â€¢Ã Â¦Â¥Ã Â¦Â¾ Ã Â¦Â¤Ã Â¦Â¾Ã Â¦Â¦Ã Â§â€¡Ã Â¦Â° Ã Â¦ÂªÃ Â§ÂÃ Â¦Â°Ã Â¦Â¤Ã Â¦Â¿ Ã Â¦â€ Ã Â¦Â®Ã Â¦Â¾Ã Â¦Â° Ã Â¦â€ Ã Â¦Â«Ã Â¦Â¸Ã Â§â€¹Ã Â¦Â¸ Ã Â¦â€ºÃ Â¦Â¾Ã Â§Å“Ã Â¦Â¾ Ã Â¦â€ Ã Â¦Â° Ã Â¦â€¢Ã Â¦Â¿Ã Â¦â€ºÃ Â§Â Ã Â¦Â¹Ã Â¦Å¡Ã Â§ÂÃ Â¦â€ºÃ Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾Ã Â¥Â¤<br />Ã Â¦â€¢Ã Â§â€¹Ã Â¦Â¨ Ã Â¦Â¹Ã Â¦Â¿Ã Â¦Å¸/Ã Â¦Â®Ã Â§â€¡Ã Â¦Â¶Ã Â¦Â¿Ã Â¦Â¨ Ã Â¦â€ºÃ Â¦Â¾Ã Â§Å“Ã Â¦Â¾ Ã Â¦Â®Ã Â¦Â¾Ã Â¦Â¤Ã Â§ÂÃ Â¦Â° 45 Ã Â¦Â®Ã Â¦Â¿Ã Â¦Â¨Ã Â¦Â¿Ã Â¦Å¸Ã Â§â€¡ Ã Â¦ÂÃ Â¦Â°Ã Â¦â€¢Ã Â¦Â®<br />Ã Â¦Â¸Ã Â§â€¹Ã Â¦Å“Ã Â¦Â¾ Ã Â¦Å¡Ã Â§ÂÃ Â¦Â² Ã Â¦Å¡Ã Â¦Â¾Ã Â¦â€œ Ã Â¦â€¢Ã Â§â€¡ Ã Â¦â€¢Ã Â§â€¡?<br />Ã Â¦Å¡Ã Â¦Â¿Ã Â¦Â°Ã Â§ÂÃ Â¦Â¨Ã Â¦Â¿ Ã Â¦â€œ hair perm cream Ã Â¦Â¦Ã Â¦Â¿Ã Â§Å¸Ã Â§â€¡ Ã Â¦Â¬Ã Â¦Â¾Ã Â¦Â¸Ã Â¦Â¾Ã Â§Å¸ Ã Â¦Â¬Ã Â¦Â¸Ã Â§â€¡Ã Â¦â€¡ Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦ÂªÃ Â¦Â¾Ã Â¦Â°Ã Â¦Â¬Ã Â¦Â¾Ã Â¥Â¤ Ã Â§Â§ Ã Â¦Â¬Ã Â¦â€ºÃ Â¦Â° Ã Â¦Â¥Ã Â¦Â¾Ã Â¦â€¢Ã Â¦Â¬Ã Â§â€¡Ã Â¥Â¤<br />Ã Â¦â€¢Ã Â§â€¹Ã Â¦Â¨ Ã Â¦Â¸Ã Â¦Â¾Ã Â¦â€¡Ã Â¦Â¡ Ã Â¦â€¡Ã Â¦Â«Ã Â§â€¡Ã Â¦â€¢Ã Â§ÂÃ Â¦Å¸ Ã Â¦Â¹Ã Â¦Â¬Ã Â§â€¡ Ã Â¦Â¨Ã Â¦Â¾Ã Â¥Â¤<br />Thailand Ã Â¦Â¥Ã Â§â€¡Ã Â¦â€¢Ã Â§â€¡ Imported Ã Â¦Â¯Ã Â¦Â¾Ã Â¦Â°Ã Â¦Â¾ Ã Â¦â€¢Ã Â¦Â¿Ã Â¦Â¨Ã Â¦Â¾<br />Straightner Ã Â¦Â¬Ã Â§ÂÃ Â¦Â¯Ã Â¦Â¬Ã Â¦Â¹Ã Â¦Â¾Ã Â¦Â° Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¤Ã Â§â€¡ Ã Â¦Å¡Ã Â¦Â¾Ã Â¦â€¡Ã Â¦Â¨Ã Â¦Â¾.<br />Ã Â¦Â­Ã Â§Å¸Ã Â§â€¡<img src=\"https://my-live-01.slatic.net/p/78b107a52a4d7c2da479f6b443b8c49a.jpg\" alt=\"\" />Ã Â¦Â¥Ã Â¦Â¾Ã Â¦â€¢Ã Â§â€¡ Ã Â¦Å¡Ã Â§ÂÃ Â¦Â² Ã Â¦ÂªÃ Â¦Â°Ã Â§â€¡ Ã Â¦Â¯Ã Â¦Â¾Ã Â¦â€œÃ Â§Å¸Ã Â¦Â¾Ã Â¦Â°<br />Ã Â¦Â¹Ã Â§Å¸Ã Â¦Â¤Ã Â§â€¹ Ã Â¦â€¦Ã Â¦Â¨Ã Â§â€¡Ã Â¦â€¢Ã Â§â€¡ Ã Â¦Â®Ã Â¦Â¨Ã Â§â€¡ Ã Â¦â€¢Ã Â¦Â°Ã Â¦Â¬Ã Â§â€¡ How Can It\'s Possible<br />Ã Â¦ÂÃ Â¦Å¸Ã Â¦Â¾ Ã Â¦â€¢Ã Â¦Â¿ Ã Â¦Â¸Ã Â¦Â¤Ã Â§ÂÃ Â¦Â¯Ã Â¦Â¿.?</p>\r\n</div>\r\n</div>\r\n</div>', 1450, 'uploads/a10e975dca.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Hair Care', '', NULL, NULL, NULL, NULL, NULL, NULL),
(36, 'MY JELLY', 30, 33, '<p><b>MY Jelly</b></p>\r\n<p align=\"justify\">Glycerol BP 11.25 %\r\n<p align=\"justify\">COMPOSITION:My Jelly: Each gram contains Glycerol BP 112.5 mg\r\n<p align=\"justify\">PHARMACOLOGY: <p align=\"justify\">Glycerol is a simple polyol compound. It is a colourless, odourless; viscous that is sweet tas#ng and nontoxic. Glycerol is used in medical, pharmaceu#cals and personal care prepara#on, mainly as a means of improving smoothness, providing lubrica#on and as humectants.  \r\n<p align=\"justify\">INDICATIONS: \r\n<p align=\"justify\">Helps lubrica#ng in sexual intercourse specially for postmenopausal women to reduce irrita#on, for lubrica#on during vaginal examina#on, endoscopy, for cathetariza#on ,  gloves and instruments. It is also used to treat or prevent dry skin.\r\n<p align=\"justify\">DOSAGES AND ADMINISTRATION:<p align=\"justify\">Apply as needed.\r\n<p align=\"justify\">CONTRAINDICATION:<p align=\"justify\">Usually well tolerated.  People with prior history of sensi#vity and allergic reac#on to this product or any of its ingredients should not use it.\r\n<p align=\"justify\">PRECAUTION:<p align=\"justify\">Glycerol is for external use only. When using this product do not get into eyes. Do not use in deep or puncture wounds, animal bites and serious burns.\r\n<p align=\"justify\">STORAGE:<p align=\"justify\">Store in a cool and dry place, protected from light. Keep out of reach of children.\r\n<p align=\"justify\">PACKAGING:<p align=\"justify\">MY Jelly: Each box contains a tube of 50 g gel*Product of Sharif Pharmaceu#cals, Bangla', 420, 'uploads/b9e499ed56.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Cream', '', NULL, NULL, NULL, NULL, NULL, NULL),
(37, 'Hydrabadi Woolen Muffler', 8, 26, '<p>Woolen, Hydrabadi Muffler, Quality Guaranteed</p><p align=\'justify\'>A muffler is a scarf worn around the neck to keep warm. Technically they are the same. The only difference is that mufflers are for cold weather. Scarfs are also worn to cover the head</p>', 560, 'uploads/73c71f5088.jpg', 2, NULL, NULL, NULL, NULL, NULL, 'Maplar', '', NULL, NULL, NULL, NULL, '900', NULL),
(38, 'Bermis Unstitched High Quality Cotton Fabric', 28, 34, '<p>Bermis Unstitched High Quality Cotton Fabric Exclusive</p>\r\n<p>100% Cotton</p>\r\n<p>Smooth and Exclusive</p><p>Hand Made</p>\r\n<p>Origin: Khagrachori </p>', 770, 'uploads/barmis-2.jpg', 2, 'uploads/121220191576131446.jpg', 'uploads/barmis-1.jpg', NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, NULL, NULL),
(39, 'Instant Pot Duo Mini 7-in-1 Electric Pressure Cooker, Slow Cooker, Rice Cooker, Steamer, Saute, Yogurt Maker, and Warmer|3 Quart|11 One-Touch Programs\r\n', 25, 4, '<p align=\"justify\">COMPACT SIZE: Great size for small households and side dishes, or anywhere space is limited. Has all the features of the DUO60 in a compact size.\r\n<p align=\"justify\">REPLACES UP TO 7 APPLIANCES: Combines 7 kitchen appliances in 1 to save you space, including: pressure cooker, slow cooker, rice cooker, steamer, sauté, yogurt maker, and warmer.\r\n<p align=\"justify\">14 ONE TOUCH COOKING PRESETS FOR QUICKER COOKING: Soup/Broth, Meat/Stew, Bean/Chili, Poultry, Sauté/Searing, Steam, Rice, Porridge, Steam, Slow Cook, Keep Warm, Yogurt, Manual, and Pressure Cook.\r\n<p align=\"justify\">BEST SELLING MODEL: Monitors pressure, temperature, keeps time, and adjusts heating intensity and duration to achieve your desired results every time. Prepare dishes up to 70% faster.\r\n<p align=\"justify\">EASY TO CLEAN: Fingerprint-resistant stainless steel lid and components and accessories that are dishwasher safe: inner pot with 3-ply bottom for even cooking, steam rack with handles, serving spoon, soup spoon, and measuring cup.\r\n<p align=\"justify\">: 10 safety mechanisms for peace of mind\r\n<p align=\"justify\">Kindly refer the user manual/guide.', 0, 'uploads/amaon-141219.png', 0, 'uploads/amaon-141219_1.png', 'uploads/amaon-141219_2.png', NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, 'https://www.amazon.com/Instant-Pot-Multi-Use-Programmable-Pressure/dp/B081BPM8GH/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=6aa1893998f4880844e49b614ce39910&creativeASIN=B081BPM8GH'),
(3, 'Unstitched Lawn', 28, 4, '<p><span>Materials :pure sifon</span></p>', 940, 'uploads/P-204-650-940.jpg', 2, NULL, NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, '1240', NULL),
(4, 'Trade-in Amazon Fire tablets-Get 20% off a new Fire tablet', 25, 21, '<p>Amazon Products</p>', 0, 'uploads/2f69efab3d.jpg', 0, 'uploads/031120191572777590.jpg', NULL, NULL, NULL, NULL, 'Tablet', '', NULL, NULL, NULL, NULL, '0', 'https://www.amazon.com/b/?ie=UTF8&node=10825011011&ref_=assoc_tag_ph_1524211504992&_encoding=UTF8&camp=1789&creative=9325&linkCode=pf4&tag=masudalir-20&linkId=d3abc7477384f6eb4ad3453096867f72'),
(23, 'Unstitched Lawn, A news fashion', 28, 26, '<p align=\"left\">Lawn </p>\r\n<p align=\"left\">Genuine Cotton</p>\r\n', 940, 'uploads/Y-204-650-940.jpg', 2, NULL, NULL, NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, '1200', NULL),
(24, 'Unstitched Red Embroidery Work Salwar kameez ', 28, 26, '<p><span>Shalwar Kameez also spelled salwar kameez or Shalwar Kameez is a traditional outfit originating in the subcontinent. It is a generic term used to describe different styles of dress. The shalwar kameez can be worn by women. The shalwar and the kameez are two garments which are combined to form the shalwar kameez.</span></p>', 954, 'uploads/3204-660-954.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, '1300', NULL),
(68, 'Human Anatomy for BSc Nursing Students', 24, 20, '<p><strong>Features of the book-</strong></p>\r\n<ul style=\"list-style-type: square;\">\r\n<li>A comprehensive book &lsquo;HUMAN ANATOMY&rsquo; was written to meet the need of B. Sc Nursing and allied science students.</li>\r\n<li>Objectives of each chapter has been mentioned at the beginning and the contents have been focused on the objectives.</li>\r\n<li>Over 300 pictures and diagrams have been provided.</li>\r\n<li>Includes notes on applied anatomy.</li>\r\n<li>Entire course of human anatomy covered in one volume; easy to understand.</li>\r\n</ul>\r\n<p>Anatomy has always been considered to provide a firm foundation to the medical science. Therefore it gives us enormous pleasure to present the 2nd edition of HUMAN ANATOMY For B. Sc. Nursing Students to the medical education. Great care has been taken to select the topics and diagrams based on the syllabus of B. Sc nursing students and to meet the demand of nursing education in our health sectors.With minor changes in certain topics and the text covers, every chapter has been thoroughly revised and updated. Extensive work has been done on pictures and diagrams. The size of many figures that were too big or too small has been adjusted. Some figures have been replaced with new ones. We are confident that this popular fundamental book of HUMAN ANATOMY For B.Sc. Nursing Students will be the most useful anatomy book for B.Sc nursing and allied students. Critisim, comments and suggestions for further improvement of the next edition are welcomed.</p>', 180, 'uploads/290120201580290204.jpg', 2, 'uploads/011120191572586827.jpg', 'uploads/280120201580197489.jpg', 'uploads/011120191572586780.jpg', 'uploads/280120201580197504.jpg', 'uploads/280120201580197513.jpg', 'Medical ', '', NULL, NULL, NULL, NULL, '260', NULL),
(48, 'Gorgeous Unstitched Lawn ', 28, 4, '<p><span>Lawn is the fabric which is made with a combination of linen and cotton, which majorly contains the cotton which result in smooth and comfortable fabric which is perfect for wearing in summer season.</span></p>', 1640, 'uploads/No-code-1150--1640.jpg', 2, 'uploads/121220191576131534.jpg', 'uploads/121220191576131547.jpg', 'uploads/121220191576131558.jpg', 'uploads/121220191576131571.jpg', NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, '1800', NULL),
(30, 'Biolif Hair Gro Therapy - 250ml', 30, 28, '<h2 class=\"pdp-mod-section-title outer-title\" data-spm-anchor-id=\"a2a0e.pdp.0.i3.3298680aChqGOQ\">Product details of Biolif Hair Gro Therapy - 250ml</h2>\r\n<div class=\"pdp-product-detail\" data-spm=\"product_detail\">\r\n<div class=\"pdp-product-desc \">\r\n<div class=\"html-content pdp-product-highlights\">\r\n<ul>\r\n<li>For Men and Women</li>\r\n<li>For All Types of Hair</li>\r\n<li>No Side Effects</li>\r\n<li>Pure Natural</li>\r\n<li>Reduces Hair Fall</li>\r\n<li>Prevents Baldnes</li>\r\n<li>Improves Hair Growth</li>\r\n<li>Reduces Hair Breakage</li>\r\n<li>Treats Damaged Hair</li>\r\n</ul>\r\n</div>\r\n</div>\r\n</div>', 1250, 'uploads/09b2a68c66.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Hair Care', '', NULL, NULL, NULL, NULL, NULL, NULL),
(31, 'Argan Oil Hydrating Hair Mask - 220ml', 30, 29, '<h2 class=\"pdp-mod-section-title outer-title\" data-spm-anchor-id=\"a2a0e.pdp.0.i1.27d51ecbNU2pgY\">Product details of Argan Oil Hydrating Hair Mask - 220ml</h2>\r\n<div class=\"pdp-product-detail\" data-spm=\"product_detail\">\r\n<div class=\"pdp-product-desc \">\r\n<div class=\"html-content pdp-product-highlights\">\r\n<ul>\r\n<li>Moroccan Argan Oil Hair Mask is a natural treatment for dry and damaged hair and scalp</li>\r\n<li>Argan Oil Hair Mask is specially formulated to help improve texture and manageability</li>\r\n<li>Leaving hair looking healthy, shiny</li>\r\n<li>Can be used on all hair types.</li>\r\n<li>A smoothing oil for all hair types</li>\r\n</ul>\r\n</div>\r\n<div class=\"html-content detail-content\">\r\n<p>Argan Oil hair mask is enriched with proteins, keratin and infused with Argan Oil which is derived from the Moroccan Argan tree. Its moisturising properties help to revive and nourish dry and damaged hair. Argan Oil hair mask is an intensive treatment that helps rebuild strength and restore elasticity. Argan Oil hair mask is specially formulated to help improve texture and managability, leaving hair looking healthy and shiny and can be used on all types of hair.</p>\r\n</div>\r\n</div>\r\n</div>', 550, 'uploads/d211333a5f.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Hair Care', '', NULL, NULL, NULL, NULL, NULL, NULL),
(32, 'USB 3.1 Pendrive 32GB-Silver', 17, 30, '<h2 class=\"pdp-mod-section-title outer-title\" data-spm-anchor-id=\"a2a0e.pdp.0.i1.5b052d91K5zU3t\">Product details of USB 3.1 Pendrive 32GB-Silver</h2>\r\n<div class=\"pdp-product-detail\" data-spm=\"product_detail\">\r\n<div class=\"pdp-product-desc \">\r\n<div class=\"html-content pdp-product-highlights\">\r\n<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.5b052d91K5zU3t\">Capacity: 32GB</li>\r\n<li>Interface: USB 3.1</li>\r\n<li>Transfer Speed: Read 25 MB/s, Write 8 MB/s</li>\r\n<li>Dimensions: 35 x 12 x 5 mm</li>\r\n<li>Weight: 4.6 g</li>\r\n</ul>\r\n</div>\r\n<div class=\"pdp-mod-specification\">\r\n<h2 class=\"pdp-mod-section-title \">Specifications of USB 3.1 Pendrive 32GB-Silver</h2>\r\n<div class=\"pdp-general-features\">\r\n<ul class=\"specification-keys\">\r\n<li class=\"key-li\"><span class=\"key-title\">Brand</span>\r\n<div class=\"html-content key-value\">Camera Gallery</div>\r\n</li>\r\n<li class=\"key-li\"><span class=\"key-title\">SKU</span>\r\n<div class=\"html-content key-value\">121440860_BD-1041172730</div>\r\n</li>\r\n<li class=\"key-li\"><span class=\"key-title\">Storage Capacity</span>\r\n<div class=\"html-content key-value\">32GB</div>\r\n</li>\r\n</ul>\r\n</div>\r\n<div class=\"box-content\"><span class=\"key-title\">What&rsquo;s in the box</span>\r\n<div class=\"html-content box-content-html\">USB 3.1 Pendrive 32GB-Silver</div>\r\n</div>\r\n</div>\r\n</div>\r\n</div>', 380, 'uploads/fd80008ce4.jpg', 3, NULL, NULL, NULL, NULL, NULL, 'Pen Drive', '', NULL, NULL, NULL, NULL, NULL, NULL),
(33, 'Lenovo TAB E7 3G', 17, 31, '<p><span>Model - Lenovo TAB E7 3G</span><br /><span>Processor Type - MediaTek Processor</span><br /><span>Processor Speed - 1.3GHz</span><br /><span>RAM - 1GB</span><br /><span>Internal Memory - 16GB</span><br /><span>Display Type - TN Display</span><br /><span>Display Size - 7 inch</span><br /><span>Screen Resolution - 1024 x 600</span><br /><span>Connectivity - WiFi, Bluetooth</span></p>', 9800, 'uploads/71737dddf9.jpg', 4, 'uploads/051120191572947043.jpg', 'uploads/051120191572947050.jpg', NULL, NULL, NULL, 'Tablet PC', '', NULL, NULL, NULL, NULL, NULL, NULL),
(34, 'HUAWEI MediaPad T3 7', 17, 32, '<p><span>Model - HUAWEI MediaPad T3 7</span><br /><span>Processor Type - MTK MT8127 Quad-core A7 Processor</span><br /><span>RAM - 1GB</span><br /><span>Processor Speed - 1.3GHz</span><br /><span>Internal Memory - 8GB</span><br /><span>Display Type - IPS Display</span><br /><span>Display Size - 7\"</span><br /><span>Screen Resolution - 1024 x 600</span></p>', 11500, 'uploads/36fc00e53f.jpg', 4, 'uploads/051120191572947428.jpg', 'uploads/051120191572947435.jpg', 'uploads/051120191572947441.jpg', NULL, NULL, 'Tablet PC', '', NULL, NULL, NULL, NULL, NULL, NULL),
(35, 'Huawei MediaPad T3', 17, 32, '<p><span>Model - Huawei MediaPad T3</span><br /><span>Processor Type - Qualcomm MSM8917 Quad Core A53</span><br /><span>RAM - 2GB</span><br /><span>Processor Speed - 1.4GHz</span><br /><span>Internal Memory - 16GB ROM</span><br /><span>Display Type - IPS Display</span></p>', 17500, 'uploads/4bbd7670f7.jpg', 4, 'uploads/051120191572947664.jpg', 'uploads/4bbd7670f7.jpg', '', NULL, NULL, 'Tablet PC', '', NULL, NULL, NULL, NULL, NULL, NULL),
(40, 'Citizen Women\'s Eco-Drive Two-Tone Stainless Steel Watch', 12, 4, '<p><strong>CITIZEN</strong></p>\r\n<p align=\"justify\">Band Color: Silver</p>\r\n<p align=\"justify\">Two-tone stainless steel bracelet watch with white dial featuring date window at three o\'clock</p>\r\n<p align=\"justify\">27 mm stainless steel case with mineral dial window</p>\r\n<p align=\"justify\">Japanese quartz movement with analog display</p>\r\n<p align=\"justify\">Stainless steel band with fold-over-clasp-with-double-push-button closure. Pull the crown out one step to the time setting position Water resistant to 100 m (330 ft): In general, suitable for swimming and snorkeling, but not scuba diving</p>', 14000, 'uploads/amaon-141219_4.png', 0, '', '', NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, '', 'https://www.amazon.com/Citizen-Womens-Eco-Drive-Two-Tone-EW3144-51A/dp/B0019KBDOM/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=6c3b2e9bd4d37a334b03c6f2877f3244&creativeASIN=B0019KBDOM'),
(42, 'Hanes Men\'s Pullover EcoSmart Fleece Hooded Sweatshirt', 8, 4, '<p><strong>HANES</strong></p>\r\n<p align=\"justify\">50% Cotton, 50% Polyester</p>\r\n<p align=\"justify\">Machine Wash</p>\r\n<p align=\"justify\">Cozy 7.8-ounce fleece made with up to 5 percent polyester created from recycled plastic</p>\r\n<p align=\"justify\">Pill-resistant fabric with high-stitch density for durability</p>\r\n<p align=\"justify\">Cozy hood with dyed-to-match adjustable draw cord</p>\r\n<p align=\"justify\">Ribbed waistband and cuffs, split kangaroo pocket</p>', 900, 'uploads/MensPullover-161219.jpg', 0, '', '', NULL, NULL, NULL, 'Mens-Pullover', '', NULL, NULL, NULL, NULL, '', 'https://www.amazon.com/Hanes-Pullover-EcoSmart-Fleece-Hoodie/dp/B00JUM2VAQ/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=8fd83e68e7efb20c6f2fb9e0f639d086&creativeASIN=B00JUM2VAQ'),
(41, 'Casio Men\'s G-Shock Classic Analog-Digital Watch', 12, 4, '<p><strong>CASIO</strong></p>\r\n<p align=\"justify\">Made in USA</p>\r\n<p align=\"justify\">Features 1/100 second stopwatch  with measuring capacity of 23:59\'59.99\" with measuring unit: 1/100 second (for the first 60 minutes)1 second (after 60 minutes) and measuring mode with elapsed time and auto calendar (pre-programmed until the year 2039) with approximate battery life of 3 years</p>\r\n<p align=\"justify\">Protective mineral crystal dial window</p>\r\n<p align=\"justify\">Features chronograph, dual time display, luminosity, shock resistance, and stopwatch</p>\r\n<p align=\"justify\">Water resistant to 660 feet (200 M): suitable for recreational scuba diving</p>\r\n<p align=\"justify\">Accuracy +/- 15 seconds per month</p>', 8500, 'uploads/amazon_151219.jpg', 0, '', '', NULL, NULL, NULL, 'Men\'s G-Shock Classic Analog-Digital Watch', '', NULL, NULL, NULL, NULL, '', 'https://www.amazon.com/Casio-G100-1BV-G-Shock-Classic-Ana-Digi/dp/B000AR7S3A/ref=as_sl_pc_tf_til?tag=masudalir-20&linkCode=w00&linkId=f2d5a3482036c7e5cae91c9706e5a7e7&creativeASIN=B000AR7S3A'),
(45, 'Womens Half Sleeves Medical Apron', 33, 26, '<ul class=\"a-unordered-list a-vertical a-spacing-none\">\r\n<li>Special Cotton</li><li><span class=\"a-list-item\">Perfectly Designed, Shaped And Stitched For Professional Look And Comfort In Work</span></li>\r\n<li><span class=\"a-list-item\">Regular Fit, Half Sleeves, Mid Thigh Length, Back Lower Slit, Coat Pattern, Front Open Button Closure</span></li>\r\n<li><span class=\"a-list-item\">Soft And Wrinkle Resistant Polyester Cotton Fabric</span></li>\r\n<li><span class=\"a-list-item\">Care Instructions: Normal Wash</span></li>\r\n<li><span class=\"a-list-item\">Colour: White, Pockets: Two Lower Pockets</span></li>\r\n</ul>', 850, 'uploads/7e4ecbc180.jpg', 2, NULL, NULL, NULL, NULL, NULL, 'Apron', '', NULL, NULL, NULL, NULL, NULL, NULL),
(49, 'Redmi Y3', 34, 35, '<p><span>Released 2019, April</span></p>\r\n<p><span>Dual SIM</span></p>\r\n<p><span>6.26 inch screen,&nbsp;</span><span>720 x 1520 resolution</span></p>\r\n<p><span>4GB RAM</span></p>\r\n<p><span>64GB internal storage</span></p>\r\n<p><span>12MP + 2MP rear camera</span></p>\r\n<p><span>32MP selfie camera</span></p>\r\n<p><span>4000 mAh battery</span></p>', 12000, 'uploads/b8f2b158c4.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, NULL),
(50, 'Mi A3', 34, 35, '<p><span>Released 2019, July</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>Dual SIM</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>6.01 Inch, 720 x 1560 resolution</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>4GB RAM</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>64GB internal storage</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>48 MP + 8 MP + 2 MP triple rear camera</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>32MP selfie camera</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>4030 mAh battery</span></span></span></p>', 16000, 'uploads/764d0958c0.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, NULL),
(51, 'Pocophone F1', 34, 35, '<p><span>Released 2018, August</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>Dual SIM</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>6.18 inch screen,&nbsp;1080 x 2246 resolution&nbsp;</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>6GB RAM</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>64GB internal storage</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>12MP + 5MP rear camera</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>20MP selfie camera</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>4000 mAh battery</span></span></span></p>', 21500, 'uploads/726001909e.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, NULL),
(52, 'Redmi Note 8', 34, 35, '<p><span>Android v9.0 (Pie)</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>Dual SIM</span></span></span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>Octa core ( 2GHz )</span></span></span></p>\r\n<p><span>6.53 inches (16.23 cm) ,<span>&nbsp;</span></span><span>1080x2340 px, 403 PPI&nbsp;</span><span>IPS LCD</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>4GB RAM</span></span></span></p>\r\n<p><span>Snapdragon 665</span><span><span style=\"font-family: Arimo, Arial;\"><span><br /></span></span></span></p>\r\n<p><span>64 GB internal storage, expandable upto 256 GB</span></p>\r\n<p><span>48 + 8 + 2 + 2 MP Quad Rear Cameras ,&nbsp;</span><span>Dual LED Flash</span><span><span>&nbsp;,&nbsp;</span></span><span>13 MP Front Camera</span></p>\r\n<p><span>20 MP Front Camera</span></p>\r\n<p><span>4000 mAh battery with Quick Charging&nbsp;</span></p>', 15000, 'uploads/6e386fdfd1.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, NULL),
(53, 'Redmi Note 8 Pro', 34, 35, '<p><span>Android v9.0 (Pie)</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>Dual SIM</span></span></span></p>\r\n<p><span>6.53 inches (16.59 cm) bezel-less display with waterdrop notch</span></p>\r\n<p><span><span style=\"font-family: Arimo, Arial;\"><span>4GB RAM</span></span></span></p>\r\n<p><span>64 GB internal storage, expandable upto 256 GB</span></p>\r\n<p><span>64 + 8 + 2 + 2 MP Quad Rear Cameras</span></p>\r\n<p><span>20 MP Front Camera</span></p>\r\n<p><span>4500 mAh battery with Quick Charging v4.0, charges upto 30% in 21 minutes</span></p>', 21000, 'uploads/7e16a1180e.jpg', 2, NULL, NULL, NULL, NULL, NULL, 'Electronic Components & Home Appliances', '', NULL, NULL, NULL, NULL, NULL, NULL),
(54, 'Sensitive Soft Toothbrush (3 pcs)', 30, 36, '<p><strong><strong>3 pieces of&nbsp;<strong>Sensitive toothbrush is only 150 Taka</strong></strong></strong></p>\r\n<p><strong>Sensitive toothbrush</strong> has been specifically designed for a daily clean and <strong>brush</strong> of <strong>sensitive teeth</strong>. Its bristles are designed to be gentle on <strong>sensitive teeth</strong> and gums. Its head is specially designed to provide effective cleaning even in the hard to clean areas.</p>\r\n<ul>\r\n<li>Imported From China</li>\r\n<li>With Box</li>\r\n<li>Insect germs protection</li>\r\n<li>Supper Soft</li>\r\n<li>Sensitive Toothbrush</li>\r\n<li>Brand: Hawaiian</li>\r\n<li>Intensive Dental Care</li>\r\n<li>Controls Germs</li>\r\n<li>Offers Fresh Breath &amp; Teeth</li>\r\n<li>Keeps Sensitivity At Bay</li>\r\n<li>Gives Whiter Teeth</li>\r\n<li>Controls Tooth Decay</li>\r\n<li>Soft bristles are gentle on the gums</li>\r\n<li>Designed with professionals, remove plaque and food debris</li>\r\n</ul>\r\n<p>SENSETIVE&nbsp; is a registered trademark</p>', 150, 'uploads/46080f1808.jpg', 1, 'uploads/260120201580027023.jpg', 'uploads/260120201580027033.jpg', NULL, NULL, NULL, 'Toothbrush', '', NULL, NULL, NULL, NULL, '210', NULL),
(55, 'Hawaiian Soft Toothbrush with Environmental Protection(3 pcs)', 30, 37, '<p><strong><strong>3 pieces of&nbsp;<strong>Hawaiian Soft Toothbrush only;180 Taka</strong></strong></strong></p>\r\n<p><strong>Hawaiian Soft Toothbrush with Environmental Protection</strong></p>\r\n<p>The Hawaiian Soft Toothbrush with Environmental Protection is professionally designed. It cleans teeth. Help clean teeth and scrub your teeth. Effective brushing and gentle gum care. Excellent penetrating into hard-to-reach points between teeth and gum. The Dentists recommend changing your toothbrush every 3 months.</p>\r\n<p>What&rsquo;s in the box:</p>\r\n<p>Hawaiian Soft Toothbrush with Environmental Protection</p>\r\n<ul>\r\n<li>Imported From China</li>\r\n<li>With Box</li>\r\n<li>Insect germs protection</li>\r\n<li>Supper Soft</li>\r\n<li>Sensitive Toothbrush</li>\r\n<li>Brand: Hawaiian</li>\r\n<li>Intensive Dental Care</li>\r\n<li>Controls Germs</li>\r\n<li>Offers Fresh Breath &amp; Teeth</li>\r\n<li>Keeps Sensitivity At Bay</li>\r\n<li>Gives Whiter Teeth</li>\r\n<li>Controls Tooth Decay</li>\r\n<li>Soft bristles are gentle on the gums</li>\r\n<li>Designed with professionals, remove plaque and food debris</li>\r\n</ul>', 180, 'uploads/d129dde46d.jpg', 2, 'uploads/260120201580010857.jpg', 'uploads/260120201580026923.jpg', 'uploads/260120201580026948.jpg', NULL, NULL, 'Toothbrush', '', NULL, NULL, NULL, NULL, '300', NULL),
(56, 'Hi Speedy Color Cream Hair Color', 30, 38, '<p><span>Hair care products are one of the most important parts of your daily routine and without appropriate measures being taken, it can lead to significant concerns about hair. Everyone needs to be more conscious and serious about good quality products for taking care of his/her hair. Including hair care product are shampoo, Conditioner, hair spy, hair oil, hair serum, hair pack, hair protein treatment etc.</span></p>\r\n<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i1.4cae71c7kUi0pg\">Product Type: Hair Color</li>\r\n<li>Gender: All</li>\r\n<li>Capacity: 40 gm</li>\r\n<li>Supper rich color</li>\r\n<li>For supper soft hair</li>\r\n</ul>', 390, 'uploads/d6830a6fa4.jpg', 2, 'uploads/260120201580026864.jpg', 'uploads/260120201580026874.jpg', NULL, NULL, NULL, 'Hi Speedy', '', NULL, NULL, NULL, NULL, '450', NULL),
(57, 'Genuine Leather Wallet', 35, 39, '<p><span>Wallet is a handled medium-to-large bag that is often fashionably designed using original leather. The term \"Wallet\" originally referred to a small bag for holding coins. It is still used to refer to a small coin bag.</span></p>\r\n<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">100% Best Quality Product</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Product Type: Men\'s Wallet</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Material: 100% Genuine Leather</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Color: Deep Blue</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Country Origin Bangladesh</li>\r\n</ul>', 750, 'uploads/f2c5a25eda.jpg', 1, 'uploads/270120201580102038.jpg', NULL, NULL, NULL, NULL, 'Wallet', '', NULL, NULL, NULL, NULL, NULL, NULL),
(58, 'Genuine Leather Wallet', 35, 39, '<p><span>Wallet is a handled medium-to-large bag that is often fashionably designed using original leather. The term \"Wallet\" originally referred to a small bag for holding coins. It is still used to refer to a small coin bag.</span></p>\r\n<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">100% Best Quality Product</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Product Type: Men\'s Wallet</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Material: 100% Genuine Leather</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Color:&nbsp;<span>Chocolate</span></li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Country Origin Bangladesh</li>\r\n</ul>', 870, 'uploads/48aeec6427.jpg', 2, 'uploads/270120201580102015.jpg', NULL, NULL, NULL, NULL, 'Wallet', '', NULL, NULL, NULL, NULL, NULL, NULL),
(59, 'Leather Formal Belt', 35, 39, '<p><span>This belt is a flexible band or strap which is made of leather and worn around the waist. This leather belt is highly constructed for longer endurance and better upholding. It can support trousers or other articles of clothing.</span></p>\r\n<ul>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">100% Best Quality Product</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Material: 100% Genuine Leather</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Color: Deep Blue</li>\r\n<li data-spm-anchor-id=\"a2a0e.pdp.product_detail.i0.27cb3fb51sIooc\">Country Origin Bangladesh</li>\r\n</ul>\r\n<p><span><br /></span></p>', 1050, 'uploads/8d5f6d887d.jpg', 1, 'uploads/280220201582904609.jpg', NULL, NULL, NULL, NULL, 'Belt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(60, 'Semi-Stitched Cotton 3 pcs 08 - Multicolor - RTC', 28, 41, '<p>Cash on Delivery</p><p>Semi-Stitched Cotton 3 pcs 08 - Multicolor - RTC<br />Top: Soft cotton e à¦¬à§à¦²à¦• à¦•à¦°à¦¾. à¦¸à¦¾à¦¥à§‡ katha stitched à¦“ applique à¦•à¦¾à¦œ. Back side kaj kora. Length 49.<br />Dupatta: 2.5/5.5 à¦¬à§à¦²à¦• à¦•à¦°à¦¾<br />Botto: 3meter Cotton block</p>\r\n<p>&nbsp;</p>\r\n<p>Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---</p>\r\n<p>Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1350, 'uploads/ef43dbdc4b.jpg', 5, NULL, NULL, NULL, NULL, NULL, 'Semi-Stitched', '', NULL, NULL, NULL, NULL, NULL, NULL),
(61, 'FLORAL BY AAA DESIGN STUDIO', 28, 42, '<p>Cash on Delivery</p>\r\n<p>FLORAL BY AAA DESIGN STUDIO - 11001 - GBS<br />TOP: <br />COTTON SATIN DIGITAL PRINT WITH ACCESSORIES WORK</p>\r\n<p>BOTTOM: <br />PURE COTTON DYED</p>\r\n<p>DUPATTA: <br />PURE BEMBERG PRINT<br /> <br />Semi Stitched</p>\r\n<p>Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---<br />Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1590, 'uploads/701aae3f55.jpg', 5, 'uploads/280120201580190895.jpg', NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, NULL, NULL),
(62, 'Juvi Fashion Eshaal', 28, 43, '<p>Cash on Delivery</p><p>Juvi Fashion Eshaal vol-10 - D.No. 57003 - GBS</p>\r\n<p>Top : Faux Georgette With Heavy Embroidery<br />Bottom : Heavy Santoon<br />Inner- Heavy Santoon <br />Dupatta : Nazneen Chiffon And Net With Heavy Embroidery</p>\r\n<p><br />Delivery : 10 days</p>\r\n<p><br />Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---</p>\r\n<p>Disclaimer : <br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 2350, 'uploads/d64e604c28.jpg', 5, 'uploads/280120201580190871.jpg', NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, NULL, NULL),
(63, 'Libas Embroidered Lawn', 28, 45, '<p>Libas Embroidered Lawn 3pcs Un-Stitched Suit Vol 3 - D-02a - GBS</p>\r\n<p>Fabric: Lawn<br />3 Meter Embroidered Lawn Shirt<br />2.5 Meter Printed Lawn Dupatta<br />2.5 Meter Trouser</p>\r\n<p><br />Unstitched</p>\r\n<p><br />Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---<br />Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1750, 'uploads/d73e1f3b2b.jpg', 5, 'uploads/280120201580190784.jpg', NULL, NULL, NULL, NULL, 'Shoes', '', NULL, NULL, NULL, NULL, NULL, NULL),
(64, 'Kalarang Amrut', 28, 46, '<p>Kalarang Amrut Vol 2 - 803 - GBS<br />Top: JAM SILK COTTON WITH EMBROIDERY WORK AND HANDWORK</p>\r\n<p>Bottom: PURE COTTON</p>\r\n<p>Dupatta: PURE SILK</p>\r\n<p>Unstitched</p>\r\n<p>Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---</p>\r\n<p>Disclaimer : <br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1855, 'uploads/35028f2751.jpg', 5, 'uploads/280120201580190691.jpg', NULL, NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO `tbl_product` (`productId`, `productName`, `catId`, `brandId`, `body`, `price`, `image`, `type`, `image1`, `image2`, `image3`, `image4`, `image5`, `subcatName`, `productType`, `image6`, `image7`, `image8`, `image9`, `pricePre`, `link`) VALUES
(65, 'Kalarang Amrut Vol 2 - 802 - GBS', 28, 46, '<p>Kalarang Amrut Vol 2 - 802 - GBS</p>\r\n<p>Top: JAM SILK COTTON WITH EMBROIDERY WORK AND HANDWORK</p>\r\n<p>Bottom: PURE COTTON</p>\r\n<p>Dupatta: PURE SILK</p>\r\n<p>Unstitched</p>\r\n<p>Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---</p>\r\n<p>Disclaimer : <br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 2050, 'uploads/281138a4e0.jpg', 5, 'uploads/280120201580190676.jpg', NULL, NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, NULL, NULL),
(66, 'Vinay Fashion Kaseesh Mehfil', 28, 40, '<p>Vinay Fashion Kaseesh Mehfil - 10144</p>\r\n<p>Salwar Kameez - RAF<br />FABRIC: Georgette with Embroidery <br />BOTTOM: Fancy<br />DUPATTA: Fancy<br />--- <br />Original Indian Catalog<br />---<br />Delivery: Within 48 hours<br />---<br />Lowest &amp; Cheapest wholesale prices<br />---<br />Return Policy:<br />à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤<br />à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤<br />---<br />Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---<br />Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 2800, 'uploads/483b7d04d1.jpg', 5, 'uploads/280120201580190654.jpg', NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, NULL, NULL),
(67, 'Mumtaz Arts Kasheeda Kari ', 28, 47, '<p>Mumtaz Arts Kasheeda Kari - 3004 - UNC<br />Top: Pure Pashmina Digital Print</p>\r\n<p>Bottom: Pure Pashmina</p>\r\n<p>Dupatta: Pure Pashmina Digital Print</p>\r\n<p>Unstitched</p>\r\n<p>Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---<br />Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1550, 'uploads/0a422ee09d.jpg', 5, 'uploads/280120201580190633.jpg', NULL, NULL, NULL, NULL, 'Shalwar Kameez', '', NULL, NULL, NULL, NULL, NULL, NULL),
(69, 'Firdous Exclusive Collection', 28, 48, '<p>Firdous Exclusive Collection - 6192 - ASI<br />Top Fabric: Pashmina Embroidered</p>\r\n<p>Bottom Fabric: Pashmina</p>\r\n<p>Dupatta Fabric: Pashmina Shawl Print</p>\r\n<p>Semi Stitched</p>\r\n<p>Delivery: Inside Dhaka 3-4 days</p>\r\n<p>--<br />Exchange Policy:<br />à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-<br />à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ<br />à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€<br />à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸<br />---<br />Disclaimer<br />Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1380, 'uploads/b788cfc2ee.jpg', 5, 'uploads/300120201580367816.jpg', NULL, NULL, NULL, NULL, 'Unstitched Fabric', '', NULL, NULL, NULL, NULL, NULL, NULL),
(70, 'Anti Snoring Device - 189-HMS', 18, 20, '<p>Anti Snoring Device helps smooth sleep, prevent sleep apnoea.</p>', 280, 'uploads/449ac603a5.jpg', 3, NULL, NULL, NULL, NULL, NULL, 'Semi-Stitched', '', NULL, NULL, NULL, NULL, NULL, NULL),
(71, 'Anti-Theft Classic Mini Shoulder Bag', 37, 4, '<ul>\r\n<li>Locking main compartment</li>\r\n<li>Slash-resistant body construction and slash-resistant, adjustable shoulder strap attaches to post or chair</li>\r\n<li>RFID blocking card and passport slots. Front and rear pockets</li>\r\n<li>Removable LED light; Size: 9&rdquo; x 8&rdquo; x 2&rdquo;</li>\r\n</ul>', 999, 'uploads/c961186b14.jpg', 2, 'uploads/070220201581049602.jpg', NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL),
(72, 'Medical Alcohol Prep Pad ', 33, 50, '<ul>\r\n<li>*STERILE - Each alcohol prep pad is individually wrapped an sealed to keep it sterile</li>\r\n<li>*FOUR LAYER WRAPPER- The 4 layer wrap provides an airtight seal which prevents leakage and drying out</li>\r\n<li>*70% SATURATED - Saturated with 70% Isopropyl Alcohol for optimum anti-bacterial action</li>\r\n<li>*ANTISEPTIC - Use this as an antiseptic for preparation of the skin prior to injection</li>\r\n<li>\r\n<p><strong>100 pcs/packet</strong></p>\r\n</li>\r\n</ul>', 200, 'uploads/f5413aa0d7.jpg', 4, 'uploads/070220201581050835.jpg', NULL, NULL, NULL, NULL, 'Medical Alcohol Prep Pad ', '', NULL, NULL, NULL, NULL, NULL, NULL),
(73, 'BLOOD LANCETS ', 33, 0, '<h3>Product Specification</h3>\r\n<table border=\"0\" cellpadding=\"0\">\r\n<tbody>\r\n<tr>\r\n<td>\r\n<p>Material</p>\r\n</td>\r\n<td>\r\n<p>Plastic</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Usage/Application</p>\r\n</td>\r\n<td>\r\n<p>Hospital</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Model Name/Number</p>\r\n</td>\r\n<td>\r\n<p>Lancet Plastic</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Product Type</p>\r\n</td>\r\n<td>\r\n<p>Lancet</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Sterility</p>\r\n</td>\r\n<td>\r\n<p>Fine Gauge</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Packaging Size</p>\r\n</td>\r\n<td>\r\n<p>100pcs per packet</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Packaging Type</p>\r\n</td>\r\n<td>\r\n<p>corrugated</p>\r\n</td>\r\n</tr>\r\n<tr>\r\n<td>\r\n<p>Minimum Order Quantity</p>\r\n</td>\r\n<td>\r\n<p>1 Packet</p>\r\n</td>\r\n</tr>\r\n</tbody>\r\n</table>', 250, 'uploads/6e8d1fab9b.jpg', 4, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL),
(74, 'Complete kit for measuring blood glucose ', 33, 51, '<p>The new generation of Omnitest<sup>&reg;</sup> blood glucose meters convinces with a combination of modern design, easy handling and accurate measurement results.</p>\r\n<p><strong>Advantages at a glance: </strong></p>\r\n<ul>\r\n<li>Sample volume of 0.5 &micro;L, measurement time of 5 seconds.</li>\r\n<li>Automatic coding eliminates potential user errors.</li>\r\n<li>Convenient strip ejector for safe disposal of used test strip.</li>\r\n<li>Large, enlightened LCD screen and test strip port.</li>\r\n<li>Marking function for pre- and post meal, general markings and tests with control solution.</li>\r\n<li>Five different customizable alarms.</li>\r\n<li>Target level function to show the difference to the pre-defined target level.</li>\r\n<li>Calculation of average results for 7, 30 and 90 days.</li>\r\n<li>Memory capacity of 500 readings with date and time.</li>\r\n<li>Easy data transfer to a computer: DIABASS<sup>&reg;</sup> or diasend<sup>&reg;</sup>.</li>\r\n<li>Kit includes: Omnitest<sup>&reg;</sup> 5 meter with batteries, Omnican<sup>&reg;</sup> Lance lancing device, 10 Omnican<sup>&reg;</sup> Lance soft lancets, 10 Omnitest<sup>&reg;</sup> 5 test strips, check strip for functional control, meter case.</li>\r\n</ul>\r\n<p>Measurement accuracy fulfills the tightened requirements of ISO 15197:2013. The device is intended only for in vitro diagnostic use.</p>', 2000, 'uploads/11713ebb1e.jpg', 4, 'uploads/070220201581051003.jpg', NULL, NULL, NULL, NULL, 'Measuring Blood Glucose ', '', NULL, NULL, NULL, NULL, NULL, NULL),
(75, 'Tynor Anklet Leg', 33, 49, '<p><strong>Tynor Anklet L 2 Pcs</strong></p>\r\n<p><strong>Code: </strong>D 03<br /> <strong>Sizes Available: </strong>S, M, L, XL</p>\r\n<p><strong>Anklets</strong> are tubular supports widely used in orthopaedic practice to provide mild compression, warmth &amp; support to the ankle joint, to allay pain and inflammation generally associated with old age, arthritis, sports etc.</p>\r\n<ul>\r\n<li>Four way stretch</li>\r\n<li>Two layered fabric</li>\r\n<li>Hypoallergenic</li>\r\n<li>Uniform compression</li>\r\n<li>Simple pull on application</li>\r\n</ul>\r\n<ul>\r\n<li>Bi-layered, cotton on the inside, a dermophillic interphase improves sweat absorption, comfort and compliance.</li>\r\n<li>Bi-layered, nylon on the outside ensures durability, improves aesthetics and color fastness.</li>\r\n<li>Four-way stretchable fabric, ensures effective compression along with comfort.</li>\r\n<li>Two layered with interwoven air space, retains body heat effectively, speeds up healing and allays pain.</li>\r\n</ul>', 441, 'uploads/29a7ec26e8.jpg', 4, 'uploads/070220201581051248.jpg', NULL, NULL, NULL, NULL, 'Ankle Leg', '', NULL, NULL, NULL, NULL, NULL, NULL),
(76, 'Wrist Brace With Thumb ', 33, 49, '<h1><span class=\"a-size-large\"><span lang=\"EN-GB\">Tynor Wrist Brace With Thumb - Universal </span></span></h1>\r\n<p>&nbsp;</p>\r\n<p><strong>Code: </strong>E 06<br /> <strong>Sizes Available: </strong>Universal</p>\r\n<p><strong>Wrist brace with thumb is designed to support,</strong> protect and partially immobilize the wrist and the palm while allowing free and natural movement of the thumb and fingers. It compresses the area and retains the body heat to allay local pain and inflammation.</p>\r\n<ul>\r\n<li>Extra grip.</li>\r\n<li>Extra porous</li>\r\n<li>Controlled compression.</li>\r\n<li>Anatomical thumb placement.</li>\r\n</ul>\r\n<ul>\r\n<li>Anatomical thumb opening ensure thumb remains relaxed in abduction position. It improves comfort, ensures no fatigue and provides better pain relief. It allows free and natural movement of the thumb and fingers.</li>\r\n<li>High quality, striped elastic webbing is strong and durable, has high porosity, and excellent compressive strength, provides comfortable touch and feel. It has high modulus of elasticity, retains shape and size for a long time.</li>\r\n<li>Hook loop closures provide customized and optimal compression, ensure better fitting, universal sizing, easy application and removal.</li>\r\n</ul>', 315, 'uploads/d230759f71.jpg', 4, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL),
(77, 'Over Head Pully', 33, 49, '<h1>OVER HEAD PULLY- UNIVERSAL</h1>\r\n<p>Code: H-18</p>\r\n<p>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<em> Physical Therapy Shoulder Tool</em></p>\r\n<p><em>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Helps Enhance Range of Motion for Shoulder Pain and Surgery Recovery</em></p>\r\n<p><em>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Metal Bracket Door Attachment</em></p>\r\n<p>TheTheraBand Shoulder Pulley is an essential tool for people undergoing shoulder rehabilitation in regaining and maintaining a range of motion. The adjustable rope length offers custom fit and versatility, and the soft foam handles provide superior comfort during use.&nbsp;</p>\r\n<ul>\r\n<li>Specifically designed to assist patients undergoing shoulder rehab</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<ul>\r\n<li>Helps regain and maintain range of motion</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<ul>\r\n<li>Features a unique rope that\'s divided into sections</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<ul>\r\n<li>Provides immediate feedback on progress</li>\r\n</ul>\r\n<p>&nbsp;</p>\r\n<ul>\r\n<li>Anchors to the top of a door or at any point along a standard door jamb for ease of overhead use</li>\r\n</ul>\r\n<p><span class=\"a-size-large\"><span lang=\"EN-GB\"><br /></span></span></p>', 478, 'uploads/979decba56.jpg', 4, NULL, NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL),
(78, 'Contoured L.S. Belt  ', 33, 49, '<h1>Tynor Contoured L.S.Belt&nbsp; Oac&nbsp; XL</h1>\r\n<p><strong>&nbsp;</strong></p>\r\n<p><strong>Code: </strong>L- 01<br /> <strong>Sizes Available: </strong>S, M, L, XL, XXL</p>\r\n<p><strong>Contoured L.S. Support </strong>is scientifically designed to support and immobilize the lumbo sacral region and correct the postural deformity to allay low back pain syndrome. It has rigid, malleable and contoured back splints which can be customized for correct posture and most effective immobilization.</p>\r\n<ul>\r\n<li>Customizable for correct posture</li>\r\n<li>Double pull mechanism</li>\r\n<li>High degree of immobilization</li>\r\n<li>Anatomical preshaped splints</li>\r\n</ul>\r\n<ul>\r\n<li>Anatomically contoured rigid splints maintain the natural low back curve, allay pain due to mechanical stresses, gets rid of postural fatigue, ensure strong back reinforcement for perfect, immobilization.</li>\r\n<li>Aluminum splints are malleable and customizable, offer strong splinting and accurate support for immobilization in the neutral position.</li>\r\n<li>Double pull mechanism ensure secure fitting and better immobilization.</li>\r\n<li>Ethafoam back pad offers high cushioning even in thin sections. Provides better comfort, without compromising immobilization.</li>\r\n<li>Large hook loop panel allows controlled compression, sizing flexibility, easy application and removal of the belt.</li>\r\n</ul>', 1088, 'uploads/b7fe60913d.jpg', 4, 'uploads/070220201581051689.jpg', NULL, NULL, NULL, NULL, '', '', NULL, NULL, NULL, NULL, NULL, NULL),
(79, 'Electric Hot Water Bag', 33, 4, '<p><strong>Electric Hot Bag - Multi color</strong></p>\r\n<ul>\r\n<li>Quality Product</li>\r\n<li>Portable Rechargeable Electric Hot Water Bag</li>\r\n<li>Material: Soft Velvet Cover, Rubber Bag</li>\r\n<li>Eco-friendly - Non-toxic</li>\r\n<li>Weight: Approx 350g</li>\r\n<li>Dimension: 27*19.5 cm / 10.6*8 inches</li>\r\n<li>Target For: Unisex</li>\r\n<li>Hardness: Soft and Smooth</li>\r\n<li>Easy to carry</li>\r\n<li>Improve blood circulation</li>\r\n<li>Automatic temperature control</li>\r\n<li>Charge in 8-12 minutes</li>\r\n</ul>\r\n<p>Velvet electric warm bag is a pouch filled &amp; sealed with the special gel, used to provide warmth, typically whilst in bed, but also for the application of heat to a specific part of the body. Electric hot water heating pad with hand pocket makes hot water bags redundant as it is safe and easy to use indoor/outdoor key features: unlike traditional rubber bottle, heating gel pad can be used for 2-4 hours continuously after a single charge of a 3-4 minute. So longer heat retention auto warm function: on completion of charge, gel pad automatically disconnects from power on attaining required temp - 75-degree charge for 3-4 minutes and the gel remains warm for the next 2-4 hours. This makes it the best portable rechargeable heating pad with no smell and no side effects, easy to use and carry. Shock-proof charge with mobility to carry anywhere in the hotel, train, airport, office, hospital, etc., less electricity consumption for quick relief from - backaches, sprains, muscular and joint pains, abscesses, boils, and women related pains. Works great as hand/feet and body warmer also.</p>', 499, 'uploads/b7f83616ff.jpg', 0, 'uploads/090220201581219658.jpg', 'uploads/090220201581219669.jpg', NULL, NULL, NULL, 'Hot Water Bag', '', NULL, NULL, NULL, NULL, NULL, NULL),
(80, 'Hot Pink Lien Stitched  Embroidery Kirti _D_158_DSZ', 28, 4, '<div>Hot Pink Lilen Stitched Embroidery Kurti - D_158 - DSZ</div>\r\n<div>Fabric Details:&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric -100% Linen with Embroidery Work.</div>\r\n<div>&nbsp;</div>\r\n<div>Size :&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>S-36</div>\r\n<div>M- 38&nbsp;</div>\r\n<div>L-40&nbsp;</div>\r\n<div>XL-42</div>\r\n<div>&nbsp;</div>\r\n<div>Long: 48 inch</div>\r\n<div>&nbsp;</div>\r\n<div>Well Swing,Ready to wear.</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 950, 'uploads/6e4b0d46cc.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Semi-Stitched', '', NULL, NULL, NULL, NULL, NULL, NULL),
(81, 'Gardenia PDL', 28, 53, '<div>Gardenia - PDL</div>\r\n<div>Gardenia&nbsp;</div>\r\n<div>1Pc Kurti</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: 100% Cotton Print</div>\r\n<div>Available Size:&nbsp;</div>\r\n<div>S-38&rsquo;&rsquo; (Chest)</div>\r\n<div>M-39.5&rsquo;&rsquo; (Chest)</div>\r\n<div>L-41&rsquo;&rsquo; (Chest)</div>\r\n<div>XL-42.5&rsquo;&rsquo; (Chest)</div>\r\n<div>&nbsp;</div>\r\n<div>length 38inch</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery: 10 Days&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1200, 'uploads/6701efa0d5.jpg', 5, NULL, NULL, NULL, NULL, NULL, 'Semi-Stitched', '', NULL, NULL, NULL, NULL, NULL, NULL),
(82, 'Daffodil - PDL', 28, 53, '<div class=\"image-details ng-scope\">\r\n<h4 class=\"ng-binding\">Name: Daffodil - PDL</h4>\r\n<div class=\"description\"><span> <span class=\"ng-binding ng-scope\"> S 22 </span><span class=\"ng-binding ng-scope\"> M 27 </span><span class=\"ng-binding ng-scope\"> L 28 </span><span class=\"ng-binding ng-scope\"> XL 28 </span> </span>\r\n<h6>Description:</h6>\r\n<p class=\"ng-binding\">Daffodil - PDL</p>\r\n<p class=\"ng-binding\">Daffodil 1Pc Kurti Fabric: 100% Cotton Print</p>\r\n<p class=\"ng-binding\">Available Size:</p>\r\n<p class=\"ng-binding\">S-38&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">M-39.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">L-41&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">XL-42.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">length 38inch</p>\r\n<p class=\"ng-binding\">Delivery: 10 Days</p>\r\n<p class=\"ng-binding\">&nbsp;</p>\r\n<p class=\"ng-binding\">Exchange Policy: à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</p>\r\n<p class=\"ng-binding\">à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</p>\r\n<p class=\"ng-binding\">à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</p>\r\n<p class=\"ng-binding\">à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</p>\r\n<p class=\"ng-binding\">-- Disclaimer Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>\r\n</div>\r\n</div>', 1200, 'uploads/c04bb9f308.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Stitched', '', NULL, NULL, NULL, NULL, '1200/-', NULL),
(83, 'Peach - PDL', 28, 53, '<p><span><span class=\"ng-binding ng-scope\">S 28 </span><span class=\"ng-binding ng-scope\"> M 29 </span><span class=\"ng-binding ng-scope\"> L 29 </span><span class=\"ng-binding ng-scope\"> XL 30 </span> </span></p>\r\n<h6>Description:</h6>\r\n<p class=\"ng-binding\">Peach - PDL</p>\r\n<p class=\"ng-binding\">Peach 1Pc Kurti Fabric: 100% Cotton Print</p>\r\n<p class=\"ng-binding\">Available Size:</p>\r\n<p class=\"ng-binding\">S-38&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">M-39.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">L-41&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">XL-42.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">length 38inch</p>\r\n<p class=\"ng-binding\">Delivery: 10 Days Exchange Policy:</p>\r\n<p class=\"ng-binding\">&nbsp;</p>\r\n<p class=\"ng-binding\">à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</p>\r\n<p class=\"ng-binding\">à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</p>\r\n<p class=\"ng-binding\">à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</p>\r\n<p class=\"ng-binding\">à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</p>\r\n<p class=\"ng-binding\">--- Disclaimer Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1200, 'uploads/2d67e98128.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Stitched', '', NULL, NULL, NULL, NULL, '1200/-', NULL),
(84, 'Misty - PDL', 28, 53, '<div class=\"image-details ng-scope\">\r\n<h4 class=\"ng-binding\">Name: Misty - PDL</h4>\r\n<div class=\"description\"><span> <span class=\"ng-binding ng-scope\"> S 15 </span><span class=\"ng-binding ng-scope\"> M 30 </span><span class=\"ng-binding ng-scope\"> L 30 </span><span class=\"ng-binding ng-scope\"> XL 23 </span> </span>\r\n<h6>Description:</h6>\r\n<p class=\"ng-binding\">Misty - PDL</p>\r\n<p class=\"ng-binding\">Misty 1Pc Kurti Fabric: 100% Cotton Print</p>\r\n<p class=\"ng-binding\">Available Size:</p>\r\n<p class=\"ng-binding\">S-38&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">M-39.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">L-41&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">XL-42.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">length 38inch</p>\r\n<p class=\"ng-binding\">Delivery: 10 Days Exchange Policy:</p>\r\n<p class=\"ng-binding\">à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</p>\r\n<p class=\"ng-binding\">à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</p>\r\n<p class=\"ng-binding\">à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</p>\r\n<p class=\"ng-binding\">à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸ -</p>\r\n<p class=\"ng-binding\">-- Disclaimer Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>\r\n</div>\r\n</div>', 1200, 'uploads/6d7b143701.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Stitched', '', NULL, NULL, NULL, NULL, '1200/-', NULL),
(85, 'Tulip - PDL', 28, 53, '<p><span><span class=\"ng-binding ng-scope\">S 29 </span><span class=\"ng-binding ng-scope\"> M 30 </span><span class=\"ng-binding ng-scope\"> L 28 </span><span class=\"ng-binding ng-scope\"> XL 29 </span> </span></p>\r\n<h6>Description:</h6>\r\n<p class=\"ng-binding\">Tulip - PDL Tulip</p>\r\n<p class=\"ng-binding\">1Pc Kurti Fabric: 100% Cotton Print</p>\r\n<p class=\"ng-binding\">Available Size: S-38&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">M-39.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">L-41&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">XL-42.5&rsquo;&rsquo; (Chest)</p>\r\n<p class=\"ng-binding\">length 38inch</p>\r\n<p class=\"ng-binding\">Delivery: 10 Days</p>\r\n<p class=\"ng-binding\">Exchange Policy: à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</p>\r\n<p class=\"ng-binding\">à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</p>\r\n<p class=\"ng-binding\">à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</p>\r\n<p class=\"ng-binding\">à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸ ---</p>\r\n<p class=\"ng-binding\">Disclaimer Product color may slightly vary due to photographic lighting sources or your monitor settings.</p>', 1200, 'uploads/c19cf2782a.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Stitched', '', NULL, NULL, NULL, NULL, '1200/-', NULL),
(86, 'Indian Soft Georgette Saree- 170- SGM', 28, 53, '<div>Indian Soft Georgette Saree - 170 - SGM</div>\r\n<div>Product Name: Indian Soft Georgette saree</div>\r\n<div>Fabric: Soft Georgette&nbsp;</div>\r\n<div>Blouse: Yes</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1150, 'uploads/8218415cbf.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(87, 'Indian Soft Georgette Saree- 178- SGM', 28, 53, '<div>Indian Soft Georgette Saree - 178 - SGM</div>\r\n<div>Product Name: Indian Soft Georgette saree</div>\r\n<div>Fabric: Soft Georgette&nbsp;</div>\r\n<div>Blouse: Yes</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1150, 'uploads/88dd7b5791.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(88, 'Indian Chundri Silk Saree- 102- SGM', 28, 53, '<div>Indian Chundri Silk Saree - 101 - SGM</div>\r\n<div>Product Name: Indian Chundri silk saree</div>\r\n<div>Fabric: Chundri silk</div>\r\n<div>Blouse: Yes</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1100, 'uploads/be054b6b14.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(89, 'Indian Soft Georgette Saree- 165- SGM', 28, 53, '<div>Indian Soft Georgette Saree - 165 - SGM</div>\r\n<div>Product Name: Indian Soft Georgette saree</div>\r\n<div>Fabric: Soft Georgette&nbsp;</div>\r\n<div>Blouse: Yes</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1100, 'uploads/7f4fd3151d.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(90, 'LT Fabric Zero Kota Silk Saree-206- AMI', 28, 53, '<div>LT Fabrics Zeel Kota Silk Saree - 206 - AMI</div>\r\n<div>Brand&nbsp; -&nbsp; LT Fabrics</div>\r\n<div>&nbsp;</div>\r\n<div>CATLOGUE -&nbsp; Zeel Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric Details - Kota Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 2100, 'uploads/38e898d704.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(91, 'LT Fabric Zero Kota Silk Saree-204- AMI', 28, 53, '<div>LT Fabrics Zeel Kota Silk Saree - 204 - AMI</div>\r\n<div>Brand&nbsp; -&nbsp; LT Fabrics</div>\r\n<div>&nbsp;</div>\r\n<div>CATLOGUE -&nbsp; Zeel Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric Details - Kota Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 2150, 'uploads/a052e90f20.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(92, 'LT Fabrics Zero Kota Saree-201-AMI', 28, 53, '<div>LT Fabrics Zeel Kota Silk Saree - 201 - AMI</div>\r\n<div>Brand&nbsp; -&nbsp; LT Fabrics</div>\r\n<div>&nbsp;</div>\r\n<div>CATLOGUE -&nbsp; Zeel Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric Details - Kota Silk</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 2200, 'uploads/fc9370925c.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(93, 'Indian Karan Saree Rajtex Exclusive Brand Saree with Blouse Piece-0086- RKT', 28, 0, '<div>Indian Katan Saree Rajtex Exclusive Brand Saree with Blouse Piece- 0086- RKT</div>\r\n<div>Rajtex Exclusive Brand Saree with Hand Work</div>\r\n<div>&nbsp;</div>\r\n<div>Indian Katan Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse piece : Included</div>\r\n<div>&nbsp;</div>\r\n<div>Size: 12Hands&nbsp;&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Color : As Giver Picture</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 3400, 'uploads/7efa8eaa77.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(94, 'Indian Katan Saree Rajtex Exclusive Brand Saree with Blouse Piece-00864- RKT', 28, 53, '<div>Indian Katan Saree Rajtex Exclusive Brand Saree with Blouse Piece- 0084- RKT</div>\r\n<div>Rajtex Exclusive Brand Saree with Hand Work</div>\r\n<div>&nbsp;</div>\r\n<div>Indian Katan Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse piece : Included</div>\r\n<div>&nbsp;</div>\r\n<div>Size: 12Hands&nbsp;&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Color : As Giver Picture</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 3400, 'uploads/f086a0eda0.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(95, 'Indian Katan Saree Rajtex Exclusive Brand Saree with Blouse Piece-0081- RKT', 28, 53, '<div>Indian Katan Saree Rajtex Exclusive Brand Saree with Blouse Piece- 0081- RKT</div>\r\n<div>Rajtex Exclusive Brand Saree with Hand Work</div>\r\n<div>&nbsp;</div>\r\n<div>Indian Katan Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse piece : Included</div>\r\n<div>&nbsp;</div>\r\n<div>Size: 12Hands&nbsp;&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Color : As Giver Picture</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 3400, 'uploads/db1f63b697.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, NULL, NULL),
(96, 'Alveera Son Pari 2 Chiffon Saree-1101-B-AMI', 28, 53, '<div>Alveera Son Pari 2 Chiffon Saree - 1101-B - AMI</div>\r\n<div>Alveera Son Pari 2 Chiffon Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: Chiffon</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse- Running ( Same as saree)</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery time: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1900, 'uploads/99d67b7a5a.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, '1950', NULL);
INSERT INTO `tbl_product` (`productId`, `productName`, `catId`, `brandId`, `body`, `price`, `image`, `type`, `image1`, `image2`, `image3`, `image4`, `image5`, `subcatName`, `productType`, `image6`, `image7`, `image8`, `image9`, `pricePre`, `link`) VALUES
(97, 'Alveera Son Pari 2 Chiffon Saree-1214-A-AMI', 28, 53, '<div>Alveera Son Pari 2 Chiffon Saree - 1214-A - AMI</div>\r\n<div>Alveera Son Pari 2 Chiffon Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: Chiffon</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse- Running ( Same as saree)</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery time: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1950, 'uploads/e235277625.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, '1950', NULL),
(98, 'Alveera Son Pari 2 Chiffon Saree-1214-B-B-AMI', 28, 53, '<div>Alveera Son Pari 2 Chiffon Saree - 1214-B - AMI</div>\r\n<div>Alveera Son Pari 2 Chiffon Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: Chiffon</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse- Running ( Same as saree)</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery time: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1950, 'uploads/3834d4b689.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, '1950', NULL),
(99, 'Alveera Son Pari 2 Chiffon Saree-1217-B-AMI', 28, 53, '<div>Alveera Son Pari 2 Chiffon Saree - 1217-B - AMI</div>\r\n<div>Alveera Son Pari 2 Chiffon Saree</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: Chiffon</div>\r\n<div>&nbsp;</div>\r\n<div>Blouse- Running ( Same as saree)</div>\r\n<div>&nbsp;</div>\r\n<div>Delivery time: 22 days</div>\r\n<div>&nbsp;</div>\r\n<div>Lowest &amp; Cheapest wholesale prices</div>\r\n<div>---</div>\r\n<div>Return Policy:</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦• à¦•à¦°à§‡, à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€ à¦®à§à¦¯à¦¾à¦¨à¦•à§‡ à¦Ÿà¦¾à¦•à¦¾ à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦šà¦²à§‡ à¦†à¦¸à¦¾à¦° à¦ªà¦° à¦•à§‹à¦¨à§‹ à¦…à¦­à¦¿à¦¯à§‹à¦— à¦—à§à¦°à¦¹à¦£ à¦•à¦°à¦¾ à¦¹à¦¬à§‡ à¦¨à¦¾, à¦•à§‹à¦¨à§‹ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ à¦šà§‡à¦žà§à¦œ à¦…à¦¥à¦¬à¦¾ à¦°à¦¿à¦Ÿà¦¾à¦°à§à¦¨ à¦¹à¦¬à§‡ à¦¨à¦¾à¥¤ à¦•à§‹à¦¨à§‹ à¦¸à¦®à¦¸à§à¦¯à¦¾ à¦¥à¦¾à¦•à¦²à§‡ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨ à¦¥à¦¾à¦•à¦¾à¦•à¦¾à¦²à§€à¦¨ à¦†à¦®à¦¾à¦¦à§‡à¦° à¦•à¦² à¦¦à¦¿à¦¬à§‡à¦¨à¥¤</div>\r\n<div>---</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 1950, 'uploads/5fda144bc6.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Sharee', '', NULL, NULL, NULL, NULL, '1950', NULL),
(100, 'Trendy Half Sleeve T- Shirt - T37-21CF', 8, 53, '<div>Trendy Half Sleeve T-Shirt - T37 - 2ICF</div>\r\n<div>Product Type: Half Sleeve T-Shirt</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric: Taiwan CVC Fabric.</div>\r\n<div>&nbsp;</div>\r\n<div>Fabric GSM: 150-160.</div>\r\n<div>&nbsp;</div>\r\n<div>100% Export Quality and 100% Quality control T-Shirt.</div>\r\n<div>&nbsp;</div>\r\n<div>T-Shirt Measurement: Asian and Regular Fit.</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Status: Comfortable and Fashionable Exclusive T-shirt.</div>\r\n<div>&nbsp;</div>\r\n<div>Size: S, M, L, XL, XXL</div>\r\n<div>&nbsp;</div>\r\n<div>Size: S=Long-26, Chest-34</div>\r\n<div>&nbsp;</div>\r\n<div>M=Long-27, Chest-36</div>\r\n<div>&nbsp;</div>\r\n<div>L=Long-28, Chest-38</div>\r\n<div>&nbsp;</div>\r\n<div>XL=Long-29, Chest-40.</div>\r\n<div>&nbsp;</div>\r\n<div>XXL=Long-30, Chest-42</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>&nbsp;</div>\r\n<div>---</div>\r\n<div>&nbsp;</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 150, 'uploads/a70e5fa0dc.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(101, 'Short Sleeve T-Shirt for Men TM14 UPF', 8, 53, '<div>Short Sleeve T-Shirt for Men TM14 - UPF</div>\r\n<div>à¦«à§à¦°à§€ à¦¹à§‹à¦® à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</div>\r\n<div>Product Type: T-Shirt</div>\r\n<div>Main Material: 100% Cotton</div>\r\n<div>GSM :165</div>\r\n<div>Type : Round Neck</div>\r\n<div>Stylish and Fashionable</div>\r\n<div>Size :M.L.XL</div>\r\n<div>M :Length 27\" chest 36\"</div>\r\n<div>L - Length 28\" chest: 38\"</div>\r\n<div>XL - Length 29\" chest 40\"</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 180, 'uploads/3a371bb9a8.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, '180/-', NULL),
(102, 'Short Sleeve T-Shirt for Men TM13 UPF', 8, 53, '<div>Short Sleeve T-Shirt for Men TM13 - UPF</div>\r\n<div>à¦«à§à¦°à§€ à¦¹à§‹à¦® à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</div>\r\n<div>Product Type: T-Shirt</div>\r\n<div>Main Material: 100% Cotton</div>\r\n<div>GSM :165</div>\r\n<div>Type : Round Neck</div>\r\n<div>Stylish and Fashionable</div>\r\n<div>Size :M.L.XL</div>\r\n<div>M :Length 27\" chest 36\"</div>\r\n<div>L - Length 28\" chest: 38\"</div>\r\n<div>XL - Length 29\" chest 40\"</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 180, 'uploads/69f5b36acc.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, '180/-', NULL),
(103, 'Short Sleeve T-Shirt for Men TM06 UPF', 8, 53, '<div>Short Sleeve T-Shirt for Men TM06 - UPF</div>\r\n<div>Product Type: T-Shirt</div>\r\n<div>Main Material: 100% Cotton</div>\r\n<div>GSM :165</div>\r\n<div>Type : Round Neck</div>\r\n<div>Stylish and Fashionable</div>\r\n<div>Size :M.L.XL</div>\r\n<div>M :Length 27\" chest 36\"</div>\r\n<div>L - Length 28\" chest: 38\"</div>\r\n<div>XL - Length 29\" chest 40\"</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 180, 'uploads/34d6368b09.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(104, 'Cotton Short Sleeve T-Shirt for Men TM05- UPF', 8, 53, '<div>Cotton Short Sleeve T-Shirt for Men TM05 - UPF</div>\r\n<div>à¦«à§à¦°à§€ à¦¹à§‹à¦® à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</div>\r\n<div>Product Type: T-Shirt</div>\r\n<div>Main Material: 100% Cotton</div>\r\n<div>GSM :165</div>\r\n<div>Type : Round Neck</div>\r\n<div>Stylish and Fashionable</div>\r\n<div>Size :M.L.XL</div>\r\n<div>M :Length 27\" chest 36\"</div>\r\n<div>L - Length 28\" chest: 38\"</div>\r\n<div>XL - Length 29\" chest 40\"</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 180, 'uploads/5aef24d88f.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, '180/-', NULL),
(105, 'Short Sleeve T-Shirt for Men TM04 UPF', 8, 53, '<div>Short Sleeve T-Shirt for Men TM04 - UPF</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à¦¿</span><span style=\"color: #ff0000;\">&nbsp;</span><span style=\"color: #ff0000;\">à¦¹à§‹à¦®</span>&nbsp;<span style=\"color: #ff0000;\">&nbsp;à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</span></div>\r\n<div>Product Type: T-Shirt</div>\r\n<div>Main Material: 100% Cotton</div>\r\n<div>GSM :165</div>\r\n<div>Type : Round Neck</div>\r\n<div>Stylish and Fashionable</div>\r\n<div>Size :M.L.XL</div>\r\n<div>M :Length 27\" chest 36\"</div>\r\n<div>L - Length 28\" chest: 38\"</div>\r\n<div>XL - Length 29\" chest 40\"</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 180, 'uploads/eb7dae8461.png', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, '180/-', NULL),
(106, 'Men\'s Polo T- Shirt- SK50-4SMFN', 8, 53, '<div>Men\'s Polo T-Shirt- SK50 - 4SMFN</div>\r\n<div><em><span style=\"text-decoration: underline;\"><span style=\"color: #888888;\"><strong>FREE</strong></span> <strong>DELIVERY</strong></span></em></div>\r\n<div>Slim fit cotton shirt&nbsp;</div>\r\n<div>Size Measurement :&nbsp;</div>\r\n<div>M: Length: 27&rdquo;&nbsp; &nbsp; Chest: 38&rdquo;.</div>\r\n<div>L: Length: 28&rdquo;&nbsp; &nbsp; Chest: 40&rdquo;.</div>\r\n<div>XL: Length: 29&rdquo;&nbsp; &nbsp; Chest: 42&rdquo;.</div>\r\n<div>&nbsp;</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 250, 'uploads/010fa591dd.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(107, 'Men\'s Polo T- Shirt- SK49-4SMFN', 8, 53, '<div>Men\'s Polo T-Shirt- SK49 - 4SMFN à¦«à§à¦°à§€ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</div>\r\n<div>Slim fit cotton shirt&nbsp;</div>\r\n<div>Size Measurement :&nbsp;</div>\r\n<div>M: Length: 27&rdquo;&nbsp; &nbsp; Chest: 38&rdquo;.</div>\r\n<div>L: Length: 28&rdquo;&nbsp; &nbsp; Chest: 40&rdquo;.</div>\r\n<div>XL: Length: 29&rdquo;&nbsp; &nbsp; Chest: 42&rdquo;.</div>\r\n<div>&nbsp;</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 250, 'uploads/49e2231d35.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(108, 'Men\'s Polo T- Shirt- SK52-4SMFN', 8, 53, '<div>Men\'s Polo T-Shirt- SK52 - 4SMFN</div>\r\n<div><strong>à¦«à§à¦°à§€</strong> <span style=\"color: #888888; background-color: #888888;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Slim fit cotton shirt&nbsp;</div>\r\n<div>Size Measurement :&nbsp;</div>\r\n<div>M: Length: 27&rdquo;&nbsp; &nbsp; Chest: 38&rdquo;.</div>\r\n<div>L: Length: 28&rdquo;&nbsp; &nbsp; Chest: 40&rdquo;.</div>\r\n<div>XL: Length: 29&rdquo;&nbsp; &nbsp; Chest: 42&rdquo;.</div>\r\n<div>&nbsp;</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 250, 'uploads/b34cae75f5.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(109, 'Men\'s Polo T- Shirt- SK53-4SMFN', 8, 53, '<div>Men\'s Polo T-Shirt- SK53 - 4SMFN</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff0000;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Slim fit cotton shirt&nbsp;</div>\r\n<div>Size Measurement :&nbsp;</div>\r\n<div>M: Length: 27&rdquo;&nbsp; &nbsp; Chest: 38&rdquo;.</div>\r\n<div>L: Length: 28&rdquo;&nbsp; &nbsp; Chest: 40&rdquo;.</div>\r\n<div>XL: Length: 29&rdquo;&nbsp; &nbsp; Chest: 42&rdquo;.</div>\r\n<div>&nbsp;</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 250, 'uploads/183b56a778.jpeg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(110, 'Cotton Polo T-Shirt-004-LMB', 8, 53, '<div>Cotton Polo t-shirt - 004 - LMB</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à¦¿</span> <span style=\"color: #ff0000;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 325, 'uploads/49ca0e6ad2.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(111, 'Cotton Polo T-Shirt-001-LMB', 8, 53, '<div>Cotton Polo t-shirt - 001 - LMB</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff0000;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 325, 'uploads/22f9187993.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(112, 'Cotton Polo T-Shirt-002-LMB', 8, 53, '<div>Cotton Polo t-shirt - 002 - LMB</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff0000;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€&nbsp;</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 325, 'uploads/1fc7d66244.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(113, 'Casual Polo T Shirt For Man -MN -201-7ARNF', 8, 53, '<div>Casual Polo T Shirt For Man - MN - 021 - 7ARNF</div>\r\n<div><span style=\"color: #ff00ff;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff00ff;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 650, 'uploads/d704bb8249.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(114, 'Casual Polo T Shirt For Man -MN -019-7ARNF', 8, 53, '<div>Casual Polo T Shirt For Man - MN - 019 - 7ARNF</div>\r\n<div><span style=\"color: #ff6600;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff6600; background-color: #ffcc00;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 650, 'uploads/89e2e36dc0.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(115, 'Casual Polo T Shirt For Man -MN -018-7ARNF', 8, 53, '<div>Casual Polo T Shirt For Man - MN - 018 - 7ARNF</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à§€</span> <span style=\"color: #ff0000;\">à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à§€</span></div>\r\n<div>Casual Polo T Shirt For Man</div>\r\n<div>Fabric: Cotton</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>---</div>\r\n<div>Disclaimer</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 650, 'uploads/27c7b7bccc.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'T-Shirt', '', NULL, NULL, NULL, NULL, NULL, NULL),
(116, 'Fashionable Semi Long Panjabi For Men PN 006-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PN 006 - 1SMACK</div>\r\n<div><span style=\"color: #ff0000;\">à¦«à§à¦°à¦¿</span> <span style=\"color: #ff0000;\">à¦­à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿</span></div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/92e3c979a2.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(117, 'Fashionable Semi Long Panjabi For Men PN 003-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PN 003 - 1SMACK</div>\r\n<div>&nbsp;</div>\r\n<div>FREE DELIVERY</div>\r\n<div>&nbsp;</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/bf8f962ef8.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(118, 'Fashionable Semi Long Panjabi For Men PN 009-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PJ 009 - 1SMACK</div>\r\n<div>FREE SHIPPING</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/cb0ad2e5c6.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(119, 'Fashionable Semi Long Panjabi For Men PJ007-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PJ 007 - 1SMACK</div>\r\n<div>FREE DELIVERY</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/da286ecac9.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(120, 'Fashionable Semi Long Panjabi For Men PJ006-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PJ 006 - 1SMACK</div>\r\n<div>FREE DELIVERY</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/e2cfae4ec2.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(121, 'Fashionable Semi Long Panjabi For Men PN010-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PN 010 - 1SMACK</div>\r\n<div>FREE SHIPPING/DELIVERY</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/bee2333156.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(122, 'Fashionable Semi Long Panjabi For Men PN004-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PN 004 - 1SMACK</div>\r\n<div>FREE SHIPPING</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/3b6bbd6996.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(123, 'Fashionable Semi Long Panjabi For Men PN007-1SMACK', 8, 53, '<div>Fashionable Semi Long Panjabi For Men&nbsp; PN 007 - 1SMACK</div>\r\n<div>FREE SHIPPING</div>\r\n<div>Fabrics: Indian Cotton</div>\r\n<div>Comfortable &amp; Stylish</div>\r\n<div>Category: Semi Long Panjabi</div>\r\n<div>Size: 40, 42, 44</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>&nbsp;</div>\r\n<div>Exchange Policy:</div>\r\n<div>à¦†à¦®à¦¾à¦¦à§‡à¦° à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œ à¦¸à§à¦¬à¦¿à¦§à¦¾à¦“ à¦†à¦›à§‡ à¦¤à¦¬à§‡ à¦¤à¦¾ à§¨à§ª à¦˜à¦¨à§à¦Ÿà¦¾à¦° à¦®à¦§à§à¦¯à§‡ à¦•à§à¦²à§‡à¦‡à¦® à¦•à¦°à¦¤à§‡ à¦¹à¦¬à§‡à¥¤ à¦à¦•à§à¦¸à¦šà§‡à¦žà§à¦œà§‡à¦° à¦¸à¦®à¦¯à¦¼ à¦¡à§‡à¦²à¦¿à¦­à¦¾à¦°à¦¿ à¦®à§à¦¯à¦¾à¦¨à§‡à¦° à¦•à¦¾à¦›à§‡ à¦¨à¦¿à¦šà§‡à¦° à¦œà¦¿à¦¨à¦¿à¦¸ à¦—à§à¦²à§‹ à¦…à¦¬à¦¶à§à¦¯à¦‡ à¦¸à¦ à¦¿à¦• à¦­à¦¾à¦¬à§‡ à¦¬à§à¦à¦¿à¦¯à¦¼à§‡ à¦¦à¦¿à¦¤à§‡ à¦¹à¦¬à§‡-</div>\r\n<div>à§§à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿ</div>\r\n<div>à§¨à¥¤ à¦ªà§à¦°à§‹à¦¡à¦¾à¦•à§à¦Ÿà§‡à¦° à¦¸à¦¾à¦¥à§‡ à¦ªà§à¦°à¦¦à¦¾à¦¨à¦•à§ƒà¦¤ à¦¬à¦•à§à¦¸/à¦ªà§à¦¯à¦¾à¦•à§‡à¦œà¦¿à¦‚ à¦¸à¦¾à¦®à¦—à§à¦°à§€</div>\r\n<div>à§©à¥¤ à¦¬à¦¿à¦²/à¦‡à¦¨à¦­à¦¯à¦¼à§‡à¦¸</div>\r\n<div>Disclaimer:</div>\r\n<div>Product color may slightly vary due to photographic lighting sources or your monitor settings.</div>', 350, 'uploads/c57380bbca.jpg', 1, NULL, NULL, NULL, NULL, NULL, 'Panjabi & Fatua', '', NULL, NULL, NULL, NULL, NULL, NULL),
(124, 'Beef : Strip-loin ', 38, 54, '<p>Bismillahir rahmanir rahim.</p>\r\n<p>Beef Strip Loin is exclusively collected from home cows from our very exclusive farm.</p>', 560, 'uploads/a31f57ab33.png', 2, 'uploads/080420201586361561.png', 'uploads/080420201586361573.png', NULL, NULL, NULL, 'Meat', '', NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_sales`
--

CREATE TABLE `tbl_sales` (
  `id` int(11) NOT NULL,
  `cmrId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` float NOT NULL,
  `image` varchar(255) NOT NULL,
  `dt` datetime NOT NULL DEFAULT current_timestamp(),
  `status` int(11) NOT NULL DEFAULT 0,
  `udate` date DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_sales`
--

INSERT INTO `tbl_sales` (`id`, `cmrId`, `productId`, `productName`, `quantity`, `price`, `image`, `dt`, `status`, `udate`) VALUES
(1, 12, 2, 'Human Anatomy for BSc Nursing Students', 2, 310, 'uploads/011120191572586780.jpg', '2019-11-30 11:05:57', 0, '2019-11-30'),
(2, 7, 38, 'Bermis Unstitched High Quality Cotton Fabric', 1, 770, 'uploads/barmis-2.jpg', '2019-12-21 21:07:02', 0, '2019-12-21'),
(3, 16, 25, 'Unstitched Salwar Kameez For Women', 1, 940, 'uploads/B-204-650-940.jpg', '2019-12-21 21:30:45', 0, '2019-12-21'),
(4, 5, 24, 'Unstitched Dark Green Georgette Embroidery Work Salwar kameez ', 1, 2200, 'uploads/3e8f9a521a.jpg', '2019-12-23 00:26:30', 0, '2019-12-23'),
(5, 34, 124, 'Beef : Strip-loin ', 1, 560, 'uploads/a31f57ab33.png', '2020-04-13 08:24:04', 0, '2020-04-13');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_subcategory`
--

CREATE TABLE `tbl_subcategory` (
  `subcatId` int(11) NOT NULL,
  `catName` varchar(255) NOT NULL,
  `subcatName` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_subcategory`
--

INSERT INTO `tbl_subcategory` (`subcatId`, `catName`, `subcatName`) VALUES
(11, 'Guitar', 'Acoustic Guitar'),
(10, '', 'Acoustic Guitar'),
(9, 'Watch', 'Women Watch'),
(8, 'Watch', 'Men Watch'),
(12, 'Guitar', 'Acoustic Guitar'),
(13, 'Electronics', 'Mobiles'),
(14, 'Medicine and Health Care', 'Diabetic Monitoring Machine'),
(15, 'Medicine and Health Care', 'Blood Pressure Monitor'),
(16, 'Medicine and Health Care', 'Pain Reliever'),
(17, 'Food', 'Breakfast'),
(18, 'Womens Fashion', 'Traditional Clothing'),
(19, 'Womens Fashion', 'Sharee'),
(20, 'Womens Fashion', 'Shoes'),
(21, 'Womens Fashion', 'Womens Bag'),
(22, 'Womens Fashion', 'Weadding Wear'),
(23, 'Womens Fashion', 'Unstitched Fabric'),
(24, 'Womens Fashion', 'Shalwar Kameez'),
(25, 'Books', 'Medical '),
(26, 'Amazon', 'Tablet'),
(27, 'Amazon', 'Electronic Components & Home Appliances'),
(28, 'Mens Fashion', 'Full Sleevs'),
(29, 'Mens Fashion', 'T-Shirt'),
(30, 'Mens Fashion', 'Polo'),
(31, 'Mens Fashion', 'Jeans'),
(32, 'Mens Fashion', 'Panjabi &amp; Fatua'),
(33, 'Health and Beauty', 'Hair Care'),
(34, 'Electronics', 'Pen Drive'),
(35, 'Electronics', 'Tablet PC'),
(36, 'Health and Beauty', 'Cream'),
(37, 'Mens Fashion', 'Maplar'),
(38, 'Medical Accessories', 'Apron'),
(39, 'Health and Beauty', 'Toothbrush'),
(40, 'Health and Beauty', 'Hi Speedy'),
(41, 'Leather Products', 'Wallet'),
(42, 'Leather Products', 'Belt'),
(43, 'Womens Fashion', 'Semi-Stitched'),
(44, 'Medical Accessories', 'Medical Alcohol Prep Pad '),
(45, 'Medical Accessories', 'Measuring Blood Glucose '),
(46, 'Medical Accessories', 'Ankle Leg'),
(47, 'Medical Accessories', 'Hot Water Bag'),
(48, 'Anti-Theft Bags', 'Stitched'),
(49, 'Anti-Theft Bags', 'Nursing Education'),
(50, 'Food', 'Meat');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_symptom`
--

CREATE TABLE `tbl_symptom` (
  `id` int(11) NOT NULL,
  `symptom` varchar(120) NOT NULL,
  `ip` varchar(100) NOT NULL,
  `flag` varchar(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_symptom`
--

INSERT INTO `tbl_symptom` (`id`, `symptom`, `ip`, `flag`) VALUES
(1, 'Allergy: No Known Allergy/ Penicillin ', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_wlist`
--

CREATE TABLE `tbl_wlist` (
  `id` int(11) NOT NULL,
  `cmrId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `productName` varchar(255) NOT NULL,
  `price` float(10,2) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `tbl_wlist`
--

INSERT INTO `tbl_wlist` (`id`, `cmrId`, `productId`, `productName`, `price`, `image`) VALUES
(8, 7, 15, 'Stylish semi long Panjabi', 1250.00, 'uploads/011120191572586521.jpg'),
(7, 7, 23, 'Lawn from Pakistan', 2100.00, 'uploads/9c0dfabd19.jpg'),
(6, 3, 1, 'Human Anatomy for BSc Nursing Students', 155.00, 'uploads/011120191572586780.jpg'),
(9, 5, 1, 'Human Anatomy for BSc Nursing Students', 155.00, 'uploads/011120191572586780.jpg');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `copyright`
--
ALTER TABLE `copyright`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter`
--
ALTER TABLE `newsletter`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  ADD PRIMARY KEY (`adminId`);

--
-- Indexes for table `tbl_advice`
--
ALTER TABLE `tbl_advice`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  ADD PRIMARY KEY (`brandId`);

--
-- Indexes for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  ADD PRIMARY KEY (`cartId`);

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`catId`);

--
-- Indexes for table `tbl_compare`
--
ALTER TABLE `tbl_compare`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_customer`
--
ALTER TABLE `tbl_customer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_diag`
--
ALTER TABLE `tbl_diag`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_dose`
--
ALTER TABLE `tbl_dose`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_drug`
--
ALTER TABLE `tbl_drug`
  ADD PRIMARY KEY (`d_id`);

--
-- Indexes for table `tbl_dr_profile`
--
ALTER TABLE `tbl_dr_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_order`
--
ALTER TABLE `tbl_order`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_patient`
--
ALTER TABLE `tbl_patient`
  ADD PRIMARY KEY (`p_id`);

--
-- Indexes for table `tbl_presc`
--
ALTER TABLE `tbl_presc`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_product`
--
ALTER TABLE `tbl_product`
  ADD PRIMARY KEY (`productId`);

--
-- Indexes for table `tbl_sales`
--
ALTER TABLE `tbl_sales`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_subcategory`
--
ALTER TABLE `tbl_subcategory`
  ADD PRIMARY KEY (`subcatId`);

--
-- Indexes for table `tbl_symptom`
--
ALTER TABLE `tbl_symptom`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_wlist`
--
ALTER TABLE `tbl_wlist`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `copyright`
--
ALTER TABLE `copyright`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `newsletter`
--
ALTER TABLE `newsletter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_admin`
--
ALTER TABLE `tbl_admin`
  MODIFY `adminId` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_advice`
--
ALTER TABLE `tbl_advice`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_brand`
--
ALTER TABLE `tbl_brand`
  MODIFY `brandId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  MODIFY `cartId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=143;

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `catId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `tbl_compare`
--
ALTER TABLE `tbl_compare`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_customer`
--
ALTER TABLE `tbl_customer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT for table `tbl_diag`
--
ALTER TABLE `tbl_diag`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_dose`
--
ALTER TABLE `tbl_dose`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_drug`
--
ALTER TABLE `tbl_drug`
  MODIFY `d_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT for table `tbl_dr_profile`
--
ALTER TABLE `tbl_dr_profile`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_order`
--
ALTER TABLE `tbl_order`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `tbl_patient`
--
ALTER TABLE `tbl_patient`
  MODIFY `p_id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `tbl_presc`
--
ALTER TABLE `tbl_presc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tbl_product`
--
ALTER TABLE `tbl_product`
  MODIFY `productId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=125;

--
-- AUTO_INCREMENT for table `tbl_sales`
--
ALTER TABLE `tbl_sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_subcategory`
--
ALTER TABLE `tbl_subcategory`
  MODIFY `subcatId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `tbl_symptom`
--
ALTER TABLE `tbl_symptom`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_wlist`
--
ALTER TABLE `tbl_wlist`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
