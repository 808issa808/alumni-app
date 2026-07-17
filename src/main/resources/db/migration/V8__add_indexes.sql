CREATE INDEX idx_posts_author
    ON posts(author_id);

CREATE INDEX idx_posts_event
    ON posts(event_id);

CREATE INDEX idx_comments_post
    ON comments(post_id);

CREATE INDEX idx_comments_author
    ON comments(author_id);

CREATE INDEX idx_events_creator
    ON events(created_by);

CREATE INDEX idx_group_members_group
    ON group_members(group_id);

CREATE INDEX idx_group_members_user
    ON group_members(user_id);

CREATE INDEX idx_users_role
    ON users(role);

CREATE INDEX idx_users_graduation_year
    ON users(graduation_year);

CREATE INDEX idx_event_registration_event
    ON event_registrations(event_id);

CREATE INDEX idx_event_registration_user
    ON event_registrations(user_id);