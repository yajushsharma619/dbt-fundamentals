{% macro create_orders_view() %}
  {% set query %}
    CREATE OR REPLACE VIEW raw.jaffle_shop.orders AS
    SELECT * FROM raw.jaffle_shop.orders
  {% endset %}

  {% do run_query(query) %}
  {% do log("Created view raw.jaffle_shop.orders", info=True) %}
{% endmacro %}
