-- Create Marketing Performance Table
CREATE TABLE IF NOT EXISTS blinkit_marketing_performance (
    campaign_id INT PRIMARY KEY,
    campaign_name VARCHAR(255),
    date DATE NOT NULL,
    target_audience VARCHAR(100),
    channel VARCHAR(50),
    impressions INT,
    clicks INT,
    conversions INT,
    spend DECIMAL(10, 2),
    revenue_generated DECIMAL(10, 2),
    roas DECIMAL(5, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Orders Table
CREATE TABLE IF NOT EXISTS blinkit_orders (
    order_id BIGINT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP NOT NULL,
    promised_delivery_time TIMESTAMP,
    actual_delivery_time TIMESTAMP,
    delivery_status VARCHAR(20),
    order_total DECIMAL(10, 2),
    payment_method VARCHAR(50),
    delivery_partner_id INT,
    store_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Order Items Table
CREATE TABLE IF NOT EXISTS blinkit_order_items (
    order_id BIGINT NOT NULL,
    product_id INT NOT NULL,
    quantity INT,
    unit_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES blinkit_orders(order_id),
    PRIMARY KEY (order_id, product_id)
);

-- Create Customers Table
CREATE TABLE IF NOT EXISTS blinkit_customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20),
    address TEXT,
    area VARCHAR(100),
    pincode INT,
    registration_date DATE,
    customer_segment VARCHAR(50),
    total_orders INT,
    avg_order_value DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Products Table
CREATE TABLE IF NOT EXISTS blinkit_products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    brand VARCHAR(100),
    price DECIMAL(10, 2),
    mrp DECIMAL(10, 2),
    margin_percentage DECIMAL(5, 2),
    shelf_life_days INT,
    min_stock_level INT,
    max_stock_level INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Customer Feedback Table
CREATE TABLE IF NOT EXISTS blinkit_customer_feedback (
    feedback_id INT PRIMARY KEY,
    order_id BIGINT NOT NULL,
    customer_id INT NOT NULL,
    rating INT,
    feedback_text TEXT,
    feedback_category VARCHAR(100),
    sentiment VARCHAR(50),
    feedback_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES blinkit_orders(order_id),
    FOREIGN KEY (customer_id) REFERENCES blinkit_customers(customer_id)
);

-- Create Indexes for Performance
CREATE INDEX idx_marketing_date ON blinkit_marketing_performance(date);
CREATE INDEX idx_orders_date ON blinkit_orders(order_date);
CREATE INDEX idx_orders_customer ON blinkit_orders(customer_id);
CREATE INDEX idx_feedback_order ON blinkit_customer_feedback(order_id);
CREATE INDEX idx_feedback_date ON blinkit_customer_feedback(feedback_date);

-- Indexes for joins
CREATE INDEX idx_order_items_order ON blinkit_order_items(order_id);
CREATE INDEX idx_order_items_product ON blinkit_order_items(product_id);
