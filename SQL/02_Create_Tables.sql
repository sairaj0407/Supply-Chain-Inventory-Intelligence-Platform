CREATE TABLE categories (
    category_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);
CREATE TABLE suppliers (
    supplier_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_person VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(150) UNIQUE,
    country VARCHAR(100),
    city VARCHAR(100),
    lead_time_days INTEGER CHECK (lead_time_days >= 0),
    supplier_rating NUMERIC(3, 2) CHECK (
        supplier_rating BETWEEN 1 AND 5
    ),
    defect_rate NUMERIC(5, 2) CHECK (
        defect_rate BETWEEN 0 AND 100
    )
);
CREATE TABLE products (
    product_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    brand VARCHAR(100),
    cost_price NUMERIC(10, 2) NOT NULL CHECK (cost_price > 0),
    selling_price NUMERIC(10, 2) NOT NULL CHECK (selling_price > 0),
    weight_kg NUMERIC(8, 2),
    shelf_life_days INTEGER,
    status VARCHAR(20) DEFAULT 'Active',
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT fk_product_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);
CREATE TABLE warehouses (
    warehouse_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    state VARCHAR(100),
    capacity INTEGER NOT NULL,
    current_utilization NUMERIC(5, 2),
    manager_name VARCHAR(100)
);
CREATE TABLE inventory (
    inventory_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    warehouse_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    current_stock INTEGER NOT NULL CHECK (current_stock >= 0),
    minimum_stock INTEGER NOT NULL,
    maximum_stock INTEGER NOT NULL,
    reorder_point INTEGER NOT NULL,
    safety_stock INTEGER NOT NULL,
    inventory_value NUMERIC(15, 2),
    last_updated DATE,
    CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE customers (
    customer_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_name VARCHAR(150) NOT NULL,
    gender VARCHAR(20),
    age INTEGER CHECK (age > 0),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100),
    customer_segment VARCHAR(50),
    join_date DATE
);
CREATE TABLE orders (
    order_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    required_date DATE,
    order_status VARCHAR(30),
    payment_method VARCHAR(50),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_order_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);
CREATE TABLE order_details (
    order_detail_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2),
    discount NUMERIC(5, 2),
    total_amount NUMERIC(12, 2),
    CONSTRAINT fk_orderdetails_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_orderdetails_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);
CREATE TABLE shipments (
    shipment_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    shipment_date DATE,
    delivery_date DATE,
    transport_mode VARCHAR(50),
    transport_cost NUMERIC(10, 2),
    delivery_status VARCHAR(30),
    delay_days INTEGER,
    CONSTRAINT fk_shipment_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_shipment_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);
CREATE TABLE returns (
    return_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_detail_id INTEGER NOT NULL,
    return_date DATE,
    return_reason VARCHAR(200),
    return_quantity INTEGER,
    refund_amount NUMERIC(12, 2),
    CONSTRAINT fk_return_orderdetail FOREIGN KEY (order_detail_id) REFERENCES order_details(order_detail_id)
);



CREATE INDEX idx_products_category
ON products(category_id);

CREATE INDEX idx_products_supplier
ON products(supplier_id);

CREATE INDEX idx_inventory_product
ON inventory(product_id);

CREATE INDEX idx_inventory_warehouse
ON inventory(warehouse_id);

CREATE INDEX idx_orders_customer
ON orders(customer_id);

CREATE INDEX idx_orders_date
ON orders(order_date);

CREATE INDEX idx_shipments_date
ON shipments(shipment_date);