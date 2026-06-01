SELECT
  `parental level of education`,
  lunch,
  ROUND(AVG(`math score`), 2) AS promedio_math,
  ROUND(AVG(`reading score`), 2) AS promedio_reading,
  ROUND(AVG(`writing score`), 2) AS promedio_writing,
  ROUND(AVG((`math score` + `reading score` + `writing score`) / 3), 2) AS promedio_general
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY `parental level of education`, lunch
ORDER BY `parental level of education`, lunch