# Análisis del Ecosistema Pharma y Biotech con MySQL

## Descripción del proyecto

Este proyecto consiste en el análisis de un conjunto de datos del sector **pharma y biotech** utilizando **MySQL**. El objetivo fue integrar información proveniente de distintas tablas relacionadas con **ensayos clínicos, aprobaciones de medicamentos, financiamiento biotech, carga de enfermedad y resultados financieros de compañías farmacéuticas**, con el fin de responder preguntas de negocio mediante consultas SQL.

El proyecto está orientado a fortalecer habilidades de **SQL, modelado relacional, análisis exploratorio y generación de insights de negocio**, simulando un escenario de análisis en la industria de la salud y biotecnología.

---

## Objetivo del análisis

El propósito de este proyecto fue explorar preguntas relevantes para la industria farmacéutica y biotecnológica, por ejemplo:

* ¿Qué compañías generan mayores ingresos y cuánto invierten en I+D?
* ¿Qué áreas terapéuticas presentan mejores tasas de éxito clínico?
* ¿Cuáles son las compañías con mayor número de aprobaciones de medicamentos?
* ¿Qué tipos de financiamiento biotech concentran más capital?
* ¿Qué sponsors muestran un pipeline clínico más sólido?
* ¿Qué compañías convierten mejor su inversión en I+D en aprobaciones?
* ¿Qué áreas terapéuticas parecen tener mayor potencial comercial?

---

## Tablas del proyecto

### 1) `pharma_companies_financials`

Contiene información financiera de compañías farmacéuticas.

**Variables principales:**

* `financial_id`: identificador del registro financiero
* `year`: año
* `company_name`: nombre de la compañía
* `ticker`: ticker bursátil
* `country_iso3`: país
* `segment`: segmento de negocio
* `revenue_usd_bn`: ingresos en miles de millones de USD
* `operating_margin_pct`: margen operativo
* `operating_income_usd_bn`: ingreso operativo
* `rd_spend_usd_bn`: gasto en investigación y desarrollo
* `pipeline_size_est`: tamaño estimado del pipeline

---

### 2) `clinical_trials`

Contiene información sobre ensayos clínicos.

**Variables principales:**

* `trial_id`: identificador del ensayo
* `completion_date`: fecha de finalización
* `year`: año
* `sponsor`: sponsor del ensayo
* `therapy_area`: área terapéutica
* `phase`: fase clínica
* `enrollment_n`: número de pacientes
* `duration_months`: duración del ensayo
* `outcome`: resultado del ensayo
* `is_success`: indicador de éxito
* `is_failure`: indicador de fracaso
* `estimated_stock_impact_pct`: impacto bursátil estimado

---

### 3) `drug_approvals`

Contiene información sobre aprobaciones de medicamentos.

**Variables principales:**

* `approval_id`: identificador de la aprobación
* `approval_date`: fecha de aprobación
* `year`: año
* `drug_name`: nombre del medicamento
* `sponsor_company`: compañía patrocinadora
* `drug_type`: tipo de medicamento
* `therapy_area`: área terapéutica
* `peak_sales_usd_bn_est`: ventas máximas estimadas
* `is_blockbuster`: indicador de blockbuster
* `is_mega_blockbuster`: indicador de mega blockbuster
* `description`: descripción
* `is_real_headline`: indicador de headline real

---

### 4) `biotech_funding`

Contiene información sobre rondas de financiamiento, adquisiciones e inversiones en biotech.

**Variables principales:**

* `deal_id`: identificador del deal
* `date`: fecha
* `year`: año
* `deal_type`: tipo de operación
* `acquirer_or_investors`: comprador o inversionistas
* `target_or_company`: empresa objetivo
* `value_usd_bn`: valor del deal en miles de millones de USD
* `description`: descripción
* `is_megadeal`: indicador de megadeal
* `is_real_headline`: indicador de headline real

---

### 5) `disease_burden`

Contiene información sobre carga de enfermedad por región.

**Variables principales:**

* `burden_id`: identificador del registro
* `year`: año
* `region`: región
* `disease`: enfermedad
* `dalys_millions`: DALYs en millones
* `global_dalys_millions`: DALYs globales en millones

---

## Herramientas utilizadas

* **MySQL**
* **SQL**
* **Archivos CSV**
* **GitHub** para documentación y portafolio

---

## Habilidades SQL aplicadas

Durante el desarrollo del proyecto se trabajó con:

* `CREATE DATABASE`
* `CREATE TABLE`
* `SELECT`
* `WHERE`
* `ORDER BY`
* `GROUP BY`
* funciones agregadas: `AVG()`, `SUM()`, `COUNT()`, `MAX()`, `MIN()`
* `LEFT JOIN`
* `HAVING`
* `CASE WHEN`
* `ROUND()`
* `DISTINCT`
* `NULLIF()`
* consultas orientadas a negocio y análisis de desempeño

---

## Consultas desarrolladas

### Análisis financiero

* ingresos por compañía año a año
* top compañías por revenue promedio
* inversión promedio en I+D por compañía
* clasificación de compañías según nivel de gasto en I+D
* eficiencia de I+D: aprobaciones por cada billón invertido

### Análisis de ensayos clínicos

