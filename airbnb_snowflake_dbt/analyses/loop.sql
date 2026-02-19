{% set cols = ['NIGHTS_BOOKED', 'BOOKING_ID', 'BOOKING_AMOUNT'] %}

SELECT 
{% for col in cols %}
{{ col }}{% if not loop.last %}, {% endif %}--if the item of the loop is not the last element, then add this comma
{% endfor %}
FROM {{ ref('bronze_bookings') }}