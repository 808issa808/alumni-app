CREATE TABLE events
(
    id BIGSERIAL PRIMARY KEY,

    title VARCHAR(255) NOT NULL,

    description VARCHAR(5000),

    place VARCHAR(255),

    start_date TIMESTAMP NOT NULL,

    max_participants INTEGER,

    created_by BIGINT NOT NULL,

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL,

    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT fk_event_creator
        FOREIGN KEY(created_by)
            REFERENCES users(id)
);