CREATE DATABASE `BTTH2`;

USE `BTTH2`;

CREATE TABLE `Person`(
	`Person_Id` INT PRIMARY KEY,
    `Full_Name` VARCHAR(80) NOT NULL,
    `Address` VARCHAR(50) NOT NULL,
    `Email` VARCHAR(15) NOT NULL,
    `City` VARCHAR(10) NOT NULL
);

CREATE TABLE `Hobby`(
	`Hobby_Id` INT PRIMARY KEY,
    `Person_Id` INT,
    `Hobby_Name` VARCHAR(20) NOT NULL,
    CONSTRAINT `fk_Hobby_Person`
    FOREIGN KEY (`Person_Id`)  REFERENCES `Person`(`Person_Id`)
);
ALTER TABLE `Person`
	ADD COLUMN `Phone` VARCHAR(15) NOT NULL,
    DROP COLUMN `city`;