{#
  SILVER - one model for the whole transformation Z2LIS_11_VAITM_FILE -> ADSO ZVATIM01
  (everything except the END routine, which is in gold.zvatim01)

  1. start_routine : DELETE SOURCE_PACKAGE WHERE BUKRS = '9999'
  2. comp          : START routine master-data read /BI0/PCOMP_CODE (COMP_CODE -> CHRT_ACCTS)
  3. rules         : field rules (ALPHA, fiscal year/period, 1st of month ...)
  4. final         : drop records BW would skip (non-initial but invalid ERDAT) and keep the
                     last loaded record per ADSO key (0AC_DOC_NO, 0AC_DOC_LN, 0COMP_CODE)
#}
with start_routine as (
    select *
    from {{ ref('bronze_VAITM') }}
    where coalesce(bukrs, '') not in (
        {%- for cc in var('excluded_company_codes') -%}'{{ cc }}'{{ ',' if not loop.last }}{%- endfor -%}
    )
),

comp as (
    select comp_code, chrt_accts
    from {{ ref('ref_comp_code') }}
    qualify row_number() over (partition by comp_code order by comp_code) = 1
),

prep as (
    select
        s.*,
        try_to_date(s.erdat, 'YYYYMMDD')                              as erdat_date,
        (s.erdat is null or regexp_like(s.erdat, '^[ 0]*$'))          as erdat_initial,    -- ABAP: CO ' 0'
        (s.erzet is null or regexp_like(s.erzet, '^[ 0]*$'))          as erzet_initial
    from start_routine s
),

rules as (
    select
        {{ sap_alpha_input('p.vbeln', 10) }}                          as ac_doc_no,        -- rule 3  (ALPHA)
        {{ sap_alpha_input('p.posnr', 6) }}                           as ac_doc_ln,        -- rule 4  (ALPHA)
        left(p.bukrs, 4)                                              as comp_code,        -- rule 5
        case when p.erdat_initial then null
             else year(p.erdat_date)::varchar end::varchar(4)         as fiscyear,         -- rule 6  (K4: calendar year)
        '{{ var("fiscal_year_variant") }}'::varchar(2)                as fiscvarnt,        -- rule 7  (constant)
        case when p.erdat_date is not null
             then year(p.erdat_date)::varchar || lpad(month(p.erdat_date)::varchar, 3, '0')
             else '0000000' end::varchar(7)                           as fiscper,          -- rule 8  (K4)
        p.hwaer::varchar(5)                                           as loc_currcy,       -- rule 10
        c.chrt_accts::varchar(4)                                      as chrt_accts,       -- rule 9  (lookup)
        p.vkorg::varchar(4)                                           as salesorg,         -- rule 11
        case when p.erdat_initial then null else p.erdat_date end     as createdon,        -- rule 13
        left(p.ernam, 12)                                             as createdby,        -- rule 14
        case when p.erzet_initial then null
             else try_to_time(p.erzet, 'HH24MISS') end                as crea_time,        -- rule 15
        case when p.erdat_initial then null
             else date_trunc('month', p.erdat_date) end               as date0,            -- rule 22
        left(p.gewei, 3)                                              as unit,             -- rule 1
        {{ sap_alpha_input('p.matkl', 10) }}                          as zmat_grp,         -- rule 16 (ALPHA)
        {{ sap_alpha_input('p.matnr', 20) }}                          as zmaterial,        -- rule 17 (ALPHA)
        p.netpr::number(17,2)                                         as deb_cre_lc,       -- rule 18
        p.brgew::number(17,3)                                         as uomn1d,           -- rule 19
        p.kwmeng::number(15,3)                                        as zordqty,          -- rule 24
        p.anzaupo::number(17,3)                                       as uomz1d,           -- rule 20
        (not p.erdat_initial and p.erdat_date is null)                as is_rejected,
        p.src_file_name,
        p.src_file_row,
        p.load_ts
    from prep p
    left join comp c
           on c.comp_code = p.bukrs
)

select *
from rules
where not is_rejected
qualify row_number() over (
            partition by ac_doc_no, ac_doc_ln, comp_code
            order by load_ts desc, src_file_name desc, src_file_row desc
        ) = 1
