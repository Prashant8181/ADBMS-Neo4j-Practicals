# ADBMS Neo4j Practicals

This repository contains two practical assignments using Neo4j Cypher.

## Files

- `Practical-01-Library-Management/library_management.cypher`
- `Practical-02-University-Management/university_management.cypher`

## How to use

1. Open the relevant `.cypher` file in VS Code or another text editor.
2. Copy and run the CREATE section once in Neo4j Browser.
3. Run each assignment query separately.
4. The complete-system queries display the nodes and relationships for that practical.

## Important

- Run each CREATE section only once unless you first clear the existing data.
- Both practicals can be stored in the same Neo4j database because they use different labels.
- The final `DETACH DELETE` query clears all nodes and relationships in the selected database. It does **not** drop the database itself. Use it carefully.
