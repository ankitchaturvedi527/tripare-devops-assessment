INSERT INTO hotel_bookings (
    org_id,
    hotel_id,
    city,
    checkin_date,
    checkout_date,
    amount,
    status,
    created_at
)
SELECT
    uuid_generate_v4(),
    'HOTEL-' || gs,
    CASE
        WHEN gs % 5 = 0 THEN 'delhi'
        WHEN gs % 5 = 1 THEN 'mumbai'
        WHEN gs % 5 = 2 THEN 'jaipur'
        WHEN gs % 5 = 3 THEN 'bangalore'
        ELSE 'hyderabad'
    END,
    CURRENT_DATE + (gs % 10),
    CURRENT_DATE + (gs % 10) + 2,
    ROUND((500 + random() * 4500)::numeric, 2),
    CASE
        WHEN gs % 3 = 0 THEN 'confirmed'
        WHEN gs % 3 = 1 THEN 'cancelled'
        ELSE 'pending'
    END,
    NOW() - ((gs % 30) || ' days')::interval
FROM generate_series(1,100) gs;

INSERT INTO booking_events (
    booking_id,
    event_type,
    payload,
    created_at
)
SELECT
    id,
    'BOOKING_CREATED',
    jsonb_build_object('source','seed'),
    NOW()
FROM hotel_bookings
LIMIT 50;