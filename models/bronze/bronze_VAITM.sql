{# BRONZE: 1:1 view on the landed file. Apply date/time formatting only. #}

select
    vbeln,
    posnr,
    bukrs,
    hwaer,
    vkorg,
    to_date(erdat, 'YYYYMMDD') as erdat,
    ernam,
    to_time(erzet, 'HH24MISS') as erzet,
    gewei,
    matkl,
    matnr,
    netpr,
    netwr,
    anzaupo,
    kwmeng,
    brgew
from {{ source('sap_bw', 'VAITM') }}