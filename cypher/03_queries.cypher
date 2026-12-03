// Q1: recomendacao colaborativa para u1. Contagem de ouvintes semelhantes distintos.
MATCH (alvo:Usuario {id:'u1'})-[:OUVIU]->(comum:Musica)<-[:OUVIU]-(vizinho:Usuario)
WHERE vizinho <> alvo
MATCH (vizinho)-[:OUVIU]->(sugestao:Musica)
WHERE NOT EXISTS { MATCH (alvo)-[:OUVIU]->(sugestao) }
RETURN sugestao.id AS id, sugestao.titulo AS musica,
       count(DISTINCT vizinho) AS pontuacao
ORDER BY pontuacao DESC, musica ASC;

// Q2: explicabilidade: usuarios similares e musica em comum que sustentam cada sugestao.
MATCH (alvo:Usuario {id:'u1'})-[:OUVIU]->(comum:Musica)<-[:OUVIU]-(vizinho:Usuario)
WHERE vizinho <> alvo
MATCH (vizinho)-[:OUVIU]->(sugestao:Musica)
WHERE NOT EXISTS { MATCH (alvo)-[:OUVIU]->(sugestao) }
RETURN sugestao.titulo AS recomendada,
       collect(DISTINCT vizinho.nome) AS usuarios_similares,
       collect(DISTINCT comum.titulo) AS musicas_em_comum
ORDER BY recomendada;

// Q3: recomendacoes por genero mais ouvido, sem repetir musicas ja ouvidas.
MATCH (alvo:Usuario {id:'u1'})-[:OUVIU]->(:Musica)-[:PERTENCE_A]->(g:Genero)
WITH alvo, g, count(*) AS afinidade
MATCH (candidata:Musica)-[:PERTENCE_A]->(g)
WHERE NOT EXISTS { MATCH (alvo)-[:OUVIU]->(candidata) }
RETURN candidata.titulo AS musica, g.nome AS genero, afinidade
ORDER BY afinidade DESC, musica ASC;

// Q4: artistas mais ouvidos no conjunto inteiro.
MATCH (:Usuario)-[:OUVIU]->(m:Musica)-[:INTERPRETADA_POR]->(a:Artista)
RETURN a.nome AS artista, count(*) AS audicoes
ORDER BY audicoes DESC, artista ASC;
