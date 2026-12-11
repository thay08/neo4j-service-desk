// Garante que não haverá chamados duplicados
CREATE CONSTRAINT IF NOT EXISTS FOR (c:Chamado) REQUIRE c.id IS UNIQUE;

// Lê o CSV do GitHub e cria nós e relacionamentos
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/Thay08/neo4j-service-desk/main/data/chamados.csv' AS l
MERGE (u:Usuario {nome: l.usuario}) SET u.setor = l.setor
MERGE (t:Tecnico {nome: l.tecnico})
MERGE (s:Sistema {nome: l.sistema})
MERGE (c:Chamado {id: l.id})
  SET c.prioridade = l.prioridade, c.status = l.status
MERGE (u)-[:ABRIU]->(c)
MERGE (t)-[:ATENDEU]->(c)
MERGE (c)-[:SOBRE]->(s);
