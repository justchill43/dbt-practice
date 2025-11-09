{% macro is_active_user(column_name='status') %}
    {{ column_name }} = 'active'
{% endmacro %}
