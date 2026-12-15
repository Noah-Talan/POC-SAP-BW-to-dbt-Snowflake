{#-
  Equivalent of BW routine CONVERSION_EXIT_ALPHA_INPUT (rules 3, 5, 6, 9).
  - empty / blank            -> NULL
  - digits only              -> left-padded with zeros to the target field length
  - anything else            -> kept as is (trimmed)
  The result is cut to the field length, as an ABAP MOVE into CHAR(n) would do.
-#}
{% macro sap_alpha_input(column, length) -%}
    left(
        case
            when nullif(trim({{ column }}), '') is null then null
            when regexp_like(trim({{ column }}), '[0-9]+') then lpad(trim({{ column }}), {{ length }}, '0')
            else trim({{ column }})
        end,
        {{ length }}
    )
{%- endmacro %}
