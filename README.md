# 🎧 Service Desk em Grafos com Neo4j

Projeto do desafio da DIO: modelagem de um Service Desk como banco de dados em grafos usando Neo4j AuraDB Free. Dados fictícios.

## 📌 Contexto
Em um Service Desk, usuários abrem chamados, técnicos atendem e cada chamado envolve um sistema. Perguntas como "qual sistema mais gera chamados?" ou "quem atende os casos críticos?" dependem das conexões entre essas entidades.

## 🔗 Por que grafos?
As relações são o centro da análise. Em um banco relacional seriam vários JOINs; no grafo, as conexões já estão armazenadas e as consultas de caminho ficam simples e rápidas.

## 🧩 Modelo do grafo
- **Nós:** Usuario (nome, setor), Tecnico (nome), Chamado (id, prioridade, status), Sistema (nome)
- **Relacionamentos:** (Usuario)-[:ABRIU]->(Chamado), (Tecnico)-[:ATENDEU]->(Chamado), (Chamado)-[:SOBRE]->(Sistema)

![Modelo](images/grafos.jpeg)

## 📂 Estrutura
- `data/chamados.csv` – dataset (20 chamados)
- `scripts/carga.cypher` – carga com LOAD CSV
- `scripts/consultas.cypher` – consultas de negócio
- `images/` – evidências visuais

## ▶️ Como executar
1. Crie uma instância grátis em https://console.neo4j.io
2. Abra a instância em **Query**
3. Execute `scripts/carga.cypher`
4. Execute as consultas de `scripts/consultas.cypher`

Resultado da carga: 35 nós e 60 relacionamentos.

![Grafo](images/grafos1.jpeg)

## 📊 Perguntas de negócio
**1. Qual sistema gera mais chamados?**
![Consulta 1](images/consulta.jpeg)

**2. Qual técnico atende mais chamados de prioridade Alta?**
![Consulta 2](images/consulta1.jpeg)

**3. Como é a rede de chamados da usuária Ana?**
![Consulta 3](images/grafos2.jpeg)

## 🛠️ Troubleshooting
- **Repositório criado com nome de arquivo:** corrigido separando nome do repositório e caminho do arquivo.
- **`Connection.MissingDatabaseError: No active database`:** a consulta rodou antes de conectar; resolvido conectando à instância antes de executar.
- **Duas instâncias no Aura:** uma era do teste pago (expira em 14 dias); o projeto usa só a AuraDB Free.
- **Tradutor do navegador:** traduzia comandos e nomes de pastas, causando confusão.
- **Upload na pasta errada:** imagens quase foram para dentro de `data/`; corrigido fazendo o upload pela raiz do repositório.
- **Constraint "já existe":** aviso, não erro, por usar `IF NOT EXISTS`.

## 👩‍💻 Autora
Thaynara – Thayma Inova
