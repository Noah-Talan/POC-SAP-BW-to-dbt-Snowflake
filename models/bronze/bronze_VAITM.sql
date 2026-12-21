{# BRONZE: 1:1 view on the landed file. No business logic, no filtering. #}
select
    vbeln, posnr, bukrs, hwaer, vkorg, erdat, ernam, erzet,
    gewei, matkl, matnr, netpr, netwr, anzaupo, kwmeng, brgew
from {{ source('sap_bw', 'VAITM') }}
