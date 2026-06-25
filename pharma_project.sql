#Subir base de datos
CREATE DATABASE pharma_project;
USE pharma_project;

CREATE TABLE biotech_funding (
    deal_id VARCHAR(20) PRIMARY KEY,
    date DATE,
    year INT,
    deal_type VARCHAR(50),
    acquirer_or_investors VARCHAR(150),
    target_or_company VARCHAR(150),
    value_usd_bn DECIMAL(10,3),
    description TEXT,
    is_megadeal TINYINT,
    is_real_headline TINYINT
);

CREATE TABLE clinical_trials (
    trial_id VARCHAR(30) PRIMARY KEY,
    completion_date DATE,
    `year` INT,
    sponsor VARCHAR(100),
    therapy_area VARCHAR(100),
    `phase` VARCHAR(50),
    enrollment_n INT,
    duration_months INT,
    outcome VARCHAR(100),
    is_success TINYINT,
    is_failure TINYINT,
    estimated_stock_impact_pct DECIMAL(6,2)
);

CREATE TABLE disease_burden (
    burden_id INT AUTO_INCREMENT PRIMARY KEY,
    year INT,
    region VARCHAR(100),
    disease VARCHAR(150),
    dalys_millions DECIMAL(10,2),
    global_dalys_millions DECIMAL(10,2)
);

CREATE TABLE drug_approvals (
    approval_id VARCHAR(30) PRIMARY KEY,
    approval_date DATE,
    year INT,
    drug_name VARCHAR(150),
    sponsor_company VARCHAR(100),
    drug_type VARCHAR(50),
    therapy_area VARCHAR(100),
    peak_sales_usd_bn_est DECIMAL(10,2),
    is_blockbuster TINYINT,
    is_mega_blockbuster TINYINT,
    description TEXT,
    is_real_headline TINYINT
);

CREATE TABLE pharma_companies_financials (
    financial_id INT AUTO_INCREMENT PRIMARY KEY,
    year INT,
    company_name VARCHAR(150),
    ticker VARCHAR(20),
    country_iso3 VARCHAR(10),
    segment VARCHAR(100),
    revenue_usd_bn DECIMAL(10,2),
    operating_margin_pct DECIMAL(6,2),
    operating_income_usd_bn DECIMAL(10,2),
    rd_spend_usd_bn DECIMAL(10,2),
    pipeline_size_est INT
);


#Consultas

#Ingresos por compañía año por año
SELECT 
    company_name,
    year,
    revenue_usd_bn,
    rd_spend_usd_bn
FROM pharma_companies_financials
ORDER BY company_name, year;

# Top 3 compañías por revenue promedio
select
    company_name,
    ROUND(AVG(revenue_usd_bn),2) as avg_revenue_usd_bn
from pharma_companies_financials
group by company_name
order by avg_revenue_usd_bn desc
limit 3; 

#Inversión promedio en I+D por compañía
select
    company_name,
	AVG(rd_spend_usd_bn) AS avg_rd_spend
from pharma_companies_financials
group by company_name
order by avg_rd_spend desc;

#Ensayos físicos por fase
select
   phase,
   count(*) as total_trials
from clinical_trials
group by phase
order by total_trials desc;

#Tasa de éxito por área terapéutica
select
    therapy_area,
    count(*) as total_trials,
    sum(is_success) as successful_trials,
    round(sum(is_success) / count(*) * 100, 2) as success_rate_pct
from clinical_trials
group by therapy_area
order by success_rate_pct desc;

#Promedio de impacto bursatil por resultado
select
    outcome,
    round(AVG(estimated_stock_impact_pct), 2) as avg_stock_impact
from clinical_trials
group by outcome
order by avg_stock_impact desc;

#Aprovaciones de medicamentos por años
select
    year,
    count(*) as total_approvals
from drug_approvals
group by year
order by year;

#Medicamentos blockbuster por área terapeutica
select
    therapy_area,
    count(*) as total_drugs,
    sum(is_blockbuster) as blockbuster_drugs
from drug_approvals
group by therapy_area
order by blockbuster_drugs DESC;