* ensayos por fase
* tasa de éxito por área terapéutica
* impacto bursátil promedio según resultado
* ranking de sponsors por pipeline, éxito clínico y aprobaciones

### Análisis de aprobaciones de medicamentos

* aprobaciones por año
* medicamentos blockbuster por área terapéutica
* top medicamentos con mayor venta estimada

### Análisis de financiamiento biotech

* financiamiento total y promedio por tipo de deal
* megadeals por año

### Análisis de carga de enfermedad

* carga de enfermedad promedio por región y enfermedad

### Análisis integrados entre tablas

* relación entre ensayos clínicos y aprobaciones por área terapéutica
* compañías con ensayos y aprobaciones
* áreas terapéuticas con mayor potencial combinando aprobaciones, blockbuster e impacto bursátil

---

## Preguntas de negocio abordadas

### 1. ¿Qué compañías generan mayores ingresos y cuánto invierten en I+D?

Se analizaron los ingresos y el gasto en investigación y desarrollo por compañía y por año, identificando las empresas con mayor revenue promedio.

### 2. ¿Qué áreas terapéuticas tienen mejores tasas de éxito clínico?

Se calculó la tasa de éxito de los ensayos clínicos agrupando por área terapéutica.

### 3. ¿Qué sponsors parecen tener el pipeline clínico más sólido?

Se construyó un ranking combinando:

* cantidad de ensayos
* tasa de éxito clínico
* número de aprobaciones de medicamentos

### 4. ¿Qué áreas terapéuticas parecen tener mayor potencial?

Se integraron aprobaciones, blockbusters, ventas estimadas e impacto bursátil promedio para evaluar el atractivo de cada área terapéutica.

### 5. ¿Qué compañías convierten mejor su inversión en I+D en aprobaciones?

Se construyó una métrica de eficiencia de I+D basada en:

* gasto promedio en I+D
* número de aprobaciones obtenidas
* aprobaciones por billón de USD invertido

### 6. ¿Qué tipos de deals concentran mayor capital en biotech?

Se analizó el financiamiento total y promedio por tipo de operación, así como la evolución de los megadeals por año.

---

## Ejemplos de análisis incluidos

### 1) Top 3 compañías por revenue promedio

Identificación de las empresas con mayores ingresos promedio dentro del dataset.

### 2) Tasa de éxito por área terapéutica

Cálculo del porcentaje de ensayos exitosos sobre el total de ensayos por área.

### 3) Top 10 medicamentos con mayor venta estimada

Ranking de medicamentos según su potencial comercial.

### 4) Relación entre ensayos y aprobaciones por área terapéutica

Cruce entre `clinical_trials` y `drug_approvals` para analizar qué áreas muestran más actividad clínica y más aprobaciones.

### 5) Ranking de sponsors por pipeline + aprobaciones + éxito clínico

Análisis combinado para identificar compañías con mejor posicionamiento clínico y regulatorio.

### 6) Eficiencia de I+D

Evaluación de qué compañías convierten mejor el gasto en investigación en resultados tangibles.

---

## Ejemplo de consulta SQL

```sql
SELECT 
    ct.sponsor AS company,
    COUNT(DISTINCT ct.trial_id) AS total_trials,
    SUM(ct.is_success) AS successful_trials,
    ROUND(SUM(ct.is_success) / COUNT(DISTINCT ct.trial_id) * 100, 2) AS success_rate_pct,
    COUNT(DISTINCT da.approval_id) AS total_approvals
FROM clinical_trials ct
LEFT JOIN drug_approvals da
    ON ct.sponsor = da.sponsor_company
GROUP BY ct.sponsor
HAVING COUNT(DISTINCT ct.trial_id) >= 3
ORDER BY total_approvals DESC, success_rate_pct DESC;
```

---

## Estructura del proyecto

```bash
pharma-biotech-sql-analysis/
│
├── biotech_funding.csv
├── clinical_trials.csv
├── disease_burden.csv
├── drug_approvals.csv
├── pharma_companies_financials.csv
├── pharma_project_queries.sql
└── README.md
```

---

## Principales aprendizajes

Este proyecto me permitió reforzar habilidades prácticas en SQL aplicadas a un entorno de análisis más complejo, integrando múltiples tablas y dimensiones de negocio. En particular, trabajé en:

* creación y estructuración de bases de datos relacionales en MySQL
* carga y organización de datasets de distintas fuentes
* análisis financiero de compañías farmacéuticas
* exploración de ensayos clínicos y aprobaciones de medicamentos
* evaluación de inversión en I+D y eficiencia del pipeline
* análisis de áreas terapéuticas con enfoque de negocio
* construcción de consultas con joins, agregaciones y lógica condicional

---

## Conclusión

Este proyecto muestra un flujo de trabajo de análisis en SQL aplicado a la industria **pharma y biotech**, integrando datos financieros, clínicos y comerciales para generar insights útiles sobre desempeño empresarial, éxito clínico, potencial terapéutico y eficiencia de inversión en I+D.

Forma parte de mi portafolio orientado a análisis de datos, reporting y business intelligence, utilizando herramientas como **Excel, Power BI, SQL y Python** para transformar datos en información útil para la toma de decisiones.
