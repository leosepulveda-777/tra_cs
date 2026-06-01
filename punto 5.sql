SELECT
  ROUND(COUNTIF((`math score` + `reading score` + `writing score`) / 3 < 60) * 100.0 / COUNT(*), 2) AS pct_riesgo_global,
  COUNT(*) AS total
FROM `taller-datos-498022.estudiantes.rendimiento`