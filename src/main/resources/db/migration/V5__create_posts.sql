CREATE TABLE posts
(
    id BIGSERIAL PRIMARY KEY,

    title VARCHAR(255) NOT NULL,

    content VARCHAR(10000) NOT NULL,

    author_id BIGINT NOT NULL,

    event_id BIGINT,

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL,

    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT fk_post_author
        FOREIGN KEY(author_id)
            REFERENCES users(id),

    CONSTRAINT fk_post_event
        FOREIGN KEY(event_id)
            REFERENCES events(id)
            ON DELETE SET NULL
);