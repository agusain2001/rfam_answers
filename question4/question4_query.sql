-- Question 4: Pagination query for family names and their longest DNA sequence lengths
-- Page 9 with 15 results per page (OFFSET = (9-1) * 15 = 120)

SELECT 
    f.rfam_acc AS family_accession_id,
    f.rfam_id AS family_name,
    MAX(r.length) AS max_length
FROM family f
JOIN full_region fr ON f.rfam_acc = fr.rfam_acc
JOIN rfamseq r ON fr.rfamseq_acc = r.rfamseq_acc
GROUP BY f.rfam_acc, f.rfam_id
HAVING max_length > 1000000
ORDER BY max_length DESC
LIMIT 15 OFFSET 120;

