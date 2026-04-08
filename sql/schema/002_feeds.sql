-- +goose Up
CREATE TABLE feeds (
	id UUID PRIMARY KEY,
	created_at timestamp not null,
	updated_at timestamp not null,
	name varchar(255) not null,
	url varchar(500) unique not null,
	user_id UUID not null REFERENCES users(id) ON DELETE CASCADE
);

-- +goose Down
DROP TABLE feeds;
