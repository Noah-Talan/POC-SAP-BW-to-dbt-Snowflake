with material as (      -- START routine read of the material master (existing table)
    select
        {{ var('zmaterial_key_col') }}  as zmaterial,
        {{ var('zmaterial_type_col') }} as zmat_type
    from {{ source('sap_bw', 'ZMATERIAL') }}
    qualify row_number() over (partition by {{ var('zmaterial_key_col') }} order by {{ var('zmaterial_key_col') }}) = 1
)

select
    t.ac_doc_no::varchar(10)                        as ac_doc_no,       -- key
    t.ac_doc_ln::varchar(6)                         as ac_doc_ln,       -- key
    t.comp_code::varchar(4)                         as comp_code,       -- key
    t.fiscyear::varchar(4)                          as fiscyear,
    t.fiscvarnt::varchar(2)                         as fiscvarnt,
    t.fiscper::varchar(7)                           as fiscper,
    t.loc_currcy::varchar(5)                        as loc_currcy,
    coalesce(t.chrt_accts, '')::varchar(4)          as chrt_accts,
    t.salesorg::varchar(4)                          as salesorg,
    coalesce(m.zmat_type, '')::varchar(5)           as zmat_type,       -- END ROUTINE
    t.createdon::date                               as createdon,
    t.createdby::varchar(12)                        as createdby,
    t.crea_time::time(0)                            as crea_time,
    t.date0::date                                   as date0,
    t.unit::varchar(3)                              as unit,
    t.zmat_grp::varchar(10)                         as zmat_grp,
    t.zmaterial::varchar(20)                        as zmaterial,
    t.deb_cre_lc::number(17,2)                      as deb_cre_lc,
    t.uomn1d::number(17,3)                          as uomn1d,
    t.zordqty::number(15,3)                         as zordqty,
    t.uomz1d::number(17,3)                          as uomz1d
  
from {{ ref('silver_VAITM') }} t
left join material m
       on m.zmaterial = t.zmaterial