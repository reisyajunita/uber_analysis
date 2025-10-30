-- ====================================================================
-- DESKRIPSI: Skrip ini berisi semua langkah untuk menjawab pertanyaan
-- bisnis.
-- ====================================================================

-- 1. Kapan Jam Tersibuk?
SELECT
    HOUR(booking_datetime) AS Jam,
    COUNT(booking_id) AS total_order
FROM
    uber_dataset_cleaned
GROUP BY
    Jam
ORDER BY
    total_order DESC;

-- 2. Di Mana Lokasi Penjemputan Paling Populer?
SELECT
    pickup_location AS lokasi_penjemputan,
    COUNT(booking_id) AS total_order
FROM
    uber_dataset_cleaned
GROUP BY
    pickup_location
ORDER BY
    total_order DESC
LIMIT
    10;

-- 3. Jenis Kendaraan Apa yang Paling Menguntungkan?
SELECT
    vehicle_type,
    ROUND(sum(booking_value)) AS revenue
FROM
    uber_dataset_cleaned
GROUP BY
    vehicle_type
ORDER BY
    revenue DESC;

-- 4. Apa Alasan Utama Pelanggan Membatalkan Pesanan?
SELECT
    reason_for_cancelling_by_customer,
    COUNT(booking_id) AS total_reason
FROM
    uber_dataset_cleaned
WHERE
    reason_for_cancelling_by_customer IS NOT NULL
GROUP BY
    reason_for_cancelling_by_customer
ORDER BY
    total_reason DESC;

-- 5. Apakah Rating Driver Menurun di Jam Sibuk?
SELECT
    HOUR(booking_datetime) AS jam,
    COUNT(*) AS jumlah_pesanan,
    ROUND(AVG(driver_ratings), 2) AS rata_rata_rating_driver
FROM
    uber_dataset_cleaned
WHERE
    driver_ratings IS NOT NULL
GROUP BY
    jam
ORDER BY
    jam;