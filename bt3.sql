SELECT
    driver_id,
    driver_name,
    status,
    trust_score,
    distance_km
FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;

-- 1. Nhận min_trust_score từ hệ thống config

-- 2. IF min_trust_score IS NULL
--       → set min_trust_score = 80   (giá trị mặc định nghiệp vụ)

-- 3. IF min_trust_score < 0
--       → log error/warning: "Invalid config: min_trust_score is negative"
--       → set min_trust_score = 0
--       → (không throw exception để tránh crash hệ thống)

-- 4. IF min_trust_score > 100
--       → log warning: "min_trust_score exceeds max allowed"
--       → set min_trust_score = 100

-- 5. Sau khi normalize xong → truyền vào SQL query
