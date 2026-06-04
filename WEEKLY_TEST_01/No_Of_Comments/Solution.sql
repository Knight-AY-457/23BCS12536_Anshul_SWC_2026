CREATE TABLE Submissions (
    sub_id INT,
    parent_id INT
);

INSERT INTO Submissions (sub_id, parent_id) VALUES 
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);

SELECT TB_1.sub_id as post_id,COUNT(TB_2.sub_id) as number_of_comments
FROM
(SELECT
DISTINCT(sub_id) FROM
Submissions
WHERE parent_id ISNULL) AS TB_1
LEFT JOIN
(SELECT sub_id,parent_id FROM
Submissions WHERE parent_id IS NOT NULL
GROUP BY sub_id,parent_id) as TB_2
ON TB_1.sub_id=TB_2.parent_id
GROUP BY TB_1.sub_id;





