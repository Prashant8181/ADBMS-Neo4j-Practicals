// ADBMS Practical 2: University Course Management System
// Run the CREATE section once in your Neo4j database.

// --------------------------------------------------
// 1. CREATE NODES AND RELATIONSHIPS
// --------------------------------------------------

CREATE
  (arun:Student {name: 'Arun', age: 20}),
  (bala:Student {name: 'Bala', age: 21}),
  (cse:Course {name: 'CSE'}),
  (it:Course {name: 'IT'}),
  (smith:Professor {name: 'Dr. Smith'}),
  (arun)-[:ENROLLED_IN]->(cse),
  (bala)-[:ENROLLED_IN]->(it),
  (smith)-[:TEACHES]->(cse),
  (smith)-[:TEACHES]->(it);

// --------------------------------------------------
// 2. ASSIGNMENT QUERIES
// --------------------------------------------------

// Q1. Find all students and the courses they are enrolled in
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)
RETURN s.name, c.name;

// Q2. Find courses taught by Dr. Smith
MATCH (:Professor {name: 'Dr. Smith'})-[:TEACHES]->(c:Course)
RETURN c.name;

// Q3. Find students enrolled in a course taught by Dr. Smith
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(:Professor {name: 'Dr. Smith'})
RETURN s.name;

// Q4. Find which course Bala enrolled in
MATCH (:Student {name: 'Bala'})-[:ENROLLED_IN]->(c:Course)
RETURN c.name;

// Q5. Find all students enrolled in CSE
MATCH (s:Student)-[:ENROLLED_IN]->(:Course {name: 'CSE'})
RETURN s.name;

// Q6. Find all students enrolled in IT
MATCH (s:Student)-[:ENROLLED_IN]->(:Course {name: 'IT'})
RETURN s.name;

// Q7. Find the professor teaching Arun's course
MATCH (:Student {name: 'Arun'})-[:ENROLLED_IN]->(c:Course)<-[:TEACHES]-(p:Professor)
RETURN p.name;

// Q8. Show complete University Management System details
// This UNION shows both relationship types in one graph result.
MATCH (s:Student)-[r:ENROLLED_IN]->(c:Course)
RETURN s AS firstNode, r AS relationship, c AS secondNode
UNION
MATCH (p:Professor)-[r:TEACHES]->(c:Course)
RETURN p AS firstNode, r AS relationship, c AS secondNode;

// Alternative complete graph query (without UNION)
MATCH (n)
WHERE n:Student OR n:Course OR n:Professor
OPTIONAL MATCH (n)-[r]->(m)
WHERE m:Student OR m:Course OR m:Professor
RETURN n, r, m;

// Q9. List all students
MATCH (s:Student)
RETURN s;

// Q10. Clear all data created in the current database
// WARNING: This deletes ALL nodes and relationships in the selected database.
// It does not drop the Neo4j database itself.
MATCH (n)
DETACH DELETE n;
