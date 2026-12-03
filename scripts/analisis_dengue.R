
# ==========================================
# PROYECTO: ANALISIS DE CASOS DE DENGUE
# PERU, PERIODO 2021-2023
# ==========================================

# Instalar paquetes (solo es necesario una vez)
install.packages("tidyverse")
install.packages("readr")
install.packages("janitor")
install.packages("ggplot2")

# Cargar paquetes
library(tidyverse)
library(readr)
library(janitor)
library(ggplot2)


# ==========================================
# CARGAR BASE DE DATOS DE DENGUE
# ==========================================

# Seleccionar el archivo CSV desde la computadora
archivo <- file.choose()

# Leer la base de datos
dengue <- read_csv(archivo)

# Revisar las primeras filas
head(dengue)

# Verificar dimensiones de la base
dim(dengue)

# Revisar nombres de las columnas
names(dengue)

archivo <- file.choose()
dengue <- read_csv(archivo)

# Revisar las primeras filas
head(dengue)

# Revisar las dimensiones
dim(dengue)

# Revisar los nombres de las variables
names(dengue)

# Resumen estadístico
summary(dengue)



# ==========================================
# CANTIDAD DE REGISTROS POR AÑO
# ==========================================

casos_anuales <- dengue %>%
  count(ano, name = "total_casos") %>%
  arrange(ano)

# Mostrar resultados
print(casos_anuales)

# Crear gráfico de barras
ggplot(casos_anuales, aes(x = factor(ano), y = total_casos)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Casos de dengue en Perú (2021-2023)",
    x = "Año",
    y = "Cantidad de registros"
  ) +
  theme_minimal()



# ==========================================
# CASOS DE DENGUE POR DEPARTAMENTO
# ==========================================

casos_departamento <- dengue %>%
  count(departamento, name = "total_casos", sort = TRUE)

# Mostrar los 10 departamentos con más registros
top_departamentos <- head(casos_departamento, 10)

print(top_departamentos)

# Crear gráfico
ggplot(top_departamentos,
       aes(x = reorder(departamento, total_casos),
           y = total_casos)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "10 departamentos con más casos de dengue",
    x = "Departamento",
    y = "Cantidad de registros"
  ) +
  theme_minimal()

# ==========================================
# DISTRIBUCION DE CASOS SEGUN SEXO
# ==========================================

casos_sexo <- dengue %>%
  count(sexo, name = "total_casos")

print(casos_sexo)

# Grafico de barras
ggplot(casos_sexo, aes(x = sexo, y = total_casos)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Registros de dengue según sexo",
    x = "Sexo",
    y = "Cantidad de registros"
  ) +
  theme_minimal()


# ==========================================
# DISTRIBUCION DE CASOS SEGUN EDAD
# ==========================================

# Resumen de las edades
summary(dengue$edad_anios_limpia)

# Histograma de edades
ggplot(dengue, aes(x = edad_anios_limpia)) +
  geom_histogram(
    binwidth = 5,
    fill = "steelblue",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Distribución de casos de dengue según edad",
    x = "Edad en años",
    y = "Cantidad de registros"
  ) +
  theme_minimal()



# ==========================================
# CASOS SEGUN TIPO DE DENGUE
# ==========================================

casos_enfermedad <- dengue %>%
  count(enfermedad, name = "total_casos") %>%
  mutate(
    porcentaje = round(
      total_casos / sum(total_casos) * 100, 2
    )
  ) %>%
  arrange(desc(total_casos))

# Mostrar tabla
print(casos_enfermedad)

# Crear grafico
ggplot(casos_enfermedad,
       aes(x = reorder(enfermedad, total_casos),
           y = total_casos)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Registros según tipo de dengue",
    x = "Tipo de enfermedad",
    y = "Cantidad de registros"
  ) +
  theme_minimal()





# ==========================================
# TABLA DE FRECUENCIAS Y PORCENTAJES
# ==========================================

tabla_frecuencias <- dengue %>%
  count(ano, enfermedad, name = "frecuencia") %>%
  group_by(ano) %>%
  mutate(
    porcentaje = round(
      frecuencia / sum(frecuencia) * 100, 2
    )
  ) %>%
  ungroup()

# Mostrar tabla
print(tabla_frecuencias)




# ==========================================
# TABLA DE CONTINGENCIA: SEXO Y ENFERMEDAD
# ==========================================

tabla_sexo_enfermedad <- dengue %>%
  count(sexo, enfermedad, name = "frecuencia") %>%
  tidyr::pivot_wider(
    names_from = enfermedad,
    values_from = frecuencia,
    values_fill = 0
  )

# Mostrar tabla
print(tabla_sexo_enfermedad)

# Tabla de porcentajes por sexo
tabla_porcentajes <- dengue %>%
  count(sexo, enfermedad) %>%
  group_by(sexo) %>%
  mutate(
    porcentaje = round(n / sum(n) * 100, 2)
  ) %>%
  ungroup()

