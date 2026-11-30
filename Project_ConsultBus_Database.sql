CREATE DATABASE IF NOT EXISTS sistema_motorista 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE sistema_motorista;

CREATE TABLE IF NOT EXISTS MOTORISTA (
    id_motorista INT AUTO_INCREMENT PRIMARY KEY,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    categoria_cnh VARCHAR(5) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS USUARIO_LOGIN (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    id_motorista INT NOT NULL,
    login VARCHAR(20) NOT NULL UNIQUE,
    senha_hash VARCHAR(64) NOT NULL,
    status_ativo TINYINT(1) NOT NULL DEFAULT 1,
    CONSTRAINT fk_usuario_motorista 
        FOREIGN KEY (id_motorista) REFERENCES MOTORISTA (id_motorista) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ESCALA_TRABALHO (
    id_escala INT AUTO_INCREMENT PRIMARY KEY,
    id_motorista INT NOT NULL,
    codigo_veiculo VARCHAR(10) NOT NULL,
    linha_nome VARCHAR(150) NOT NULL,
    data_escala DATE NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fim TIME NOT NULL,
    CONSTRAINT fk_escala_motorista 
        FOREIGN KEY (id_motorista) REFERENCES MOTORISTA (id_motorista) 
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

INSERT INTO MOTORISTA (matricula, nome, cpf, categoria_cnh) 
VALUES ('MOT1020', 'Carlos Eduardo Silva', '12345678901', 'D')
ON DUPLICATE KEY UPDATE id_motorista=id_motorista;

INSERT INTO USUARIO_LOGIN (id_motorista, login, senha_hash, status_ativo) 
VALUES (1, 'MOT1020', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 1)
ON DUPLICATE KEY UPDATE id_usuario=id_usuario;

INSERT INTO ESCALA_TRABALHO (id_motorista, codigo_veiculo, linha_nome, data_escala, hora_inicio, hora_fim) 
VALUES (1, 'ONIBUS-302', 'Linha 105 - Terminal Central / Jardim das Flores', CURDATE(), '06:00:00', '14:20:00');
