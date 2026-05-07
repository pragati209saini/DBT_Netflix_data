{% macro find_nulls(model_relation) %}

    -- 1. Get all columns for the table passed into the macro
    {%- set columns = adapter.get_columns_in_relation(model_relation) -%}

    -- 2. Dynamically generate the SQL to check for nulls
    SELECT *
    FROM {{ model_relation }}
    WHERE 
        {% for column in columns %}
            {{ column.name }} IS NULL
            {% if not loop.last %} OR {% endif %}
        {% endfor %}

{% endmacro %}