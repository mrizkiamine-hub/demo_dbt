{% test usa_present(model, column_name) %}

select 1 as error
where not exists (
    select 1
    from {{ model }}
    where {{ column_name }} = 'United States'
)

{% endtest %}

