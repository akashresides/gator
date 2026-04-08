-- +goose Up
CREATE TABLE users (
	id UUID PRIMARY KEY,
	created_at timestamp not null,
	updated_at timestamp not null,
	name varchar(50) unique not null
);

-- +goose Down
DROP TABLE users;
