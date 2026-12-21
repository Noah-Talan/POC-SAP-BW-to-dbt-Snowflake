{% macro sap_number(col, precision, scale) -%}
(
    case when trim({{ col }}) like '%-' or trim({{ col }}) like '-%' then -1 else 1 end
    * nullif(
        replace(replace(replace(trim({{ col }}), '-', ''), '.', ''), ',', '.'),
        ''
      )::number({{ precision }}, {{ scale }})
)
{%- endmacro %}