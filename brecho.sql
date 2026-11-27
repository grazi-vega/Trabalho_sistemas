-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 08/11/2026 às 09:16
-- Versão do servidor: 10.11.16-MariaDB
-- Versão do PHP: 8.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `brecho`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `adm`
--

CREATE TABLE `adm` (
  `id_adm` int(11) NOT NULL,
  `nome` varchar(250) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `adm`
--

INSERT INTO `adm` (`id_adm`, `nome`, `email`, `senha`) VALUES
(1, 'Administrador Principal', 'admin@brecho.com', '123456'),
(2, 'Carlos Mendes', 'carlos@brecho.com', '123456');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome`) VALUES
(1, 'Camisetas'),
(2, 'Calças'),
(3, 'Vestidos'),
(4, 'Jaquetas'),
(5, 'Saias'),
(6, 'Acessórios');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nome` varchar(250) NOT NULL,
  `email` varchar(250) NOT NULL,
  `senha` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nome`, `email`, `senha`) VALUES
(1, 'Ana Carolina', 'ana@gmail.com', '123456'),
(2, 'João Pedro', 'joao@gmail.com', '123456'),
(3, 'Mariana Silva', 'mariana@gmail.com', '123456'),
(4, 'Lucas Oliveira', 'lucas@gmail.com', '123456'),
(5, 'Beatriz Santos', 'beatriz@gmail.com', '123456');

-- --------------------------------------------------------

--
-- Estrutura para tabela `endereco`
--

CREATE TABLE `endereco` (
  `id_endereco` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `cep` varchar(150) NOT NULL,
  `rua` varchar(150) NOT NULL,
  `numero` varchar(50) NOT NULL,
  `comple` varchar(150) DEFAULT NULL,
  `cidade` varchar(150) NOT NULL,
  `estado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `endereco`
--

INSERT INTO `endereco` (`id_endereco`, `id_cliente`, `cep`, `rua`, `numero`, `comple`, `cidade`, `estado`) VALUES
(1, 1, '13231-000', 'Rua das Flores', '120', 'Casa', 'Campo Limpo Paulista', 'SP'),
(2, 2, '13232-000', 'Rua São João', '45', 'Apartamento 12', 'Jundiaí', 'SP'),
(3, 3, '13233-000', 'Avenida Brasil', '300', NULL, 'Várzea Paulista', 'SP'),
(4, 4, '13234-000', 'Rua das Palmeiras', '78', 'Casa 2', 'Jundiaí', 'SP'),
(5, 5, '13235-000', 'Rua Central', '210', 'Apartamento 5', 'Campo Limpo Paulista', 'SP');

-- --------------------------------------------------------

--
-- Estrutura para tabela `item_pedi`
--

CREATE TABLE `item_pedi` (
  `id_item` int(11) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_pro` int(11) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `preco_uni` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `item_pedi`
--

INSERT INTO `item_pedi` (`id_item`, `id_pedido`, `id_pro`, `quantidade`, `preco_uni`) VALUES
(1, 1, 1, 1, 29.90),
(2, 1, 2, 1, 35.00),
(3, 2, 3, 1, 59.90),
(4, 3, 5, 1, 69.90),
(5, 3, 10, 1, 45.00),
(6, 3, 1, 1, 34.90),
(7, 4, 8, 1, 99.90),
(8, 5, 9, 1, 39.90),
(9, 5, 10, 1, 45.00);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `data_pedi` datetime NOT NULL DEFAULT current_timestamp(),
  `transportadora` varchar(50) DEFAULT NULL,
  `data_envio` datetime DEFAULT NULL,
  `codigo_rastreio` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `id_cliente`, `total`, `data_pedi`, `transportadora`, `data_envio`, `codigo_rastreio`) VALUES
(1, 1, 64.90, '2026-11-07 12:28:43', 'Correios', '2026-10-25 10:00:00', 'BR123456789'),
(2, 2, 59.90, '2026-11-07 12:28:43', 'Jadlog', '2026-10-26 14:30:00', 'JD987654321'),
(3, 3, 149.80, '2026-11-07 12:28:43', NULL, NULL, NULL),
(4, 4, 99.90, '2026-11-07 12:28:43', 'Correios', '2026-10-28 09:00:00', 'BR456789123'),
(5, 5, 84.90, '2026-11-07 12:28:43', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produtos`
--

CREATE TABLE `produtos` (
  `id_pro` int(11) NOT NULL,
  `id_categoria` int(11) NOT NULL,
  `id_adm` int(11) NOT NULL,
  `descricao` varchar(250) NOT NULL,
  `tamanho` varchar(20) NOT NULL,
  `preco` decimal(10,2) NOT NULL,
  `quantidade` int(11) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `nome` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `produtos`
--

INSERT INTO `produtos` (`id_pro`, `id_categoria`, `id_adm`, `descricao`, `tamanho`, `preco`, `quantidade`, `estado`, `nome`) VALUES
(1, 1, 1, 'Camiseta básica de algodão', 'M', 29.90, 10, 'Usado', 'Camiseta Branca'),
(2, 1, 1, 'Camiseta estampada em ótimo estado', 'G', 35.00, 5, 'Usado', 'Camiseta Estampada'),
(3, 2, 1, 'Calça jeans azul', '40', 59.90, 8, 'Usado', 'Calça Jeans'),
(4, 2, 2, 'Calça preta feminina', '38', 49.90, 4, 'Usado', 'Calça Preta'),
(5, 3, 1, 'Vestido floral', 'M', 69.90, 3, 'Usado', 'Vestido Floral'),
(6, 3, 2, 'Vestido vermelho elegante', 'P', 79.90, 2, 'Usado', 'Vestido Vermelho'),
(7, 4, 1, 'Jaqueta jeans', 'G', 89.90, 4, 'Usado', 'Jaqueta Jeans'),
(8, 4, 2, 'Jaqueta de couro sintético', 'M', 99.90, 2, 'Usado', 'Jaqueta Preta'),
(9, 5, 1, 'Saia jeans curta', '38', 39.90, 6, 'Usado', 'Saia Jeans'),
(10, 6, 2, 'Bolsa feminina pequena', 'Único', 45.00, 7, 'Usado', 'Bolsa Feminina');

-- --------------------------------------------------------

--
-- Estrutura para tabela `status`
--

CREATE TABLE `status` (
  `id_status` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `id_pedido` int(11) NOT NULL,
  `id_adm` int(11) NOT NULL,
  `data_status` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `status`
--

INSERT INTO `status` (`id_status`, `nome`, `id_pedido`, `id_adm`, `data_status`) VALUES
(1, 'Enviado', 1, 1, '2026-10-25 10:00:00'),
(2, 'Enviado', 2, 2, '2026-10-26 14:30:00'),
(3, 'Aguardando pagamento', 3, 1, '2026-10-27 11:00:00'),
(4, 'Enviado', 4, 2, '2026-10-28 09:00:00'),
(5, 'Pagamento aprovado', 5, 1, '2026-10-29 15:00:00');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `adm`
--
ALTER TABLE `adm`
  ADD PRIMARY KEY (`id_adm`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `endereco`
--
ALTER TABLE `endereco`
  ADD PRIMARY KEY (`id_endereco`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Índices de tabela `item_pedi`
--
ALTER TABLE `item_pedi`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_pro` (`id_pro`);

--
-- Índices de tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Índices de tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id_pro`),
  ADD KEY `id_categoria` (`id_categoria`),
  ADD KEY `id_adm` (`id_adm`);

--
-- Índices de tabela `status`
--
ALTER TABLE `status`
  ADD PRIMARY KEY (`id_status`),
  ADD KEY `id_pedido` (`id_pedido`),
  ADD KEY `id_adm` (`id_adm`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `adm`
--
ALTER TABLE `adm`
  MODIFY `id_adm` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `endereco`
--
ALTER TABLE `endereco`
  MODIFY `id_endereco` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `item_pedi`
--
ALTER TABLE `item_pedi`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de tabela `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `id_pro` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `status`
--
ALTER TABLE `status`
  MODIFY `id_status` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `endereco`
--
ALTER TABLE `endereco`
  ADD CONSTRAINT `endereco_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Restrições para tabelas `item_pedi`
--
ALTER TABLE `item_pedi`
  ADD CONSTRAINT `item_pedi_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  ADD CONSTRAINT `item_pedi_ibfk_2` FOREIGN KEY (`id_pro`) REFERENCES `produtos` (`id_pro`);

--
-- Restrições para tabelas `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Restrições para tabelas `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  ADD CONSTRAINT `produtos_ibfk_2` FOREIGN KEY (`id_adm`) REFERENCES `adm` (`id_adm`);

--
-- Restrições para tabelas `status`
--
ALTER TABLE `status`
  ADD CONSTRAINT `status_ibfk_1` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`),
  ADD CONSTRAINT `status_ibfk_2` FOREIGN KEY (`id_adm`) REFERENCES `adm` (`id_adm`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
