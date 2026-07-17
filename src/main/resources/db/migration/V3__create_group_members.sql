CREATE TABLE group_members
(
    id BIGSERIAL PRIMARY KEY,

    group_id BIGINT NOT NULL,

    user_id BIGINT NOT NULL,

    created_at TIMESTAMP NOT NULL,

    updated_at TIMESTAMP NOT NULL,

    version BIGINT NOT NULL DEFAULT 0,

    CONSTRAINT fk_group_members_group
        FOREIGN KEY (group_id)
            REFERENCES groups(id)
            ON DELETE CASCADE,

    CONSTRAINT fk_group_members_user
        FOREIGN KEY (user_id)
            REFERENCES users(id)
            ON DELETE CASCADE,

    CONSTRAINT uk_group_member
        UNIQUE(group_id, user_id)
);