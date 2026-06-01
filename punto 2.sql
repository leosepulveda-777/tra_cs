SELECT
  `test preparation course`,
  ROUND(APPROX_QUANTILES((`math score` + `reading score` + `writing score`) / 3, 100)[OFFSET(10)], 2) AS p10,
  ROUND(APPROX_QUANTILES((`math score` + `reading score` + `writing score`) / 3, 100)[OFFSET(25)], 2) AS p25,
  ROUND(APPROX_QUANTILES((`math score` + `reading score` + `writing score`) / 3, 100)[OFFSET(50)], 2) AS p50,
  ROUND(APPROX_QUANTILES((`math score` + `reading score` + `writing score`) / 3, 100)[OFFSET(75)], 2) AS p75,
  ROUND(APPROX_QUANTILES((`math score` + `reading score` + `writing score`) / 3, 100)[OFFSET(90)], 2) AS p90,
  ROUND(STDDEV((`math score` + `reading score` + `writing score`) / 3), 2) AS desviacion_std
FROM `taller-datos-498022.estudiantes.rendimiento`
GROUP BY `test preparation course`