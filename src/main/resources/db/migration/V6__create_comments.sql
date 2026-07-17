CREATE TABLE comments
(
    id BIGSERIAL PRIMARY KEY,

    content VARCHAR(3000) NOT NULL,

    author_id BIGINT NOT NULL,

    post_id BIGINT NOT NULL,

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL,

    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT fk_comment_author
        FOREIGN KEY(author_id)
            REFERENCES users(id),

    CONSTRAINT fk_comment_post
        FOREIGN KEY(post_id)
            REFERENCES posts(id)
            ON DELETE CASCADE
);