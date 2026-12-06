// Why does this person hear about this signal? The path from the signal,
// through the assumption it hits, to each live decision that rests on it
// and that the person decided, owns or holds a stake in.
MATCH (s:Signal)-[:BREAKS|WEAKENS]->(a:Assumption {name: $assumption})<-[r:RESTS_ON]-(d:Decision {status: 'live'})-[:STEERS]->(p:Project)
MATCH (who:Person {name: $person})
  WHERE (p)-[:OWNED_BY|STAKEHOLDER]->(who) OR (d)-[:DECIDED_BY]->(who)
RETURN s.title AS signal, a.name AS assumption, coalesce(r.weight, 'supporting') AS weight,
       d.title AS decision, collect(DISTINCT p.name) AS projects
ORDER BY weight, decision;
