{% macro update_etl_loaded_at() %}
  {% set query %}
    update raw.jaffle_shop.orders
    set _etl_loaded_at = current_timestamp()
  {% endset %}

  {% do run_query(query) %}
  {% do log("Updated _etl_loaded_at to current timestamp", info=True) %}
{% endmacro %}
