select *
from {{ source('sap_bw', 'ZMATERIAL') }}