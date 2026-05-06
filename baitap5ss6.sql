-- Toán học: x NOT IN (a, b, c, NULL) = (x ≠ a) AND (x ≠ b) AND (x ≠ c) AND (x ≠ NULL)

-- Bất kỳ phép so sánh với NULL đều trả về UNKNOWN
-- UNKNOWN AND TRUE = UNKNOWN → bị loại


-- Lọc NULL trước khi so sánh NOT IN:
SELECT r.room_id, r.room_name
FROM Rooms r
WHERE r.room_id NOT IN (
  SELECT room_id 
  FROM Bookings 
  WHERE room_id IS NOT NULL
);

