# Modelo conceitual do grafo

```mermaid
flowchart LR
  U["Usuario {id, nome}"] -->|"OUVIU {nota}"| M["Musica {id, titulo}"]
  M -->|INTERPRETADA_POR| A["Artista {id, nome}"]
  M -->|PERTENCE_A| G["Genero {id, nome}"]
```

O diagrama é conceitual. Para a entrega, reproduza-o no Arrows e exporte como PNG; em seguida adicione a imagem ao README. Uma captura de `CALL db.schema.visualization()` no Neo4j Browser também pode servir como evidência do esquema real.
