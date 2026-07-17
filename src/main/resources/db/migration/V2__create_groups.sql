CREATE TABLE groups
(
    id BIGSERIAL PRIMARY KEY,

    name VARCHAR(255) NOT NULL,

    description VARCHAR(1000),

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL,

    version BIGINT NOT NULL DEFAULT 0
);