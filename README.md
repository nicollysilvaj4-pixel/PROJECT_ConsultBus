# Projeto Integrado — Sistema de Acesso e Consulta para Motoristas de Ônibus

Este repositório contém a implementação prática desenvolvida para o **Projeto Integrado Interdisciplinar**. O sistema visa automatizar a verificação autônoma de escalas de trabalho para motoristas de transporte público via dispositivo móvel.

## 🛠️ Tecnologias Utilizadas
- **Linguagem:** Python 3
- **Banco de Dados:** MySQL (Engine InnoDB)
- **Criptografia:** SHA-256 (`hashlib`)

## 📌 Funcionalidades Implementadas
1. **Login de Usuário:** Validação segura de credenciais através de comparação de resumo criptográfico (SHA-256) no banco de dados.
2. **Consulta de Escala de Trabalho:** Recuperação dinâmica da jornada, horário, linha e prefixo do veículo associados estritamente ao motorista logado.

## 🗂️ Estrutura do Repositório
- `main.py`: Código-fonte em Python contendo a lógica das funcionalidades e conexão com o banco.
- `banco_de_dados.sql`: Script SQL contendo a criação das tabelas (DDL) e inserção dos dados de teste (DML).
- `README.md`: Documentação oficial do projeto.

## 🚀 Como Executar o Projeto
1. Execute o script `banco_de_dados.sql` no seu SGBD (MySQL Workbench ou phpMyAdmin).
2. Certifique-se de ter o Python 3 e o conector instalados (`pip install mysql-connector-python`).
3. Execute o script principal no terminal:
   ```bash
   python main.py# PROJECT_ConsultBus
