-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;

-- -----------------------------------------------------
-- Table `mydb`.`cliente`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`cliente` ;

CREATE TABLE IF NOT EXISTS `mydb`.`cliente` (
  `id_cliente` INT NOT NULL,
  `nombre` VARCHAR(100) NOT NULL,
  `correo` VARCHAR(100) NOT NULL,
  `telefono` VARCHAR(15) NULL,
  `direccion` VARCHAR(100) NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE INDEX `correo_UNIQUE` (`correo` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`pedido`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`pedido` ;

CREATE TABLE IF NOT EXISTS `mydb`.`pedido` (
  `id_pedido` INT NOT NULL,
  `fecha_pedido` DATETIME NOT NULL,
  `estado` VARCHAR(45) NULL,
  `cliente_id_cliente` INT NOT NULL,
  PRIMARY KEY (`id_pedido`, `cliente_id_cliente`),
  INDEX `fk_pedidos_cliente1_idx` (`cliente_id_cliente` ASC) VISIBLE,
  CONSTRAINT `fk_pedidos_cliente1`
    FOREIGN KEY (`cliente_id_cliente`)
    REFERENCES `mydb`.`cliente` (`id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`producto`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`producto` ;

CREATE TABLE IF NOT EXISTS `mydb`.`producto` (
  `id_producto` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` VARCHAR(100) NULL,
  `precio` DECIMAL(10,2) NOT NULL,
  `stock` INT NOT NULL AUTO_INCREMENT,
  `pedido_id_pedido` INT NOT NULL,
  `pedido_cliente_id_cliente` INT NOT NULL,
  PRIMARY KEY (`id_producto`, `pedido_id_pedido`, `pedido_cliente_id_cliente`),
  INDEX `fk_producto_pedido1_idx` (`pedido_id_pedido` ASC, `pedido_cliente_id_cliente` ASC) VISIBLE,
  CONSTRAINT `fk_producto_pedido1`
    FOREIGN KEY (`pedido_id_pedido` , `pedido_cliente_id_cliente`)
    REFERENCES `mydb`.`pedido` (`id_pedido` , `cliente_id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`categoria`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`categoria` ;

CREATE TABLE IF NOT EXISTS `mydb`.`categoria` (
  `id_categoria` INT NOT NULL,
  `nombre` VARCHAR(45) NOT NULL,
  `descripcion` VARCHAR(100) NULL,
  `producto_id_producto` INT NOT NULL,
  PRIMARY KEY (`id_categoria`, `producto_id_producto`),
  INDEX `fk_categoria_producto1_idx` (`producto_id_producto` ASC) VISIBLE,
  CONSTRAINT `fk_categoria_producto1`
    FOREIGN KEY (`producto_id_producto`)
    REFERENCES `mydb`.`producto` (`id_producto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`detalles_pedido`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`detalles_pedido` ;

CREATE TABLE IF NOT EXISTS `mydb`.`detalles_pedido` (
  `id_detalle` INT NOT NULL,
  `cantidad` INT NOT NULL,
  `precio_unitario` DECIMAL(10,2) NOT NULL,
  `pedido_id_pedido` INT NOT NULL,
  `producto_id_producto` INT NOT NULL,
  PRIMARY KEY (`id_detalle`, `pedido_id_pedido`, `producto_id_producto`),
  INDEX `fk_detalles_pedido_producto_idx` (`producto_id_producto` ASC) VISIBLE,
  INDEX `fk_detalles_pedido_pedidos1_idx` (`pedido_id_pedido` ASC) VISIBLE,
  CONSTRAINT `fk_detalles_pedido_producto`
    FOREIGN KEY (`producto_id_producto`)
    REFERENCES `mydb`.`producto` (`id_producto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_detalles_pedido_pedidos1`
    FOREIGN KEY (`pedido_id_pedido`)
    REFERENCES `mydb`.`pedido` (`id_pedido`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `mydb`.`reseña`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mydb`.`reseña` ;

CREATE TABLE IF NOT EXISTS `mydb`.`reseña` (
  `id_reseña` INT NOT NULL AUTO_INCREMENT,
  `id_producto` INT NOT NULL,
  `calificación` INT NOT NULL CHECK (`calificación` BETWEEN 1 AND 5),
  `comentario` VARCHAR(100) NOT NULL,
  `fecha` DATETIME NOT NULL,
  `cliente_id_cliente` INT NOT NULL,
  PRIMARY KEY (`id_reseña`, `cliente_id_cliente`),
  INDEX `fk_reseñas_cliente1_idx` (`cliente_id_cliente` ASC) VISIBLE,
  CONSTRAINT `fk_reseñas_cliente1`
    FOREIGN KEY (`cliente_id_cliente`)
    REFERENCES `mydb`.`cliente` (`id_cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
