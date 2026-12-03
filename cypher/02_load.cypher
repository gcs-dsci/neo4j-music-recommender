// CSVs precisam estar no diretório import do servidor Neo4j.
LOAD CSV WITH HEADERS FROM 'file:///usuarios.csv' AS row
MERGE (u:Usuario {id: row.id}) SET u.nome = row.nome;
LOAD CSV WITH HEADERS FROM 'file:///artistas.csv' AS row
MERGE (a:Artista {id: row.id}) SET a.nome = row.nome;
LOAD CSV WITH HEADERS FROM 'file:///generos.csv' AS row
MERGE (g:Genero {id: row.id}) SET g.nome = row.nome;
LOAD CSV WITH HEADERS FROM 'file:///musicas.csv' AS row
MERGE (m:Musica {id: row.id}) SET m.titulo = row.titulo
WITH m, row
MATCH (a:Artista {id: row.artista_id}), (g:Genero {id: row.genero_id})
MERGE (m)-[:INTERPRETADA_POR]->(a)
MERGE (m)-[:PERTENCE_A]->(g);
LOAD CSV WITH HEADERS FROM 'file:///audicoes.csv' AS row
MATCH (u:Usuario {id: row.usuario_id}), (m:Musica {id: row.musica_id})
MERGE (u)-[r:OUVIU]->(m)
SET r.nota = toInteger(row.nota);
