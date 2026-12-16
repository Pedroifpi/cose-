-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema teste
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema teste
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `teste` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `teste` ;

-- -----------------------------------------------------
-- Table `teste`.`Pais`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Pais` (
  `Nome` VARCHAR(20) NULL DEFAULT NULL,
  `Cod_Pais` INT NOT NULL,
  `Populacao` INT NULL DEFAULT NULL,
  PRIMARY KEY (`Cod_Pais`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `teste`.`Circuito`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Circuito` (
  `Nome` VARCHAR(20) NULL DEFAULT NULL,
  `Cod_Circuito` INT NOT NULL,
  `Extensao` INT NULL DEFAULT NULL,
  `Cod_Pais` INT NULL DEFAULT NULL,
  PRIMARY KEY (`Cod_Circuito`),
  INDEX `Cod_Pais` (`Cod_Pais` ASC) VISIBLE,
  CONSTRAINT `Circuito_ibfk_1`
    FOREIGN KEY (`Cod_Pais`)
    REFERENCES `teste`.`Pais` (`Cod_Pais`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `teste`.`Equipe`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Equipe` (
  `Cod_Equipe` INT NOT NULL,
  `Nome` VARCHAR(20) NULL DEFAULT NULL,
  `Cod_Pais` INT NULL DEFAULT NULL,
  PRIMARY KEY (`Cod_Equipe`),
  INDEX `Cod_Pais` (`Cod_Pais` ASC) VISIBLE,
  CONSTRAINT `Equipe_ibfk_1`
    FOREIGN KEY (`Cod_Pais`)
    REFERENCES `teste`.`Pais` (`Cod_Pais`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `teste`.`Piloto`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Piloto` (
  `Nome` VARCHAR(20) NOT NULL,
  `Cod_Piloto` INT NOT NULL,
  `Data_Nasc` DATETIME NULL DEFAULT NULL,
  `Cod_Equipe` INT NULL DEFAULT NULL,
  `Cod_Pais` INT NULL DEFAULT NULL,
  PRIMARY KEY (`Cod_Piloto`),
  INDEX `Cod_Pais` (`Cod_Pais` ASC) VISIBLE,
  INDEX `Cod_Equipe` (`Cod_Equipe` ASC) VISIBLE,
  CONSTRAINT `Piloto_ibfk_1`
    FOREIGN KEY (`Cod_Pais`)
    REFERENCES `teste`.`Pais` (`Cod_Pais`),
  CONSTRAINT `Piloto_ibfk_2`
    FOREIGN KEY (`Cod_Equipe`)
    REFERENCES `teste`.`Equipe` (`Cod_Equipe`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `teste`.`Prova`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Prova` (
  `Data` DATETIME NULL DEFAULT NULL,
  `Cod_Prova` INT NOT NULL,
  `Situacao` VARCHAR(20) NULL DEFAULT NULL,
  `Cod_Circuito` INT NOT NULL,
  PRIMARY KEY (`Cod_Prova`),
  INDEX `Cod_Circuito` (`Cod_Circuito` ASC) VISIBLE,
  CONSTRAINT `Prova_ibfk_1`
    FOREIGN KEY (`Cod_Circuito`)
    REFERENCES `teste`.`Circuito` (`Cod_Circuito`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `teste`.`Resultado`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `teste`.`Resultado` (
  `Cod_Prova` INT NOT NULL,
  `Cod_Piloto` INT NOT NULL,
  `Tempo_Prova` INT NULL DEFAULT NULL,
  `Colocacao_Final` INT NULL DEFAULT NULL,
  `Posicao_Grid` INT NULL DEFAULT NULL,
  `Melhor_Volta` INT NULL DEFAULT NULL,
  PRIMARY KEY (`Cod_Prova`, `Cod_Piloto`),
  INDEX `Cod_Piloto` (`Cod_Piloto` ASC) VISIBLE,
  CONSTRAINT `Resultado_ibfk_1`
    FOREIGN KEY (`Cod_Piloto`)
    REFERENCES `teste`.`Piloto` (`Cod_Piloto`),
  CONSTRAINT `Resultado_ibfk_2`
    FOREIGN KEY (`Cod_Prova`)
    REFERENCES `teste`.`Prova` (`Cod_Prova`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
