-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: ecostyle_db
-- ------------------------------------------------------
-- Server version	8.0.37

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `boleta`
--

DROP TABLE IF EXISTS `boleta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `boleta` (
  `id_boleta` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_carrito` int DEFAULT NULL,
  `fecha_emision` datetime DEFAULT CURRENT_TIMESTAMP,
  `metodo_pago` varchar(50) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_boleta`),
  UNIQUE KEY `id_carrito` (`id_carrito`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `boleta_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `boleta_ibfk_2` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id_carrito`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `boleta`
--

LOCK TABLES `boleta` WRITE;
/*!40000 ALTER TABLE `boleta` DISABLE KEYS */;
/*!40000 ALTER TABLE `boleta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrito`
--

DROP TABLE IF EXISTS `carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito` (
  `id_carrito` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `fecha_creacion` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_carrito`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `carrito_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito`
--

LOCK TABLES `carrito` WRITE;
/*!40000 ALTER TABLE `carrito` DISABLE KEYS */;
/*!40000 ALTER TABLE `carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Ropa'),(2,'Accesorios'),(3,'Hogar'),(4,'Cosméticos');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comentarios`
--

DROP TABLE IF EXISTS `comentarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comentarios` (
  `id_comentario` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `id_producto` int NOT NULL,
  `comentario` text,
  `fecha` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_comentario`),
  KEY `id_usuario` (`id_usuario`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `comentarios_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`),
  CONSTRAINT `comentarios_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comentarios`
--

LOCK TABLES `comentarios` WRITE;
/*!40000 ALTER TABLE `comentarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `comentarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_boleta`
--

DROP TABLE IF EXISTS `detalle_boleta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_boleta` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `id_boleta` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_boleta` (`id_boleta`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_boleta_ibfk_1` FOREIGN KEY (`id_boleta`) REFERENCES `boleta` (`id_boleta`),
  CONSTRAINT `detalle_boleta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_boleta`
--

LOCK TABLES `detalle_boleta` WRITE;
/*!40000 ALTER TABLE `detalle_boleta` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_boleta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `precio` decimal(10,2) NOT NULL,
  `id_categoria` int DEFAULT NULL,
  `id_subcategoria` int DEFAULT NULL,
  `stock` int DEFAULT '0',
  `imagen_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_subcategoria` (`id_subcategoria`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`id_subcategoria`) REFERENCES `subcategorias` (`id_subcategoria`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Camiseta Organica Blanca','Camiseta 100% algodon organico certificado',45.90,1,1,25,'https://sc04.alicdn.com/kf/H782f649ad8234e409c8a883391cc396ai.jpg'),(2,'Pantalon Lino Natural','Pantalon fresco de lino sostenible',89.90,1,2,15,'https://d22fxaf9t8d39k.cloudfront.net/d640bc3eaf5192767322340358c3d1590b9fb62eaf24219ff8a1514058ebfeab35670.jpeg'),(3,'Vestido Algodon Verano','Vestido ligero de algodon organico',120.50,1,3,12,'https://m.media-amazon.com/images/I/71RN1-jP4cL._AC_UY1000_.jpg'),(4,'Bolso Reciclado Grande','Bolso hecho con botellas PET recicladas',89.90,2,4,20,'https://i.pinimg.com/736x/e5/c0/6b/e5c06bc7eafaac98056a66ce1f8e28e4.jpg'),(5,'Cartera Cork Natural','Cartera de corcho natural impermeable',45.00,2,5,30,'https://i.etsystatic.com/11076298/r/il/bc96ea/4691655656/il_fullxfull.4691655656_25z6.jpg'),(6,'Collar Semillas Naturales','JoyerÃ­a artesanal con semillas',35.50,2,6,40,'https://m.media-amazon.com/images/I/61PiBxM3l+L._UF894,1000_QL80_.jpg'),(7,'Set Utensilios Bambu','Set de 4 utensilios de bambu',55.00,3,8,18,'https://m.media-amazon.com/images/I/81udfLeM8gL.jpg'),(8,'Toalla Algodon Organico','Toalla suave 100% algodon organico',65.90,3,7,22,'https://static.zarahome.net/assets/public/9c92/4656/befe4370898c/d0d2b2056f1f/49589013088-a7/49589013088-a7.jpg?ts=1755862462892&f=auto&w=1082'),(9,'Maceta Biodegradable','Maceta decorativa biodegradable',28.50,3,9,35,'https://i.pinimg.com/originals/aa/a9/3a/aaa93ac059213faf8b6726569a87724c.jpg'),(10,'Crema Facial Aloe Vera','Crema hidratante natural con aloe',50.00,4,12,28,'https://armoniabio.com/img/cms/crema-aloe-vera-549x432px-02.jpg'),(11,'Shampoo Solido Coco','Shampoo solido sin sulfatos',42.90,4,10,40,'https://helpcosmetics.es/cdn/shop/products/mejorchampusolido_288x.png?v=1746789937'),(12,'Jabon Artesanal Lavanda','Jabon natural con aceite de lavanda',18.50,4,12,50,'https://mejorconsalud.as.com/wp-content/uploads/2014/01/barra-jabon-lavanda.jpg'),(13,'Bolsa ecolÃ³gica de algodÃ³n natural','Reutilizable, ligera y perfecta para compras diarias.',29.90,2,4,20,'https://http2.mlstatic.com/D_NQ_NP_716496-MCO42787930788_072020-O.webp'),(14,'Bolsa reciclada color arena','Hecha con telas recuperadas, resistente y lavable.',70.00,2,4,20,'https://img.eobuwie.cloud/eob_product_660w_880h(b/4/5/7/b4573500ed5278a461a2b0c2e5d3c09c62b8de28_23_8057769451965_bs.jpg,jpg)/bolso-pinko-beach-shopping-pe-24-pltt-100782-a1x1-sabbia-ecr-7uhq-8057769451965.jpg'),(15,'Bolsa vegana negra clÃ¡sica','Confeccionada con cuero vegetal libre de crueldad animal.',120.00,2,4,20,'https://i.etsystatic.com/7548012/r/il/6fa006/3534812087/il_fullxfull.3534812087_35yp.jpg'),(16,'Cartera vegana color terracota','Hecha con cuero vegetal y cierre metÃ¡lico reciclado.',199.00,2,5,20,'https://luisanabag.com/wp-content/uploads/2024/08/luisana-cartera-venus-terracota.webp'),(17,'Cartera ecolÃ³gica negra clÃ¡sica','DiseÃ±o elegante libre de materiales animales.',199.00,2,5,20,'https://amphora.pe/cdn/shop/files/040363693801-1_05e90f7d-613b-475d-885a-26b8e55720b8.jpg?v=1713388621'),(18,'Cartera orgÃ¡nica verde menta','Hecha con algodÃ³n natural y tintes ecolÃ³gicos.',79.90,2,5,20,'https://oechsle.vteximg.com.br/arquivos/ids/21846893-800-800/imageUrl_1.jpg?v=638906181377670000'),(19,'Collar artesanal de coco natural','Hecho a mano con piezas recicladas de coco.',39.90,2,6,30,'https://image.made-in-china.com/202f0j00uPBCFbgIMjqA/Bohemian-Style-Handmade-Natural-Coconut-Shell-Wooden-Bead-Necklace-for-Jewelry-Accessory.webp'),(20,'Aretes de bambÃº claro','Ligeros, biodegradables y con acabado natural.',25.00,2,6,30,'https://qinchabambu.com/cdn/shop/files/WhatsApp_Image_2025-01-08_at_10.20.53_AM.jpg?v=1736350335&width=3840'),(21,'Collar de vidrio reciclado azul','Hecho con fragmentos de vidrio reutilizado, pulido a mano.',50.00,2,6,30,'https://i.etsystatic.com/21950810/r/il/b0599c/6374140664/il_300x300.6374140664_n44e.jpg'),(22,'Cepillo de bambu natural','Mango biodegradable y cerdas vegetales.',25.00,3,7,25,'https://www.ecolution.pe/cdn/shop/files/CepilloOvalado1_1024x1024@2x.png?v=1682470176'),(23,'Esponja vegetal natural Corporal','Biodegradable y perfecta para una limpieza suave.',15.00,3,7,25,'https://i5.walmartimages.com/asr/ddda9bc0-7ce1-49c9-8649-1e17f3e886aa.e22895712f25e088c2481f0fb32c1826.jpeg?odnHeight=612&odnWidth=612&odnBg=FFFFFF'),(24,'Cepillo Dental de Bambu','Cepillo de dientes de bambu',19.90,3,7,25,'https://image.jimcdn.com/app/cms/image/transf/dimension=1820x1280:format=jpg/path/s87b01a904e649b95/image/i6a26ccf60b4d9277/version/1599516668/image.jpg'),(25,'Plato de Coco ','Platos ecologicos de coco, unicos tanto en color como en forma.',29.90,3,8,25,'https://bamboobalance.pe/wp-content/uploads/2022/04/descubre-mas-mobile-plato-de-coco-1.jpeg'),(26,'Taza organica de cerÃ¡mica artesanal','Hecha a mano con materiales naturales y esmaltes sin plomo.',25.00,3,8,25,'https://thumbs.dreamstime.com/b/mug-de-cer%C3%A1mica-artesanal-este-singular-taz%C3%B3n-con-un-delicado-dise%C3%B1o-hoja-prensada-es-generado-por-ia-sus-tonos-tierra-y-su-389689964.jpg'),(27,'PaÃ±o de cocina de algodÃ³n orgÃ¡nico','Absorbente, duradero y lavable.',19.90,3,8,25,'https://cdn1.eminza.com/uploads/cache/legacy_product_600_standard/uploads/media/66014b5a44759/juego-de-2-toallas-de-manos-lino-lavado-70-cm-louise-beige-1.webp'),(28,'Lampara artesanal de corcho natural','Modelo moderno con materiales renovables.',100.00,3,9,25,'https://corkup.es/wp-content/uploads/2024/05/lampara-de-corcho-colgante-semiesferica.jpg'),(29,'Centro de Mesa Sostenible Color Tierra','Hecho a mano con materiales naturales.',78.00,3,9,25,'https://medias.maisonsdumonde.com/images/ar_1:1,c_pad,f_auto,q_auto,w_425/v1/mkp/M24058568_5/mesa-centro-redonda-madera-marron-oscuro-y-microcemento-verde-oe80x33cm.jpg'),(30,'Tapiz orgÃ¡nico de algodÃ³n reciclado','Textil decorativo hecho con fibras reutilizadas.',50.00,3,9,25,'https://nativaliving.mx/cdn/shop/files/6_2c34767c-6e84-4075-a0c5-ec49ce302b49.png?v=1687281587&width=1500'),(31,'Polo ecologico verde oliva','Confeccionado con materiales reciclados y botones de coco natural.',39.90,1,1,30,'https://oechsle.vteximg.com.br/arquivos/ids/17659934-1000-1000/image-31a98cbc5f6e467085ae8a74632aef27.jpg?v=638506813309430000'),(32,'Blusa de lino natural beige','Tela ligera y fresca, ideal para climas cÃ¡lidos.',59.90,1,1,30,'https://shop.mango.com/assets/rcs/pics/static/T7/fotos/S/77010350_30.jpg?imwidth=2048&imdensity=1&ts=1715160877445'),(33,'Camiseta reciclada gris jaspeado','Elaborada con mezcla de algodÃ³n reciclado y poliÃ©ster sostenible.',29.90,1,1,30,'https://monsterstamping.es/1020-medium_default/camiseta-color-mujer-personalizada.jpg'),(34,'Pantalon organico negro clasico','Hecho con algodÃ³n orgÃ¡nico, cÃ³modo y versÃ¡til para cualquier ocasiÃ³n.',40.00,1,2,30,'https://media-cdn.placedestendances.com/image/91/8/6587918.jpg?fit=bounds&bg-color=F7F7F7&width=571&height=782&canvas=571-782'),(35,'Pantalon Reciclado Azul Marino Oscuro','Elaborado con mezclas de fibras recicladas, resistente y moderno.',150.00,1,2,30,'https://media.sezane.com/image/upload/c_fill,d_placeholder_dark.png,fl_progressive:semi,h_816,q_auto:best,w_582/ozvr50gwtctneasdnpwu.jpg'),(36,'PantalÃ³n vegano verde oliva','Libre de productos animales, con tela duradera y transpirable.',79.00,1,2,30,'https://www.squeeze.pe/assets/upload/producto/5051116644_1.jpg'),(37,'Vestido de lino beige claro','Tela fresca y transpirable, ideal para dÃ­as soleados.',150.00,1,3,30,'https://static.bershka.net/assets/public/cc04/28f4/dd634d078a18/98c9a2eaf4f6/00747028306-p/00747028306-p.jpg?ts=1747904247863&w=850'),(38,'Vestido ecologico verde oliva','Confeccionado con fibras recicladas y tintes naturales.',179.00,1,3,30,'https://mauiofficial.com/img/p/8/0/0/8/8008.jpg'),(39,'Vestido vegano azul marino','Libre de materiales animales, elegante y comodo.',199.00,1,3,30,'https://img01.ztat.net/article/spp-media-p1/f603144310454e5f99af6d4009771536/99a6bbe7e44e4bf28ba10f3adf332ac9.jpg?imwidth=300'),(40,'Acondicionador solido de Coco ','Nutre y suaviza el cabello de forma ecolÃ³gica.',18.50,4,10,50,'https://bamboobalance.pe/wp-content/uploads/2021/02/acondicionador-solido-erabambu.png'),(41,'Aceite capilar de argan organico','Repara el cabello seco y da brillo natural.',35.90,4,10,40,'https://www.nuaperu.com/wp-content/uploads/2023/12/Aceite-argan-nua-peru-30ml.png'),(42,'Mascarilla capilar de aloe vera','Hidrata profundamente con extractos naturales.',39.90,4,10,40,'https://m.media-amazon.com/images/I/71ZddIjtWYL._AC_UF894,1000_QL80_.jpg'),(43,'Crema corporal de manteca de karite','Hidratacion profunda con formula natural y vegana.',35.00,4,11,40,'https://armoniabio.com/blog/wp-content/uploads/2016/10/93-large.jpg'),(44,'Exfoliante natural de cafe y coco','Elimina impurezas y suaviza la piel.',35.00,4,11,30,'https://cromantic.vtexassets.com/arquivos/ids/181747/63889--EXFOLIANTE-CAFE-COOL-NATURE-COCO-200ML---1.jpg?v=638278005540700000'),(45,'Desodorante vegano en barra','Sin aluminio ni fragancias sinteticas, con ingredientes naturales.',20.00,4,11,30,'https://zerowastedistribution.com/839-home_default/desodorante-vegano-de-cedro-y-rosa.jpg'),(46,'Set corporal sostenible completo','Incluye jabÃ³n, crema y exfoliante natural.',100.00,4,11,10,'https://media.falabella.com/falabellaPE/130543003_1/w=800,h=800,fit=pad');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subcategorias`
--

DROP TABLE IF EXISTS `subcategorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subcategorias` (
  `id_subcategoria` int NOT NULL AUTO_INCREMENT,
  `nombre_subcategoria` varchar(50) NOT NULL,
  `id_categoria` int NOT NULL,
  PRIMARY KEY (`id_subcategoria`),
  KEY `id_categoria` (`id_categoria`),
  CONSTRAINT `subcategorias_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subcategorias`
--

LOCK TABLES `subcategorias` WRITE;
/*!40000 ALTER TABLE `subcategorias` DISABLE KEYS */;
INSERT INTO `subcategorias` VALUES (1,'Camisetas',1),(2,'Pantalones',1),(3,'Vestidos',1),(4,'Bolsos',2),(5,'Carteras',2),(6,'Joyería',2),(7,'Cocina',3),(8,'Baño',3),(9,'Decoración',3),(10,'Cuidado Facial',4),(11,'Cabello',4),(12,'Corporal',4);
/*!40000 ALTER TABLE `subcategorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `contraseña` varchar(100) NOT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `telefono` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Admin EcoStyle','admin@ecostyle.com','admin123','Av. Ecológica 123','987654321');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-02  2:08:36
