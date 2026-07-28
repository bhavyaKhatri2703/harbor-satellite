-- +goose Up

CREATE TABLE eviction_commands (
    id SERIAL PRIMARY KEY,
    satellite_id INT NOT NULL REFERENCES satellites(id) ON DELETE CASCADE,
    selector_type VARCHAR(16) NOT NULL,   -- 'digest' | 'reference' | 'pattern'
    selector VARCHAR(512) NOT NULL,  -- sha256:abc..., nginx:1.25, nginx:*
    status VARCHAR(16) NOT NULL DEFAULT 'pending',
    error TEXT,
    created_by INT REFERENCES users(id),
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    completed_at TIMESTAMP
);

CREATE INDEX idx_eviction_commands_satellite_pending
    ON eviction_commands(satellite_id)
    WHERE status = 'pending';

-- +goose Down
DROP TABLE eviction_commands;