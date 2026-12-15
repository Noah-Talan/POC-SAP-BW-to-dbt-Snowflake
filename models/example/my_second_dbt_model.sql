select *
from {{ source('sap_bw', 'Z2LIS_11_VAITM_FILE') }}