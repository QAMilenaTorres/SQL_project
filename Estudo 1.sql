-- DROP e criação da tabela usuarios
DROP TABLE IF EXISTS usuarios;
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cidade VARCHAR(50),
    estado VARCHAR(2),
    data_cadastro DATE,
    vip BOOLEAN DEFAULT FALSE
);

-- Inserção de usuários (corrigi ids faltando e vírgulas)
INSERT INTO usuarios (id, nome, email, cidade, estado, data_cadastro, vip) VALUES
(1,'Ana Silva','ana.silva@email.com','Florianópolis','SC','2023-01-10',TRUE),
(2,'Bruno Souza','bruno.souza@email.com','São Paulo','SP','2023-02-15',FALSE),
(3,'Carla Mendes','carla.mendes@email.com','Rio de Janeiro','RJ','2023-03-20',TRUE),
(4,'Diego Costa','diego.costa@email.com','Belo Horizonte','MG','2022-04-05',FALSE),
(5,'Eduarda Lima','eduarda.lima@email.com','Porto Alegre','RS','2023-05-18',TRUE),
(6,'Victor Araújo','victor.araujo@email.com','Curitiba','PR','2023-08-01',FALSE),
(7,'Ana Barros','ana.barros@email.com','Barueri','SP','2023-04-10',FALSE),
(8,'Bruno Correia','bruno.correia@email.com','São Leopoldo','RS','2023-01-15',TRUE),
(9,'Chico Mendes','chico.mendes@email.com','Rio de Janeiro','RJ','2024-09-23',TRUE),
(10,'Francisco Souza','francisco.souza@email.com','Belo Horizonte','MG','2023-05-05',FALSE),
(11,'Eduardo Limo','eduardo.limo@email.com','Porto Alegre','RS','2023-05-06',TRUE),
(12,'Vitor Abestado','vitor.abestado@email.com','Curitiba','PR','2022-08-07',FALSE),
(13,'Ana Beatriz','ana.beatriz@email.com','Salvador','BA','2023-02-11',TRUE),
(14,'Bruna Bacardi','bruna.bacardi@email.com','Itapema','SC','2023-02-15',FALSE),
(15,'Carlos Machado','carlos.machado@email.com','Volta Redonda','RJ','2023-03-20',TRUE),
(16,'Milena Torres','milena.torres@email.com','Itajaí','SC','2023-04-05',FALSE),
(17,'Eduardo Souza','eduardo.souza@email.com','Caçapava do Sul','RS','2024-05-18',TRUE),
(18,'Victor Paulo de Souza','victor.paulo.souza@email.com','São Leopoldo','RS','2023-08-01',FALSE),
(19,'Bruno Pereira','bruno.pereira@email.com','São Gabriel','MT','2021-01-17',TRUE),
(20,'Sonia Pereira','sonia.pereira@email.com','São Pedro','MS','2022-09-22',TRUE),
(21,'Eduarda Pires','eduarda.pires@email.com','Bacabal','MA','2024-05-06',TRUE),
(22,'Victor Abel','victor.abel@email.com','Beberibe','CE','2024-03-04',FALSE),
(23,'Ana Cristina','ana.cristina@email.com','Salvador','BA','2022-01-11',TRUE),
(24,'Bianca Oliveira','bianca.oliveira@email.com','Aracruz','ES','2022-02-12',FALSE),
(25,'Nelson Machado','nelson.machado@email.com','Alto','PI','2022-05-24',TRUE);

-- DROP e criação da tabela transacoes
DROP TABLE IF EXISTS transacoes;
CREATE TABLE transacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    produto VARCHAR(100),
    categoria VARCHAR(150),
    valor DECIMAL(10,2),
    quantidade INT,
    data_compra DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

-- Inserção de transações (corrigi vírgulas, datas, status)
INSERT INTO transacoes (usuario_id, produto, categoria, valor, quantidade, data_compra, status) VALUES
(1, 'Smartphone Galaxy S23', 'Eletrônicos', 4500.00, 1, '2025-08-01 10:23:00', 'pago'),
(2, 'Notebook Dell Inspiron', 'Eletrônicos', 3500.00, 1, '2025-08-02 12:45:00', 'pago'),
(19, 'Cadeira Gamer', 'Móveis', 1200.00, 1, '2025-08-03 14:15:00', 'pendente'),
(3, 'Headset Razer', 'Eletrônicos', 650.00, 2, '2021-08-04 09:30:00', 'cancelado'),
(5, 'Mesa Escritório', 'Móveis', 800.00, 1, '2022-08-05 16:50:00', 'pago'),
(7, 'Cadeira Gamer', 'Móveis', 700.00, 2, '2024-06-06 12:55:00', 'cancelado'),
(6, 'Mesa Escritório', 'Móveis', 1000.00, 1, '2025-04-05 13:51:00', 'pago'),
(8, 'Teclado de Computador', 'Periférico', 250.00, 1, '2025-06-02 18:45:00', 'pendente'),
(3, 'Headset Redragon', 'Eletrônicos', 650.00, 1, '2021-08-05 06:31:00', 'pago'),
(18, 'Mouse Logitech', 'Periférico', 180.00, 1, '2025-07-12 11:20:00', 'pago'),
(4, 'Monitor Samsung 27"', 'Eletrônicos', 1200.00, 1, '2025-05-08 15:45:00', 'pendente'),
(14, 'Cadeira de Escritório', 'Móveis', 900.00, 1, '2025-06-15 09:10:00', 'pago'),
(11, 'Caixa de Som Bluetooth', 'Eletrônicos', 300.00, 1, '2025-07-20 17:25:00', 'cancelado'),
(16, 'Estante de Livros', 'Móveis', 600.00, 1, '2025-03-30 13:50:00', 'pago'),
(9, 'Webcam HD', 'Periférico', 400.00, 1, '2025-08-22 10:30:00', 'pendente'),
(23, 'Mouse Logitech', 'Periférico', 180.00, 1, '2025-07-12 11:20:00', 'pago'),
(25, 'Monitor Samsung 27"', 'Eletrônicos', 1300.00, 2, '2025-05-08 15:45:00', 'pendente'),
(22, 'Cadeira de Escritório', 'Móveis', 932.00, 1, '2025-04-15 10:12:21', 'pago'),
(17, 'Caixa de Som Bluetooth', 'Eletrônicos', 350.00, 1, '2025-06-21 17:28:10', 'cancelado'),
(13, 'Estante de Livros', 'Móveis', 980.00, 2, '2022-02-28 13:57:00', 'pago'),
(21, 'Webcam', 'Periférico', 120.00, 1, '2025-08-22 10:30:00', 'pago');
