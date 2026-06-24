### total claim amount
  
SELECT c.customer_id, c.customer_name,
  SUM(cl.claim_amount) AS total_claim_amount
FROM Customers c
JOIN Policies p
ON c.customer_id = p.customer_id
JOIN Claims cl
ON p.policy_id = cl.policy_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_claim_amount DESC;
