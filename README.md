# Análisis estadístico de los casos de dengue en el Perú (2021–2023)

## Descripción del proyecto

Este proyecto tiene como finalidad analizar los registros de dengue en el Perú durante el periodo 2021–2023, utilizando herramientas estadísticas para organizar, describir e interpretar la información.

Se estudia la distribución de los registros según año, departamento, sexo, edad y tipo de dengue, así como su evolución semanal.

## Objetivo general

Analizar estadísticamente los registros de dengue en el Perú durante el periodo 2021–2023 para identificar sus principales características y patrones de distribución.

## Objetivos específicos

- Describir los registros de dengue por año.
- Identificar los departamentos con mayor cantidad de registros.
- Analizar la distribución según sexo y edad.
- Examinar los registros según el tipo de dengue.
- Evaluar la asociación entre sexo y tipo de dengue mediante la prueba chi-cuadrado.
- Analizar la evolución semanal de los registros.
- Revisar la calidad de los datos utilizados.

## Metodología

Se realizó un análisis cuantitativo, descriptivo y retrospectivo utilizando una base de datos de registros de dengue del Perú correspondiente a los años 2021–2023.

El procesamiento y análisis se desarrolló en RStudio, empleando estadística descriptiva, tablas de frecuencia, gráficos y una prueba de chi-cuadrado.

## Estructura del repositorio

- `datos/`: base de datos utilizada.
- `documentos/`: planteamiento del problema, metodología y diccionario de variables.
- `graficos/`: representaciones visuales del análisis.
- `resultados/`: tablas y resúmenes obtenidos.
- `scripts/`: código utilizado para el análisis estadístico.

## Consideraciones sobre la calidad de los datos

La base contiene 364,648 registros. Se identificaron 132,870 registros marcados como posibles duplicados exactos, 1 registro con edad inválida o fuera del rango plausible y 23 registros sin información de DIRESA.

Los posibles duplicados están marcados para su revisión y no deben interpretarse automáticamente como registros incorrectos.

## Herramientas utilizadas

- R
- RStudio
- GitHub
- tidyverse
- readr
- janitor
- ggplot2

## Integrantes del Grupo 8

- Ochoa Quispe, Fatira Khristal
- Hilario Pino, Angely Traci
- Sanchez Ramirez, Kevin Luis
