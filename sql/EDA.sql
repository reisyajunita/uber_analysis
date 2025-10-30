-- ====================================================================
-- DESKRIPSI: Skrip ini berisi semua query untuk eksplorasi dan
-- pemahaman awal terhadap data yang sudah dibersihkan.
-- ====================================================================

-- 1. Inspeksi Awal
-- Melihat 10 baris pertama dari data yang sudah bersih
SELECT *
FROM uber_dataset_cleaned
LIMIT 10;

-- Melihat total baris dan kolom
SELECT 
    (SELECT COUNT(*) FROM information_schema.columns WHERE table_schema = 'ride_bookings' AND table_name = 'uber_dataset_cleaned') AS total_kolom,
    COUNT(*) AS total_baris
FROM uber_dataset_cleaned;

-- Melihat struktur dan tipe data akhir
DESCRIBE uber_dataset_cleaned;


-- 2. Analisis Nilai Unik (Unique Values)
-- Melihat jumlah nilai unik di beberapa kolom kunci
SELECT 
    COUNT(DISTINCT vehicle_type) AS jumlah_kendaraan_unik,
    COUNT(DISTINCT pickup_location) AS jumlah_pickup_unik,
    COUNT(DISTINCT drop_location) AS jumlah_dropoff_unik,
    COUNT(DISTINCT payment_method) AS jumlah_payment_unik
FROM uber_dataset_cleaned;

-- Melihat apa saja metode pembayaran yang ada
SELECT DISTINCT payment_method
FROM uber_dataset_cleaned;


-- 3. Cek Nilai Kosong (NULL Values)
-- Mengecek jumlah nilai NULL di semua kolom (format vertikal)
SELECT 'booking_datetime' AS nama_kolom, COUNT(*) - COUNT(booking_datetime) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'booking_id' AS nama_kolom, COUNT(*) - COUNT(booking_id) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'booking_status' AS nama_kolom, COUNT(*) - COUNT(booking_status) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'customer_id' AS nama_kolom, COUNT(*) - COUNT(customer_id) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'vehicle_type' AS nama_kolom, COUNT(*) - COUNT(vehicle_type) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'pickup_location' AS nama_kolom, COUNT(*) - COUNT(pickup_location) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'drop_location' AS nama_kolom, COUNT(*) - COUNT(drop_location) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'avg_vtat' AS nama_kolom, COUNT(*) - COUNT(avg_vtat) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'avg_ctat' AS nama_kolom, COUNT(*) - COUNT(avg_ctat) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'cancelled_rides_by_customer' AS nama_kolom, COUNT(*) - COUNT(cancelled_rides_by_customer) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'reason_for_cancelling_by_customer' AS nama_kolom, COUNT(*) - COUNT(reason_for_cancelling_by_customer) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'cancelled_rides_by_driver' AS nama_kolom, COUNT(*) - COUNT(cancelled_rides_by_driver) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'driver_cancellation_reason' AS nama_kolom, COUNT(*) - COUNT(driver_cancellation_reason) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'incomplete_rides' AS nama_kolom, COUNT(*) - COUNT(incomplete_rides) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'incomplete_rides_reason' AS nama_kolom, COUNT(*) - COUNT(incomplete_rides_reason) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'booking_value' AS nama_kolom, COUNT(*) - COUNT(booking_value) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'ride_distance' AS nama_kolom, COUNT(*) - COUNT(ride_distance) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'driver_ratings' AS nama_kolom, COUNT(*) - COUNT(driver_ratings) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'customer_rating' AS nama_kolom, COUNT(*) - COUNT(customer_rating) AS jumlah_null FROM uber_dataset_cleaned UNION ALL
SELECT 'payment_method' AS nama_kolom, COUNT(*) - COUNT(payment_method) AS jumlah_null FROM uber_dataset_cleaned
ORDER BY jumlah_null DESC;


-- 4. Statistik Deskriptif
-- Untuk kolom numerik utama
SELECT 
    COUNT(booking_value) AS jumlah_data,
    MIN(booking_value) AS nilai_terkecil,
    MAX(booking_value) AS nilai_terbesar,
    AVG(booking_value) AS rata_rata,
    STDDEV(booking_value) AS standar_deviasi
FROM uber_dataset_cleaned;

-- Untuk kolom kategorikal utama (distribusi frekuensi)
SELECT 
    vehicle_type,
    COUNT(*) AS jumlah_pesanan
FROM 
    uber_dataset_cleaned
GROUP BY
    vehicle_type
ORDER BY
    jumlah_pesanan DESC;