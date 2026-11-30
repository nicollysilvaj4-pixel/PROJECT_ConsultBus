import hashlib
import mysql.connector
from mysql.connector import Error

CONFIG_BANCO = {
    'host': 'localhost',
    'port' : 3307,
    'user': 'root',  
    'password': '',  
    'database': 'sistema_motorista',
}


def obter_conexao():
  try:
    conexao = mysql.connector.connect(**CONFIG_BANCO)
    return conexao
  except Error as err:
    print(f"[ERRO DE CONEXÃO] {err}")
    return None


def autenticar_motorista(login, senha_plana):
  
  conexao = obter_conexao()
  if not conexao:
    return False, None, None

  cursor = conexao.cursor(dictionary=True)

  senha_hash = hashlib.sha256(senha_plana.encode('utf-8')).hexdigest()

  query = """
        SELECT U.id_motorista, M.nome 
        FROM USUARIO_LOGIN U
        INNER JOIN MOTORISTA M ON U.id_motorista = M.id_motorista
        WHERE U.login = %s AND U.senha_hash = %s AND U.status_ativo = 1
    """

  cursor.execute(query, (login, senha_hash))
  resultado = cursor.fetchone()

  cursor.close()
  conexao.close()

  if resultado:
    return True, resultado['id_motorista'], resultado['nome']
  else:
    return False, None, None


def consultar_escala_trabalho(id_motorista):
  
  conexao = obter_conexao()
  if not conexao:
    return []

  cursor = conexao.cursor(dictionary=True)

  query = """
        SELECT codigo_veiculo, linha_nome, data_escala, hora_inicio, hora_fim
        FROM ESCALA_TRABALHO
        WHERE id_motorista = %s
        ORDER BY data_escala DESC
    """

  cursor.execute(query, (id_motorista,))
  escalas = cursor.fetchall()

  cursor.close()
  conexao.close()
  return escalas

if __name__ == '__main__':
  print('=== TESTANDO FUNCIONALIDADE 1: LOGIN (MYSQL) ===')
  sucesso, id_mot, nome = autenticar_motorista('MOT1020', 'password123')

  if sucesso:
    print(f'[SUCESSO] Login autorizado no MySQL! Bem-vindo(a), {nome}.')

    print('\n=== TESTANDO FUNCIONALIDADE 2: CONSULTA DE ESCALA (MYSQL) ===')
    lista_escalas = consultar_escala_trabalho(id_mot)

    for item in lista_escalas:
      print(f"Data: {item['data_escala']} | Veículo: {item['codigo_veiculo']}")
      print(f"Linha: {item['linha_nome']}")
      print(f"Horário: das {item['hora_inicio']} às {item['hora_fim']}")
      print('-' * 60)
  else:
    print('[FALHA] Credenciais inválidas ou usuário inativo no banco MySQL.')