#Top 10 medicamentos con mayor venta estimada
select
    drug_name,
	sponsor_company,
	therapy_area,
	peak_sales_usd_bn_est
from drug_approvals
order by peak_sales_usd_bn_est desc
limit 10;

#Financiamiento biotech por tipo de deal
select
    deal_type,
    count(*) as total_deals,
    round(sum(value_usd_bn),2) as total_value_usd_bn,
    round(avg(value_usd_bn),2) as avg_value_usd_bn
from biotech_funding
group by deal_type
order by total_value_usd_bn desc;

#Megadeals por año
select
    year,
    count(*) as total_deals,
    sum(is_megadeal) as megadeals
from biotech_funding
group by year
order by year;

#Carga de enfermedad por región
select
   region,
   disease,
   round(avg(dalys_millions),2) as avg_dalys
from disease_burden
group by region, disease
order by avg_dalys desc;

#Relación entre ensayos y aprobaciones por área terapéutica
select
   ct.therapy_area,
   count(distinct ct.trial_id) as total_trials,
   count(distinct da.approval_id) as total_approvals
from clinical_trials ct
left join drug_approvals da
	on ct.therapy_area = da.therapy_area
group by ct.therapy_area
order by total_trials desc;

#Compañias con ensayos y apobaciones
select
   ct.sponsor as company,
   count(distinct ct.trial_id) as total_trials,
   count(distinct da.approval_id) as total_approvals
from clinical_trials ct
left join drug_approvals da
    on ct.sponsor = da.sponsor_company
group by ct.sponsor
order by total_approvals desc;

#Clasificar compañías según gasto en I+D
select
    company_name,
    avg(rd_spend_usd_bn) as avg_rd_spend_usd_bn,
    case
        when avg(rd_spend_usd_bn) >= 10 then 'alto gasto en i+d'
        when avg(rd_spend_usd_bn) >= 5 then 'gasto medio en i+d'
        else 'bajo gasto en i+d'
    end as rd_category
from pharma_companies_financials
group by company_name
order by avg_rd_spend_usd_bn desc;

#Ranking de sponsors por pipeline + aprobaciones + éxito clínico
#Pregunta de negocio: ¿Qué compañías parecen tener un pipeline 
#más sólido si combinamos cantidad de ensayos, tasa de éxito y número de aprobaciones?
select
   ct.sponsor as company,
   count(distinct ct.trial_id) as total_trials,
   sum(ct.is_success) as successful_trials,
   round(sum(ct.is_success) / count(distinct ct.trial_id) * 100,2) as success_rate_pct,
   count(distinct da.approval_id) as total_approvals
from clinical_trials ct
left join drug_approvals da
    on ct.sponsor = da.sponsor_company
group by ct.sponsor
having count(distinct ct.trial_id) >= 3
order by total_approvals desc, success_rate_pct desc;


#Pregunta de negocio: ¿qué áreas tienen más potencial?
SELECT 
   da.therapy_area,
   count(distinct da.approval_id) as total_approvals,
   sum(da.is_blockbuster) as blockbuster_count,
   round(avg(da.peak_sales_usd_bn_est), 2) as avg_peak_sales,
   round(avg(ct.estimated_stock_impact_pct),2) as avg_stock_impact
from drug_approvals da
left join clinical_trials ct
    on da.therapy_area = ct.therapy_area
group by da.therapy_area
order by avg_peak_sales desc;


#Eficiencia de I+D: gasto vs aprobaciones por compañía
#Pregunta de negocio:
#¿Qué compañías parecen convertir mejor su inversión en I+D en aprobaciones de medicamentos?
select 
    pf.company_name,
    round(avg(pf.rd_spend_usd_bn), 2) as avg_rd_spend,
    count(distinct da.approval_id) as total_approvals,
    round(
        count(distinct da.approval_id) / nullif(avg(pf.rd_spend_usd_bn), 0),
        2
    ) as approvals_per_rd_bn
from pharma_companies_financials pf
left join drug_approvals da
    on pf.company_name = da.sponsor_company
group by pf.company_name
having avg(pf.rd_spend_usd_bn) is not null
order by approvals_per_rd_bn desc;