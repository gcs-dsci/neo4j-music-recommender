// Totais esperados: 5 usuarios, 8 musicas, 5 artistas, 3 generos, 15 OUVIU,
// 8 INTERPRETADA_POR e 8 PERTENCE_A.
MATCH (u:Usuario) RETURN count(u) AS usuarios;
MATCH (m:Musica) RETURN count(m) AS musicas;
MATCH (a:Artista) RETURN count(a) AS artistas;
MATCH (g:Genero) RETURN count(g) AS generos;
MATCH ()-[r:OUVIU]->() RETURN count(r) AS audicoes;
MATCH ()-[r:INTERPRETADA_POR]->() RETURN count(r) AS vinculos_artista;
MATCH ()-[r:PERTENCE_A]->() RETURN count(r) AS vinculos_genero;
// Inspecione uma amostra do grafo:
MATCH p=(u:Usuario)-[:OUVIU]->(m:Musica)-[:INTERPRETADA_POR]->(a:Artista)
RETURN p LIMIT 20;
