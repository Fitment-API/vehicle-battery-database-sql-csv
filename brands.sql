-- Table: brands
-- Rows exported: 23

DROP TABLE IF EXISTS `brands`;
CREATE TABLE `brands` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `vehicle_type` enum('car','moto','truck','boat','caravan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'car',
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `year_from` smallint unsigned DEFAULT NULL,
  `year_to` smallint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_brands_type_name` (`vehicle_type`,`name`)
) ENGINE=InnoDB AUTO_INCREMENT=399 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `brands` (`id`,`vehicle_type`,`name`,`year_from`,`year_to`) VALUES
(23,'car','Alfa Romeo',1990,2026),
(40,'car','Aixam',1990,2026),
(46,'car','Abarth',2007,2026),
(66,'car','Aiways',2019,2026),
(70,'car','Acura',1990,2026),
(106,'car','Alpina',1990,2026),
(217,'moto','Aprilia Motorcycles',1990,2026),
(249,'moto','Aeon',1990,2026),
(259,'moto','Adiva',1990,2026),
(260,'moto','Adly',1990,2026),
(261,'moto','Atala',1990,2026),
(305,'truck','Astra',1996,2026),
(321,'truck','AEC',1990,2026),
(322,'truck','Ashok Leyland',2003,2026),
(323,'truck','Atkinson',1990,2026),
(324,'truck','Avia',1990,2026),
(325,'truck','AWD',1990,2026),
(364,'boat','Bavaria Yachtbau GmbH',1990,2026),
(368,'boat','Allegro Yachts Ltd',1990,2026),
(371,'boat','Amel',1990,2026),
(384,'boat','Alubat',1990,2026),
(385,'boat','Comfortbätar,Schwed',1990,2026),
(386,'boat','Conyplex BV',1990,2026);
