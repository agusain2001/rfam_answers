## Question 4: Pagination query for family names and their longest DNA sequence lengths

To get the 9th page with 15 results per page, we need to use OFFSET 120 (calculated as (9-1) * 15 = 120).

```sql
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
```

This query:
1. Joins the `family`, `full_region`, and `rfamseq` tables
2. Groups by family accession ID and family name
3. Filters for families with DNA sequence lengths > 1,000,000
4. Orders by maximum length in descending order
5. Returns the 9th page (15 results starting from offset 120)

