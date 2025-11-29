{% macro auto_test(number) %}

    insert into {{ target.database }}.{{ target.schema }}.MY_FIRST_DBT_MODEL (id)
    values ({{ number }});

{% endmacro %}
