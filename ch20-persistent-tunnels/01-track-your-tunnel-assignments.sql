CREATE TABLE tunnel_assignments (
    device_id VARCHAR(64) PRIMARY KEY,
    assigned_port INTEGER UNIQUE NOT NULL,
    device_name VARCHAR(128),
    location VARCHAR(256),
    last_connected TIMESTAMP,
    status VARCHAR(16) DEFAULT 'unknown'
);
