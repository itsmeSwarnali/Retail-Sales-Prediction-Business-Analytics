-- Rossmann Retail Sales Forecasting
-- PostgreSQL relational database schema

CREATE TABLE IF NOT EXISTS public.stores (
    store_id INTEGER PRIMARY KEY,
    store_type VARCHAR(1),
    assortment VARCHAR(1),
    competition_distance INTEGER,
    competition_open_since_month INTEGER,
    competition_open_since_year INTEGER,
    promo2 INTEGER,
    promo2_since_week INTEGER,
    promo2_since_year INTEGER,
    promo_interval TEXT
);

CREATE TABLE IF NOT EXISTS public.sales (
    store_id INTEGER NOT NULL,
    day_of_week INTEGER,
    date DATE NOT NULL,
    sales INTEGER,
    customers INTEGER,
    open INTEGER,
    promo INTEGER,
    state_holiday VARCHAR(1),
    school_holiday INTEGER,

    CONSTRAINT sales_pkey 
        PRIMARY KEY (store_id, date),

    CONSTRAINT sales_store_id_fkey
        FOREIGN KEY (store_id)
        REFERENCES public.stores(store_id)
);