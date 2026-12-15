{#- BRONZE: raw copy of 0MATERIAL. No business logic - only snake_case names, text casts and audit columns. -#}
select
    row_number() over (order by "/BIC/ZMATERIAL")   as record_no,        -- BW 0RECORD
    cast("/BIC/ZMATERIAL"  as varchar)              as material_raw,
    cast("CREATEDON" as varchar)              as created_on_raw,
    cast("CREATEDBY" as varchar)              as created_by_raw,
    cast("/BIC/ZMAT_TYPE"  as varchar)              as mat_type_raw,
    cast("UNIT"      as varchar)              as unit_raw,
    cast("/BIC/ZMAT_GRP"   as varchar)              as mat_grp_raw,
    cast("CH_ON"     as varchar)              as changed_on_raw,
    cast("/BIC/ZNET_WGHT"  as varchar)              as net_wght_raw,
    cast("/BIC/ZSTAT_GES"  as varchar)              as stat_ges_raw
   
from {{ source('sap_bw', 'ZMATERIAL') }}
