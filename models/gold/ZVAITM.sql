with material as (      -- START routine read of the material master (existing table)
    select
        {{ var('zmaterial_key_col') }}  as zmaterial,
        {{ var('zmaterial_type_col') }} as zmat_type
    from {{ ref('ZMATERIAL') }}
    qualify row_number() over (partition by {{ var('zmaterial_key_col') }} order by {{ var('zmaterial_key_col') }}) = 1
)

select
    t.ac_doc_no::varchar(10)                        as "0AC_DOC_NO",       -- key
    t.ac_doc_ln::varchar(6)                         as "0AC_DOC_LN",       -- key
    t.comp_code::varchar(4)                         as "0COMP_CODE",       -- key
    t.fiscyear::varchar(4)                          as "0FISCYEAR",
    t.fiscvarnt::varchar(2)                         as "0FISCVARNT",
    t.fiscper::varchar(7)                           as "0FISCPER",
    t.loc_currcy::varchar(5)                        as "0LOC_CURRENCY",
    coalesce(t.chrt_accts, '')::varchar(4)          as "0CHRT_ACCTS",
    t.salesorg::varchar(4)                          as "0SALESORG",
    coalesce(m.zmat_type, '')::varchar(5)           as "0ZMAT_TYPE",       -- END ROUTINE
    t.createdon::date                               as "0CREATEDON",
    t.createdby::varchar(12)                        as "0CREATEDBY",
    t.crea_time::time(0)                            as "0CREA_TIME",
    t.date0::date                                   as "0DATE",
    t.unit::varchar(3)                              as "0UNIT",
    t.zmat_grp::varchar(10)                         as "0ZMAT_GRP",
    t.zmaterial::varchar(20)                        as "0ZMATERIAL",
    t.deb_cre_lc::number(17,2)                      as "0DEB_CRE_LC",
    t.uomn1d::number(17,3)                          as "0UOMN1D",
    t.zordqty::number(15,3)                         as "0ZORDQTY",
    t.uomz1d::number(17,3)                          as "0UOMZ1D"
  
from {{ ref('silver_VAITM') }} t
left join material m
       on m.zmaterial = t.zmaterial