-- ====================================================================
-- DESKRIPSI: Skrip ini berisi semua langkah untuk membersihkan
-- dan mempersiapkan data mentah untuk analisis.
-- ====================================================================

-- Langkah 1: Mengubah nama kolom menjadi format snake_case
ALTER TABLE uber_dataset
    RENAME COLUMN `Date` TO `date`,
    RENAME COLUMN `Time` TO `time`,
    RENAME COLUMN `Booking ID` TO `booking_id`,
    RENAME COLUMN `Booking Status` TO `booking_status`,
    RENAME COLUMN `Customer ID` TO `customer_id`,
    RENAME COLUMN `Vehicle Type` TO `vehicle_type`,
    RENAME COLUMN `Pickup Location` TO `pickup_location`,
    RENAME COLUMN `Drop Location` TO `drop_location`,
    RENAME COLUMN `Avg VTAT` TO `avg_vtat`,
    RENAME COLUMN `Avg CTAT` TO `avg_ctat`,
    RENAME COLUMN `Cancelled Rides by Customer` TO `cancelled_rides_by_customer`,
    RENAME COLUMN `Reason for cancelling by Customer` TO `reason_for_cancelling_by_customer`,
    RENAME COLUMN `Cancelled Rides by Driver` TO `cancelled_rides_by_driver`,
    RENAME COLUMN `Driver Cancellation Reason` TO `driver_cancellation_reason`,
    RENAME COLUMN `Incomplete Rides` TO `incomplete_rides`,
    RENAME COLUMN `Incomplete Rides Reason` TO `incomplete_rides_reason`,
    RENAME COLUMN `Booking Value` TO `booking_value`,
    RENAME COLUMN `Ride Distance` TO `ride_distance`,
    RENAME COLUMN `Driver Ratings` TO `driver_ratings`,
    RENAME COLUMN `Customer Rating` TO `customer_rating`,
    RENAME COLUMN `Payment Method` TO `payment_method`;

-- Langkah 2: Mengubah tipe data setiap kolom agar sesuai
ALTER TABLE uber_dataset
    MODIFY COLUMN `date` DATE,
    MODIFY COLUMN `time` TIME,
    MODIFY COLUMN `booking_id` VARCHAR(255),
    MODIFY COLUMN `booking_status` VARCHAR(50),
    MODIFY COLUMN `customer_id` VARCHAR(255),
    MODIFY COLUMN `vehicle_type` VARCHAR(50),
    MODIFY COLUMN `pickup_location` VARCHAR(255),
    MODIFY COLUMN `drop_location` VARCHAR(255),
    MODIFY COLUMN `avg_vtat` DOUBLE,
    MODIFY COLUMN `avg_ctat` DOUBLE,
    MODIFY COLUMN `cancelled_rides_by_customer` INT,
    MODIFY COLUMN `cancelled_rides_by_driver` INT,
    MODIFY COLUMN `incomplete_rides` INT,
    MODIFY COLUMN `booking_value` DECIMAL(10, 2),
    MODIFY COLUMN `ride_distance` DOUBLE,
    MODIFY COLUMN `driver_ratings` DECIMAL(3, 1),
    MODIFY COLUMN `customer_rating` DECIMAL(3, 1),
    MODIFY COLUMN `payment_method` VARCHAR(50);

-- Langkah 3: Membuat tabel 'cleaned' dan menggabungkan date & time
CREATE TABLE uber_dataset_cleaned AS
SELECT 
    ADDTIME(date, time) AS booking_datetime,
    booking_id,
    booking_status,
    customer_id,
    vehicle_type,
    pickup_location,
    drop_location,
    avg_vtat,
    avg_ctat,
    cancelled_rides_by_customer,
    reason_for_cancelling_by_customer,
    cancelled_rides_by_driver,
    driver_cancellation_reason,
    incomplete_rides,
    incomplete_rides_reason,
    booking_value,
    ride_distance,
    driver_ratings,
    customer_rating,
    payment_method
FROM uber_dataset;

-- Langkah 4: Menghapus Data Duplikat berdasarkan booking_id
-- 4.1. Buat tabel sementara tanpa duplikat
CREATE TABLE uber_dataset_deduped AS
SELECT * FROM (
    SELECT 
        *,
        ROW_NUMBER() OVER(PARTITION BY booking_id ORDER BY booking_datetime) as rn
    FROM 
        uber_dataset_cleaned
) AS temp
WHERE rn = 1;

-- 4.2. Hapus tabel lama dan ganti nama tabel baru
DROP TABLE uber_dataset_cleaned;
RENAME TABLE uber_dataset_deduped TO uber_dataset_cleaned;

-- 4.3. Hapus kolom bantuan 'rn' yang ikut terbawa
ALTER TABLE uber_dataset_cleaned
DROP COLUMN rn;

-- Langkah 5: Menetapkan Primary Key untuk integritas data
ALTER TABLE uber_dataset_cleaned
ADD PRIMARY KEY (booking_id);

-- Langkah 6: Membersihkan semua kolom teks yang mungkin memiliki tanda petik
UPDATE uber_dataset_cleaned
SET
    booking_id      = REPLACE(booking_id, '"', ''),
    customer_id     = REPLACE(customer_id, '"', ''),
    pickup_location = REPLACE(pickup_location, '"', ''),
    drop_location   = REPLACE(drop_location, '"', '');