-- +goose Up
CREATE TABLE feed_follows (
	id UUID PRIMARY KEY,
	created_at timestamp not null,
	updated_at timestamp not null,
	user_id UUID not null REFERENCES users(id) ON DELETE CASCADE,
	feed_id UUID not null REFERENCES feeds(id) ON DELETE CASCADE,
	UNIQUE(user_id, feed_id)
);

-- +goose Down
DROP TABLE feed_follows;
