-- Create tables for PharmaTrace Hub
CREATE TABLE IF NOT EXISTS DimDrug (
    drug_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    generic_name VARCHAR(255),
    manufacturer VARCHAR(255),
    form VARCHAR(100),
    strength VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS DimDisease (
    disease_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS FactPricing (
    pricing_id SERIAL PRIMARY KEY,
    drug_id INTEGER REFERENCES DimDrug(drug_id),
    date DATE NOT NULL,
    avg_price_per_unit DECIMAL(10, 2),
    total_spending DECIMAL(15, 2),
    units INTEGER,
    source VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS FactShortages (
    shortage_id SERIAL PRIMARY KEY,
    drug_id INTEGER REFERENCES DimDrug(drug_id),
    start_date DATE,
    end_date DATE,
    reason TEXT,
    status VARCHAR(50),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS BridgeDrugDisease (
    bridge_id SERIAL PRIMARY KEY,
    drug_id INTEGER REFERENCES DimDrug(drug_id),
    disease_id INTEGER REFERENCES DimDisease(disease_id),
    indication_type VARCHAR(100),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_factpricing_drug_id ON FactPricing(drug_id);
CREATE INDEX IF NOT EXISTS idx_factpricing_date ON FactPricing(date);
CREATE INDEX IF NOT EXISTS idx_factshortages_drug_id ON FactShortages(drug_id);
CREATE INDEX IF NOT EXISTS idx_bridgedrugdisease_drug_id ON BridgeDrugDisease(drug_id);
CREATE INDEX IF NOT EXISTS idx_bridgedrugdisease_disease_id ON BridgeDrugDisease(disease_id);