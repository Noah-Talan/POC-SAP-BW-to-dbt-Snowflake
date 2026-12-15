{#-
  SAP DATS -> DATE (rules 1 and 7).
  The generated BW code clears the field when it only holds blanks / zeros
  (_INITIAL_VALUE_CHECK: IF field CO ' 0'). Here the flat file carries dd.mm.yyyy,
  so '00.00.0000' (and blank) are treated as initial -> NULL.
  Anything else that cannot be parsed also returns NULL; the singular test
  assert_no_unparseable_dates.sql reports those rows.
-#}
{% macro sap_dats_to_date(column) -%}
    case
        when regexp_like(coalesce(trim({{ column }}), ''), '[0 .]*') then null
        else try_to_date(trim({{ column }}), '{{ var("sap_date_format") }}')
    end
{%- endmacro %}
