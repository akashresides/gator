-- +goose Up
CREATE TABLE posts (
    id UUID PRIMARY KEY,
    created_at timestamp not null,
    updated_at timestamp not null,
    title text not null,
    url varchar(500) unique not null,
    description text,
    published_at timestamp,
    feed_id UUID not null REFERENCES feeds(id) ON DELETE CASCADE
);

-- +goose Down
DROP TABLE posts;
