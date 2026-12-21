-- FISCPER must be YYYYPPP (or the BW error value 0000000)
select * from {{ ref('zvatim01') }}
where not regexp_like(fiscper, '^[0-9]{4}(00[1-9]|01[0-2])$') and fiscper <> '0000000'
