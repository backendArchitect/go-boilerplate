-- +goose Up
-- The API stores emails lowercased, but only the app enforced that, so a row
-- inserted any other way could duplicate an account by case. This makes the
-- database reject it too. The plain UNIQUE (email) stays: it is the index
-- GetUserByEmail uses.
CREATE UNIQUE INDEX users_email_lower_key ON users (lower(email));

-- +goose Down
DROP INDEX users_email_lower_key;
