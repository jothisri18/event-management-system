SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `eras_db`;
USE `eras_db`;

-- -----------------------------
-- Table: assigned_registrar
-- -----------------------------
CREATE TABLE `assigned_registrar` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `event_id` INT(30) NOT NULL,
  `user_id` INT(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `assigned_registrar` VALUES
(6,1,2),
(7,1,3);

-- -----------------------------
-- Table: attendees
-- -----------------------------
CREATE TABLE `attendees` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `event_id` INT(30) NOT NULL,
  `firstname` VARCHAR(200) NOT NULL,
  `lastname` VARCHAR(200) NOT NULL,
  `middlename` VARCHAR(200) NOT NULL,
  `contact` VARCHAR(200) NOT NULL,
  `gender` VARCHAR(100) NOT NULL,
  `email` VARCHAR(200) NOT NULL,
  `address` TEXT NOT NULL,
  `status` TINYINT(1) NOT NULL COMMENT '0=Awaiting/Absent,1=Present',
  `date_created` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `attendees` VALUES
(2,1,'Mike','Williams','G','+18456-5455-55','Male','mwilliams@sample.com','Sample Address',1,'2020-11-13 10:00:00'),
(3,1,'adsasd','asda','asda','+14526-5455-44','Male','cblake@sample.com','asdasdasdasd',1,'2020-11-13 10:05:00');

-- -----------------------------
-- Table: events
-- -----------------------------
CREATE TABLE `events` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `event_datetime` DATETIME NOT NULL,
  `event` VARCHAR(200) NOT NULL,
  `description` TEXT NOT NULL,
  `venue` TEXT NOT NULL,
  `status` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '0=Pending,1=Open,2=Done',
  `date_created` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `events` VALUES
(1,'2020-11-13 08:00:00','Sample Only','Sample Event Description','Sample Venue',2,'2020-11-13 10:04:10'),
(2,'2020-11-14 12:00:00','Event 2','Sample Event Description','Venue 2',0,'2020-11-13 13:02:03');

-- -----------------------------
-- Table: users
-- -----------------------------
CREATE TABLE `users` (
  `id` INT(30) NOT NULL AUTO_INCREMENT,
  `firstname` VARCHAR(200) NOT NULL,
  `lastname` VARCHAR(200) NOT NULL,
  `middlename` VARCHAR(200) NOT NULL,
  `contact` VARCHAR(100) NOT NULL,
  `address` TEXT NOT NULL,
  `email` VARCHAR(200) NOT NULL,
  `password` TEXT NOT NULL,
  `type` TINYINT(1) NOT NULL DEFAULT 2 COMMENT '1=Admin,2=Users',
  `avatar` TEXT NOT NULL,
  `date_created` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `users` VALUES
(1,'Admin','Admin','', '+12354654787','Sample','admin@admin.com','0192023a7bbd73250516f069df18b500',1,'','2020-11-11 15:35:19'),
(2,'John','Smith','C','+18456-5455-55','Sample Address','jsmith@sample.com','1254737c076cf867dc53d60a0364f38e',2,'1605246720_avatar.jpg','2020-11-13 13:40:15'),
(3,'George','Wilson','D','+6948 8542 623','Sample','gwilson@sample.com','d40242fb23c45206fadee4e2418f274f',2,'1605249300_no-image-available.png','2020-11-13 14:35:06');

COMMIT;
