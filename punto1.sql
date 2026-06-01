SELECT
  `parental level of education`,
  `test preparation course`,
  ROUND(AVG((`math score` + `reading score` + `writing score`) / 3), 2) AS promedio_general,
  COUNT(*) AS cantidad_estudiantes
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY `parental level of education`, `test preparation course`
ORDER BY `parental level of education`, `test preparation course`