{#- BRONZE: raw data exactly as loaded, no business logic. -#}
select
    vbeln,
    posnr,
    bukrs,
    hwaer,
    vkorg,
    brgew,
    erdat,
    ernam,
    erzet,
    gewei,
    kwmeng,
    matkl,
    matnr,
    netpr,
    netwr
from {{ source('sap_bw', 'Z2LIS_11_VAITM_FILE') }}
