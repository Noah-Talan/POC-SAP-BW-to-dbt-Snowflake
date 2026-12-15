{#- Flat-file number in German format ('5.200,000', '0,45') -> NUMBER(18, scale) -#}
{% macro sap_decimal(column, scale) -%}
    try_to_decimal(
        replace(replace(nullif(trim({{ column }}), ''), '.', ''), ',', '.'),
        18, {{ scale }}
    )
{%- endmacro %}
