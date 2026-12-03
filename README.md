# MusicGraph | Recomendação musical explicável com Neo4j

Projeto prático para a trilha Neo4j Certification da DIO. Demonstra recomendações colaborativas e por gênero usando relacionamentos explícitos, com dados **sintéticos** e consultas Cypher reproduzíveis.

## Problema e motivação
Como sugerir músicas ainda não ouvidas com base em gostos compartilhados? Um grafo permite percorrer `Usuario -> Musica <- Usuario -> Musica`, explicar a origem de cada sugestão e relacionar músicas a artistas e gêneros sem múltiplas junções tabulares.

## Arquitetura
- Nós: `Usuario(id,nome)`, `Musica(id,titulo)`, `Artista(id,nome)`, `Genero(id,nome)`.
- Arestas: `(:Usuario)-[:OUVIU {nota}]->(:Musica)`, `(:Musica)-[:INTERPRETADA_POR]->(:Artista)`, `(:Musica)-[:PERTENCE_A]->(:Genero)`.
- Chaves `id` são únicas por label. As avaliações variam de 1 a 5.
- Veja [modelo Mermaid](docs/modelo.md); exporte também um PNG com [Arrows](https://arrows.app/) para o portfólio.

## Estrutura
```
data/                 CSVs sintéticos, pequenos e versionáveis
cypher/01_constraints.cypher
cypher/02_load.cypher
cypher/03_queries.cypher
cypher/04_validation.cypher
docs/modelo.md
docs/evidencias.md
```

## Pré-requisitos e execução
1. Inicie uma instância Neo4j 5.x com Neo4j Browser. Use uma base vazia **de laboratório**.
2. Importe os CSVs da pasta `data/` para o diretório de importação configurado na instância, preservando os nomes. Em Aura, `file:///` não é acessível; hospede os CSVs em URLs HTTPS públicas e substitua as URLs no script, ou use uma instância local.
3. No Neo4j Browser, execute **cada instrução** de `cypher/01_constraints.cypher` e depois de `cypher/02_load.cypher`, na ordem. O Browser permite colar instruções separadas por `;`.
4. Execute as consultas de `cypher/03_queries.cypher`. O exemplo usa o usuário `u1` (Guilherme, fictício).
5. Execute `cypher/04_validation.cypher` e confira os totais. Os scripts de carga usam `MERGE` para permitir reexecução sem duplicar nós e arestas.

> **Importante:** o script é voltado para Neo4j 5.x. `LOAD CSV FROM 'file:///...'` exige arquivos disponíveis no servidor Neo4j e configuração que permita importação local. Não execute em bases produtivas.

## Perguntas de negócio
1. Quais músicas ainda não ouvidas são populares entre usuários com histórico em comum? (`03_queries`, consulta 1)
2. Por que cada música foi recomendada? (`03_queries`, consulta 2)
3. Quais músicas não ouvidas pertencem aos gêneros que o usuário mais escuta? (`03_queries`, consulta 3)
4. Quais artistas têm maior presença no histórico de audição? (`03_queries`, consulta 4)

## Método
**Colaborativo:** pessoas que ouviram ao menos uma música em comum com o usuário-alvo contribuem com candidatas. A pontuação é o número de usuários distintos que ouviram a candidata e têm histórico em comum; a consulta retorna apenas recomendações ainda não ouvidas. **Por gênero:** recomenda faixas de gêneros já ouvidos, com ordenação pela frequência do gênero no histórico. Estes são baselines simples, não um modelo treinado.

## Limitações e evolução
- Dados pequenos e sintéticos, sem validade estatística; não representam usuários reais.
- `OUVIU` significa interação registrada, não preferência inequívoca. A nota está disponível para futuros filtros.
- Não há medição de precisão/recall, temporalidade ou cold start nesta versão.
- Evolução: Node Similarity, comunidades, pesos por nota, avaliação offline e API.

## Troubleshooting
| Sintoma | Diagnóstico e solução |
|---|---|
| `Couldn't load the external resource` | Verifique se o CSV está no diretório `import` do **servidor**, e não apenas no seu computador. |
| `file URL access is not allowed` | Confira a configuração de importação local do Neo4j; em Aura, use HTTPS. |
| Nenhuma recomendação | Confirme a existência de `u1` e dos relacionamentos `OUVIU`; rode a validação. |
| Resultados duplicados | Confira se as restrições foram criadas antes da carga e se as relações foram criadas com `MERGE`. |

## Evidências de execução
Inclua capturas reais do Neo4j Browser e do modelo visual seguindo [docs/evidencias.md](docs/evidencias.md). **Não declare como executado o que ainda não testou.**

## Referências
- [Neo4j Graph Examples](https://github.com/neo4j-graph-examples/)
- [Arrows](https://arrows.app/)
- Curso DIO: Criando um Algoritmo de Recomendação de Músicas com Base em Grafos.

## Autoria e licença
Projeto educacional. Dados de demonstração inteiramente sintéticos. Licença MIT (ver `LICENSE`).
