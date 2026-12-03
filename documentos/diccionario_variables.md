# Diccionario de variables

Este documento describe las variables de la base de datos de casos de dengue en Perú durante el periodo 2021–2023.

| Variable | Descripción | Tipo de dato |
|---|---|---|
| index | Número de orden del registro. | Entero |
| departamento | Departamento donde se notificó el caso. | Categórico |
| provincia | Provincia donde se notificó el caso. | Categórico |
| distrito | Distrito donde se notificó el caso. | Categórico |
| enfermedad | Clasificación o descripción del dengue. | Categórico |
| ano | Año de notificación. | Entero |
| semana | Semana epidemiológica del registro. | Entero |
| diagnostic | Código de diagnóstico CIE-10. | Categórico |
| tipo_dx | Tipo de diagnóstico registrado (C o P). | Categórico |
| diresa | Código de la Dirección Regional de Salud. | Categórico |
| ubigeo | Código geográfico del distrito. | Texto/código |
| edad | Edad registrada originalmente. | Numérico |
| tipo_edad | Unidad de edad registrada. | Categórico |
| sexo | Sexo registrado (M o F). | Categórico |
| edad_anios | Edad expresada en años. | Numérico |
| posible_duplicado_exacto | Indica si el registro forma parte de un grupo de filas exactamente iguales. | Booleano |
| edad_anios_limpia | Edad en años revisada. | Numérico |
| observacion_calidad | Nota sobre posibles problemas detectados en el registro. | Texto |

**Nota:** Los códigos de las variables deben interpretarse según el diccionario de la fuente original.
