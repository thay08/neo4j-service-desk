// 1. Qual sistema gera mais chamados?
MATCH (c:Chamado)-[:SOBRE]->(s:Sistema)
RETURN s.nome AS sistema, count(c) AS total ORDER BY total DESC;

// 2. Qual técnico atende mais chamados de prioridade Alta?
MATCH (t:Tecnico)-[:ATENDEU]->(c:Chamado {prioridade:'Alta'})
RETURN t.nome AS tecnico, count(c) AS total ORDER BY total DESC;

// 3. Rede de chamados da usuária Ana
MATCH p=(:Usuario {nome:'Ana'})-[*1..2]-() RETURN p;

// Modelo do grafo
CALL db.schema.visualization();
