// ADBMS Practical 1: Library Management
// Run the CREATE section once in your Neo4j database.

// --------------------------------------------------
// 1. CREATE NODES AND RELATIONSHIPS
// --------------------------------------------------

CREATE
  (emma:Member {name: 'Emma', joiningDate: date('2025-01-10')}),
  (jack:Member {name: 'Jack', joiningDate: date('2025-02-15')}),
  (sophie:Member {name: 'Sophie', joiningDate: date('2025-03-20')}),
  (david:Member {name: 'David', joiningDate: date('2025-04-10')}),
  (hp:Book {title: 'Harry Potter', genre: 'Fantasy'}),
  (lotr:Book {title: 'Lord of the Rings', genre: 'Fantasy'}),
  (hobbit:Book {title: 'The Hobbit', genre: 'Adventure'}),
  (emma)-[:BORROWED {date: date('2025-05-01')}]->(hp),
  (emma)-[:BORROWED {date: date('2025-05-05')}]->(hobbit),
  (jack)-[:BORROWED {date: date('2025-05-03')}]->(lotr),
  (sophie)-[:BORROWED {date: date('2025-05-07')}]->(hp);

// --------------------------------------------------
// 2. ASSIGNMENT QUERIES
// --------------------------------------------------

// Q1. Find all books borrowed by Emma
MATCH (:Member {name: 'Emma'})-[:BORROWED]->(b:Book)
RETURN b.title;

// Q2. Find members who have not borrowed any books
MATCH (m:Member)
WHERE NOT (m)-[:BORROWED]->()
RETURN m.name;

// Q3. Find books borrowed more than once
MATCH (:Member)-[:BORROWED]->(b:Book)
WITH b, count(*) AS total
WHERE total > 1
RETURN b.title, total;

// Q4. Find the most recent borrower for each book
MATCH (m:Member)-[r:BORROWED]->(b:Book)
WITH b, m, r
ORDER BY r.date DESC
WITH b, collect({member: m.name, borrowedOn: r.date})[0] AS latest
RETURN b.title, latest.member AS borrower, latest.borrowedOn AS borrowingDate;

// Q5. Find all members who borrowed Harry Potter
MATCH (m:Member)-[:BORROWED]->(:Book {title: 'Harry Potter'})
RETURN m.name;

// Q6. Find members who borrowed more than one book
MATCH (m:Member)-[:BORROWED]->(b:Book)
WITH m, count(b) AS total
WHERE total > 1
RETURN m.name, total;

// Q7. Find members who joined after a specific date
MATCH (m:Member)
WHERE m.joiningDate > date('2025-02-01')
RETURN m.name, m.joiningDate;

// Q8. Show the complete Library Management graph
MATCH (n:Member)
OPTIONAL MATCH (n)-[r:BORROWED]->(b:Book)
RETURN n, r, b;

// Alternative: show all library nodes and relationships
MATCH (n:Member)-[r:BORROWED]->(b:Book)
RETURN n, r, b
UNION
MATCH (b:Book)
WHERE NOT (b)<-[:BORROWED]-()
RETURN null AS n, null AS r, b;

// Q9. Clear all data created in the current database
// WARNING: This deletes ALL nodes and relationships in the selected database.
// It does not drop the Neo4j database itself.
MATCH (n)
DETACH DELETE n;
