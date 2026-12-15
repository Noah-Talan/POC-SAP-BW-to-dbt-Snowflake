{#-
  SILVER: BW transformation rules applied (cleansed, typed, conformed, de-duplicated).

  Rule 1  CREATEDON  <- ERSDA   direct + initial-value check
  Rule 2  UNIT       <- MEINS   direct
  Rule 3  ZMATERIAL  <- MATNR   direct + ALPHA conversion (len 20)
  Rule 4  CREATEDBY  <- ERNAM   direct
  Rule 5  ZMAT_TYPE  <- MTART   direct + ALPHA conversion (len 5)
  Rule 6  ZMAT_GRP   <- MATKL   direct + ALPHA conversion (len 10)
  Rule 7  CH_ON      <- LAEDA   direct + initial-value check
  Rule 8  ZNET_WGHT  <- NTGEW   direct
  Rule 9  ZSTAT_GES  <- PSTAT   direct + ALPHA conversion (len 10)
-#}
with typed as (

    select
        record_no,
        {{ sap_alpha_input('material_raw',  var('len_material')) }}   as material_id,           -- rule 3
        {{ sap_dats_to_date('created_on_raw') }}                      as created_on,             -- rule 1
        nullif(trim(created_by_raw), '')                              as created_by,             -- rule 4
        {{ sap_alpha_input('mat_type_raw',  var('len_mat_type')) }}   as material_type,         -- rule 5
        nullif(trim(unit_raw), '')                                    as unit_of_measure,        -- rule 2
        {{ sap_alpha_input('mat_grp_raw',   var('len_mat_grp')) }}    as material_group,        -- rule 6
        {{ sap_dats_to_date('changed_on_raw') }}                      as changed_on,             -- rule 7
        {{ sap_decimal('net_wght_raw', var('net_wght_scale')) }}      as net_weight,             -- rule 8
        {{ sap_alpha_input('stat_ges_raw',  var('len_stat_ges')) }}   as management_status    -- rule 9
       
    from {{ ref('bronze_ZMATERIAL') }}

),

-- ADSO key = ZMATERIAL: if a key appears twice, the latest change wins (overwrite semantics)
dedup as (

    select *
    from typed
    qualify row_number() over (
        partition by material_id
        order by changed_on desc nulls last, record_no desc
    ) = 1

)

select * from dedup
