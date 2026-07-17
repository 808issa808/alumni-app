CREATE TABLE users
(
    id BIGSERIAL PRIMARY KEY,

    email VARCHAR(255) NOT NULL UNIQUE,

    password VARCHAR(255) NOT NULL,

    first_name VARCHAR(255) NOT NULL,

    last_name VARCHAR(255) NOT NULL,

    role VARCHAR(20) NOT NULL,

    graduation_year INTEGER,

    faculty VARCHAR(255),

    specialty VARCHAR(255),

    bio VARCHAR(2000),

    avatar_url VARCHAR(500),

    enabled BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL
);