print(tabla_porcentajes)





# ==========================================
# PRUEBA CHI-CUADRADO
# SEXO Y TIPO DE DENGUE
# ==========================================

# Eliminar registros sin sexo o enfermedad
datos_prueba <- dengue %>%
  filter(!is.na(sexo), !is.na(enfermedad))

# Crear tabla de contingencia
tabla_chi <- table(
  datos_prueba$sexo,
  datos_prueba$enfermedad
)

# Mostrar tabla
print(tabla_chi)

# Aplicar prueba chi-cuadrado
prueba_chi <- chisq.test(tabla_chi)

# Mostrar resultados
print(prueba_chi)

# Revisar frecuencias esperadas
print(prueba_chi$expected)




# Resultado de la prueba chi-cuadrado

prueba_chi$statistic
prueba_chi$parameter
prueba_chi$p.value

# RESULTADOS DE LA PRUEBA CHI-CUADRADO

cat("RESULTADOS DE LA PRUEBA CHI-CUADRADO\n")
cat("====================================\n")

print(prueba_chi)



# ==========================================
# EVOLUCION SEMANAL DE CASOS DE DENGUE
# ==========================================

casos_semanales <- dengue %>%
  count(ano, semana, name = "total_casos") %>%
  arrange(ano, semana)

# Mostrar tabla
print(casos_semanales)

# Crear grafico de lineas
ggplot(casos_semanales,
       aes(x = semana,
           y = total_casos,
           color = factor(ano),
           group = ano)) +
  geom_line(linewidth = 1) +
  geom_point() +
  labs(
    title = "Evolución semanal de los casos de dengue",
    x = "Semana epidemiológica",
    y = "Cantidad de registros",
    color = "Año"
  ) +
  theme_minimal()



# ==========================================
# REVISION DE CALIDAD DE LOS DATOS
# ==========================================

# 1. Revisar datos faltantes por variable
datos_faltantes <- colSums(is.na(dengue))
print(datos_faltantes)

# 2. Contar registros marcados como posibles duplicados
total_duplicados <- sum(
  dengue$posible_duplicado_exacto,
  na.rm = TRUE
)

cat("Registros marcados como posibles duplicados:",
    total_duplicados, "\n")

# 3. Revisar edades sin valor válido
total_edades_invalidas <- sum(
  is.na(dengue$edad_anios_limpia)
)

cat("Edades faltantes o no válidas:",
    total_edades_invalidas, "\n")

# 4. Revisar registros sin DIRESA
total_sin_diresa <- sum(is.na(dengue$diresa))

cat("Registros sin DIRESA:",
    total_sin_diresa, "\n")

# 5. Resumen de observaciones de calidad
print(count(dengue, observacion_calidad))


datos_faltantes
total_duplicados
total_edades_invalidas
total_sin_diresa



# ==========================================
# RESUMEN DE CALIDAD DE LOS DATOS
# ==========================================

resumen_calidad <- data.frame(
  Indicador = c(
    "Total de registros",
    "Posibles duplicados exactos",
    "Edades faltantes o invalidas",
    "Registros sin DIRESA"
  ),
  Cantidad = c(
    nrow(dengue),
    total_duplicados,
    total_edades_invalidas,
    total_sin_diresa
  )
)

print(resumen_calidad)

# Guardar tabla en formato CSV
write.csv(
  resumen_calidad,
  "resumen_calidad_dengue.csv",
  row.names = FALSE
)




# ==========================================
# CONCLUSIONES DEL ANALISIS
# ==========================================

cat("CONCLUSIONES DEL ANALISIS DE DENGUE EN EL PERU (2021-2023)\n")

cat("1. La base de datos contiene", nrow(dengue),
    "registros de dengue correspondientes al periodo 2021-2023.\n")

cat("2. Se identificaron", total_duplicados,
    "registros marcados como posibles duplicados exactos. Estos deben verificarse antes de eliminarlos.\n")

cat("3. Se encontró", total_edades_invalidas,
    "registro con edad faltante o no válida.\n")

cat("4. Se identificaron", total_sin_diresa,
    "registros sin información de DIRESA.\n")

cat("5. La prueba chi-cuadrado mostró una asociación estadísticamente significativa entre el sexo y la clasificación registrada de la enfermedad (p < 0.001). Esto no demuestra causalidad.\n")

# Ver la carpeta donde estamos trabajando
getwd()

# Ver los archivos guardados en esa carpeta
list.files()

file.choose()



list.files(
  "C:/Users/Admin/Downloads",
  pattern = "analisis_dengue.R",
  recursive = TRUE,
  full.names = TRUE
)


list.files(
  c("C:/Users/Admin/Documents",
    "C:/Users/Admin/Desktop",
    "C:/Users/Admin/OneDrive/Documentos"),
  pattern = "analisis_dengue",
  recursive = TRUE,
  full.names = TRUE
)