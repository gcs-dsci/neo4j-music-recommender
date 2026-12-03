// NOTE: The following script syntax is valid for database version 5.0 and above.

:param {
  // Define the file path root and the individual file names required for loading.
  // https://neo4j.com/docs/operations-manual/current/configuration/file-locations/
  file_path_root: 'file:///', // Change this to the folder your script can access the files at.
  file_0: 'artistas.csv',
  file_1: 'generos.csv',
  file_2: 'musicas.csv',
  file_3: 'usuarios.csv',
  file_4: 'audicoes.csv'
};

// CONSTRAINT creation
// -------------------
//
// Create key and uniqueness constraints for node labels and relationship types. This ensures ID property uniqueness and prevents duplicate entries from being introduced.
//
CREATE CONSTRAINT `id_Artista_key` IF NOT EXISTS
FOR (n: `Artista`)
REQUIRE (n.`id`) IS NODE KEY;
CREATE CONSTRAINT `id_Genero_key` IF NOT EXISTS
FOR (n: `Genero`)
REQUIRE (n.`id`) IS NODE KEY;
CREATE CONSTRAINT `id_Musica_key` IF NOT EXISTS
FOR (n: `Musica`)
REQUIRE (n.`id`) IS NODE KEY;
CREATE CONSTRAINT `id_Usuario_key` IF NOT EXISTS
FOR (n: `Usuario`)
REQUIRE (n.`id`) IS NODE KEY;

:param {
  idsToSkip: [],
  bracketPairs: [["{","}"],["<",">"],["[","]"],["(",")"]]
};

// NODE load
// ---------
//
// Load nodes in batches, one node label at a time. Nodes will be created using a MERGE statement to ensure a node with the same label and ID property remains unique. Pre-existing nodes found by a MERGE statement will have their other properties set to the latest values encountered in a load file.
//
// NOTE: Any nodes with IDs in the 'idsToSkip' list parameter will not be loaded.
LOAD CSV WITH HEADERS FROM ($file_path_root + $file_0) AS row
WITH row
WHERE NOT row.`id` IN $idsToSkip AND NOT row.`id` IS NULL
CALL (row) {
  MERGE (n: `Artista` { `id`: row.`id` })
  SET n.`id` = row.`id`
  SET n.`nome` = row.`nome`
} IN TRANSACTIONS OF 10000 ROWS;

LOAD CSV WITH HEADERS FROM ($file_path_root + $file_1) AS row
WITH row
WHERE NOT row.`id` IN $idsToSkip AND NOT row.`id` IS NULL
CALL (row) {
  MERGE (n: `Genero` { `id`: row.`id` })
  SET n.`id` = row.`id`
  SET n.`nome` = row.`nome`
} IN TRANSACTIONS OF 10000 ROWS;

LOAD CSV WITH HEADERS FROM ($file_path_root + $file_2) AS row
WITH row
WHERE NOT row.`id` IN $idsToSkip AND NOT row.`id` IS NULL
CALL (row) {
  MERGE (n: `Musica` { `id`: row.`id` })
  SET n.`id` = row.`id`
  SET n.`artistaId` = row.`artista_id`
  SET n.`generoId` = row.`genero_id`
  SET n.`titulo` = row.`titulo`
} IN TRANSACTIONS OF 10000 ROWS;

LOAD CSV WITH HEADERS FROM ($file_path_root + $file_3) AS row
WITH row
WHERE NOT row.`id` IN $idsToSkip AND NOT row.`id` IS NULL
CALL (row) {
  MERGE (n: `Usuario` { `id`: row.`id` })
  SET n.`id` = row.`id`
  SET n.`nome` = row.`nome`
} IN TRANSACTIONS OF 10000 ROWS;


// RELATIONSHIP load
// -----------------
//
// Load relationships in batches, one relationship type at a time. Relationships are created using a MERGE statement, meaning only one relationship of a given type will ever be created between a pair of nodes.
LOAD CSV WITH HEADERS FROM ($file_path_root + $file_2) AS row
WITH row 
CALL (row) {
  MATCH (source: `Musica` { `id`: row.`id` })
  MATCH (target: `Artista` { `id`: row.`artista_id` })
  MERGE (source)-[r: `PERFORMED_BY`]->(target)
} IN TRANSACTIONS OF 10000 ROWS;

LOAD CSV WITH HEADERS FROM ($file_path_root + $file_2) AS row
WITH row 
CALL (row) {
  MATCH (source: `Musica` { `id`: row.`id` })
  MATCH (target: `Genero` { `id`: row.`genero_id` })
  MERGE (source)-[r: `BELONGS_TO`]->(target)
} IN TRANSACTIONS OF 10000 ROWS;

LOAD CSV WITH HEADERS FROM ($file_path_root + $file_4) AS row
WITH row 
CALL (row) {
  MATCH (source: `Usuario` { `id`: row.`usuario_id` })
  MATCH (target: `Musica` { `id`: row.`musica_id` })
  MERGE (source)-[r: `LISTENED_TO`]->(target)
  SET r.`nota` = toInteger(trim(row.`nota`))
} IN TRANSACTIONS OF 10000 ROWS;
