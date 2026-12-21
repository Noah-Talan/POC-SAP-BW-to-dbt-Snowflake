{% test not_accepted_values_9999(model, column_name) %}
select * from {{ model }} where {{ column_name }} = '9999'
{% endtest %}
