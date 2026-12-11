-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 11, 2026 at 10:46 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `crud_sklep`
--
CREATE DATABASE IF NOT EXISTS `crud_sklep` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_polish_ci;
USE `crud_sklep`;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `kategorie`
--

CREATE TABLE IF NOT EXISTS `kategorie` (
                                           `id` int(11) NOT NULL AUTO_INCREMENT,
    `nazwa` varchar(100) NOT NULL,
    PRIMARY KEY (`id`)
    ) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

--
-- Dumping data for table `kategorie`
--

INSERT INTO `kategorie` (`id`, `nazwa`) VALUES
                                            (1, 'Komputery nowe'),
                                            (2, 'Akcesoria komputerowe'),
                                            (3, 'Monitory oled'),
                                            (4, 'Podzespoły'),
                                            (5, 'Urządzenia sieciowe'),
                                            (7, 'Drukarki');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `produkty`
--

CREATE TABLE IF NOT EXISTS `produkty` (
                                          `id` int(11) NOT NULL AUTO_INCREMENT,
    `nazwa` varchar(100) NOT NULL,
    `cena` decimal(10,2) NOT NULL,
    `ilosc` int(11) NOT NULL DEFAULT 0,
    `kategoria_id` int(11) NOT NULL,
    PRIMARY KEY (`id`),
    KEY `kategoria_id` (`kategoria_id`)
    ) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_polish_ci;

--
-- Dumping data for table `produkty`
--

INSERT INTO `produkty` (`id`, `nazwa`, `cena`, `ilosc`, `kategoria_id`) VALUES
                                                                            (1, 'Laptop Lenovo IdeaPad', 2499.00, 8, 1),
                                                                            (2, 'Laptop ASUS VivoBook', 2799.00, 5, 1),
                                                                            (3, 'Komputer stacjonarny Ryzen 5', 2899.00, 4, 1),
                                                                            (4, 'Mini PC Intel N100', 899.00, 12, 1),
                                                                            (5, 'Laptop Acer Aspire', 2199.00, 0, 1),
                                                                            (6, 'Komputer stacjonarny Core i5', 3199.00, 3, 1),
                                                                            (7, 'Mysz Logitech M185', 49.99, 32, 2),
                                                                            (8, 'Klawiatura przewodowa', 69.90, 24, 2),
                                                                            (9, 'Słuchawki z mikrofonem', 129.00, 15, 2),
                                                                            (10, 'Kamera internetowa Full HD', 159.99, 10, 2),
                                                                            (11, 'Podkładka pod mysz', 19.99, 40, 2),
                                                                            (12, 'Hub USB 4-portowy', 59.90, 18, 2),
                                                                            (13, 'Monitor Samsung 24 cale', 449.00, 9, 3),
                                                                            (14, 'Monitor LG 27 cali', 699.00, 6, 3),
                                                                            (15, 'Monitor Dell 24 cale', 599.00, 8, 3),
                                                                            (16, 'Monitor AOC 27 cali 180 Hz', 899.00, 4, 3),
                                                                            (17, 'Monitor Philips 22 cale', 349.00, 0, 3),
                                                                            (18, 'Monitor MSI 32 cale', 1299.00, 3, 3),
                                                                            (19, 'Dysk SSD 500 GB', 149.99, 20, 4),
                                                                            (20, 'Dysk SSD NVMe 1 TB', 289.00, 14, 4),
                                                                            (21, 'Pamięć RAM DDR4 8 GB', 79.00, 25, 4),
                                                                            (22, 'Pamięć RAM DDR4 16 GB', 149.00, 18, 4),
                                                                            (23, 'Zasilacz ATX 650 W', 299.00, 7, 4),
                                                                            (24, 'Procesor AMD Ryzen 5', 499.00, 5, 4),
                                                                            (25, 'Router MikroTik hEX', 249.00, 10, 5),
                                                                            (26, 'Switch 8-portowy', 119.00, 16, 5),
                                                                            (27, 'Access Point Wi-Fi 6', 349.00, 6, 5),
                                                                            (28, 'Karta sieciowa USB Wi-Fi', 89.99, 22, 5),
                                                                            (29, 'Przewód Ethernet 5 m', 15.99, 50, 5),
                                                                            (30, 'Switch 16-portowy', 279.00, 0, 5);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `produkty`
--
ALTER TABLE `produkty`
    ADD CONSTRAINT `produkty_ibfk_1` FOREIGN KEY (`kategoria_id`) REFERENCES `kategorie` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
