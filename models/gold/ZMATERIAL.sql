{{ config(materialized='table') }}

{#- GOLD: final target ADSO ZMATERIAL - column names and datatypes exactly as in the target definition. -#}
select
    cast(material_id        as varchar(20))    as "ZMATERIAL",     -- KEY, CHAR 20
    cast(created_on         as date)           as "0CREATEDON",    -- DATS
    cast(created_by         as varchar(12))    as "0CREATEDBY",    -- CHAR 12
    cast(material_type      as varchar(5))     as "ZMAT_TYPE",     -- CHAR 5
    cast(unit_of_measure    as varchar(3))     as "0UNIT",         -- UNIT 3
    cast(material_group     as varchar(10))    as "ZMAT_GRP",      -- CHAR 10
    cast(changed_on         as date)           as "0CH_ON",        -- DATS
    cast(net_weight         as number(10,3))   as "ZNET_WGHT",     -- NUMC 7 -> NUMBER(10,3), see _gold__models.yml
    cast(management_status  as varchar(10))    as "ZSTAT_GES"      -- CHAR 10
from {{ ref('silver_ZMATERIAL') }}
