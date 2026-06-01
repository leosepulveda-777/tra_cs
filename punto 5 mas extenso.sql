SELECT 'lunch' AS variable, lunch AS categoria,
  ROUND(COUNTIF((`math score` + `reading score` + `writing score`) / 3 < 60) * 100.0 / COUNT(*), 2) AS pct_riesgo
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY lunch

UNION ALL

SELECT 'gender', gender,
  ROUND(COUNTIF((`math score` + `reading score` + `writing score`) / 3 < 60) * 100.0 / COUNT(*), 2)
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY gender

UNION ALL

SELECT 'test_prep', `test preparation course`,
  ROUND(COUNTIF((`math score` + `reading score` + `writing score`) / 3 < 60) * 100.0 / COUNT(*), 2)
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY `test preparation course`

UNION ALL

SELECT 'parental_edu', `parental level of education`,
  ROUND(COUNTIF((`math score` + `reading score` + `writing score`) / 3 < 60) * 100.0 / COUNT(*), 2)
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY `parental level of education`

ORDER BY variable, pct_riesgo DESC