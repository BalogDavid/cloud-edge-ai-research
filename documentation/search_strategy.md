# Scopus search strategy

## Database and execution date

- **Database:** Scopus
- **Interface:** Scopus Advanced Search
- **Search date:** 21 October 2026
- **Search field:** `TITLE-ABS-KEY` (publication title, abstract, and keywords)
- **Language:** English
- **Document types:** article (`ar`), conference paper (`cp`), and book chapter (`ch`)
- **Publication years:** 2019–2025, expressed in Scopus as `PUBYEAR > 2018 AND PUBYEAR < 2026`.

## Broad search

Purpose: capture a broad landscape of edge-related AI and image classification/computer-vision publications.

```sql
TITLE-ABS-KEY (
  ( "edge AI" OR "edge inference" OR "cloud-edge" OR "edge-cloud" )
  AND
  ( "image classification" OR "image recognition" OR "computer vision" )
)
AND PUBYEAR > 2018
AND PUBYEAR < 2026
AND ( DOCTYPE ( ar ) OR DOCTYPE ( cp ) OR DOCTYPE ( ch ) )
AND LANGUAGE ( english )
```

## Focused search

Purpose: retrieve a more specific set combining edge-related concepts, cloud computing, image classification/recognition, and real-time performance terms.

```sql
TITLE-ABS-KEY (
  ( "edge AI" OR "edge inference" OR "edge computing" OR "edge-cloud" OR "cloud-edge" )
  AND
  ( "cloud computing" OR "cloud inference" OR "cloud-based" )
  AND
  ( "image classification" OR "image recognition" )
  AND
  ( "real-time" OR latency OR "inference time" OR "response time" )
)
AND PUBYEAR > 2018
AND PUBYEAR < 2026
AND ( DOCTYPE ( ar ) OR DOCTYPE ( cp ) OR DOCTYPE ( ch ) )
AND LANGUAGE ( english )
```

## Search results and analysis files

| Search | Original result count recorded in the search documentation | Curated CSV records used in the R analysis |
|---|---:|---:|
| Broad | 762 | 760 |
| Focused | 46 | 45 |

The original result counts and the curated working-dataset counts describe different workflow stages. The project materials available for this documentation do not provide a complete record-level reconciliation of the differences. No particular cause is assigned to the count differences without that reconciliation.

## Relationship between the searches

The focused query is not necessarily a strict subset of the broad query. The focused query includes `edge computing` and additional cloud and real-time requirements, while the broad query uses a different set of edge and computer-vision terms. The two searches should therefore be described as complementary search strategies, not as a mathematically nested query pair.

## Reproduction notes

To reproduce the searches, run the query text above in Scopus Advanced Search and apply the stated date-independent filters exactly as written. Record the displayed result count and retrieval date at the time of a new search; Scopus indexing and citation metadata may change over time. Export full records and cited references where permitted by the institution's access and Scopus terms.
