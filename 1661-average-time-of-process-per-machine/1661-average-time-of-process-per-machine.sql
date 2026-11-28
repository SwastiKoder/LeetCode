# Write your MySQL query statement below
SELECT s.machine_id, ROUND((SUM(e.timestamp - s.timestamp)/COUNT(s.process_id)), 3) AS processing_time
FROM Activity AS s
JOIN Activity AS e
ON s.machine_id = e.machine_id
AND s.process_id = e.process_id
AND s.activity_type = 'start'
AND e.activity_type = 'end'
GROUP BY s.machine_id 