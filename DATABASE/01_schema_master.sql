
-- ==========================================
-- DAY 3: MASTER TABLE CREATION
-- Database: captiv_db
-- Total Tables: 5
-- ==========================================

-- 1. REGIONS TABLE
CREATE TABLE IF NOT EXISTS regions (
    region_id SERIAL PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Inactive'))
);


-- 2. COUNTRIES TABLE
CREATE TABLE IF NOT EXISTS countries (
    country_id SERIAL PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    country_code VARCHAR(10) NOT NULL UNIQUE,
    region_id INT,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Inactive')),

    CONSTRAINT fk_country_region
        FOREIGN KEY (region_id)
        REFERENCES regions(region_id)
);


-- 3. SECTORS TABLE
CREATE TABLE IF NOT EXISTS sectors (
    sector_id SERIAL PRIMARY KEY,
    sector_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Inactive'))
);


-- 4. ENGINES TABLE
CREATE TABLE IF NOT EXISTS engines (
    engine_id SERIAL PRIMARY KEY,
    engine_name VARCHAR(100) NOT NULL UNIQUE,
    engine_code VARCHAR(30) NOT NULL UNIQUE,
    description TEXT,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Inactive'))
);


-- 5. CLIENTS TABLE
CREATE TABLE IF NOT EXISTS clients (
    client_id SERIAL PRIMARY KEY,
    client_name VARCHAR(150) NOT NULL UNIQUE,
    country_id INT,
    sector_id INT,
    engine_id INT,
    email VARCHAR(150) UNIQUE,
    status VARCHAR(20) DEFAULT 'Active'
        CHECK (status IN ('Active', 'Inactive')),

    CONSTRAINT fk_client_country
        FOREIGN KEY (country_id)
        REFERENCES countries(country_id),

    CONSTRAINT fk_client_sector
        FOREIGN KEY (sector_id)
        REFERENCES sectors(sector_id),

    CONSTRAINT fk_client_engine
        FOREIGN KEY (engine_id)
        REFERENCES engines(engine_id)
);


-- ==========================================
-- VERIFY ALL 5 TABLES
-- ==========================================

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;
