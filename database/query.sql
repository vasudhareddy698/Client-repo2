CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,

    username VARCHAR(50) NOT NULL UNIQUE,

    password_hash TEXT NOT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
``
ALTER TABLE users
ADD CONSTRAINT username_length_check
CHECK (length(username) >= 3);

ALTER TABLE users
ADD CONSTRAINT password_length_check
CHECK (length(password_hash) >= 60);

CREATE INDEX idx_users_username
ON users (username);

INSERT INTO users (username, password_hash)
VALUES (
  'vasudha',
  '$2y$10$abcdefgHashGeneratedByPasswordHash'
);

password_hash($password, PASSWORD_DEFAULT);
``

SELECT id, password_hash, is_active
FROM users
WHERE username = $1;

password_verify($inputPassword, $storedHash);
``

CREATE TABLE login_attempts (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    success BOOLEAN NOT NULL,
    ip_address INET,
    attempted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
``

ALTER TABLE users
ADD COLUMN email VARCHAR(255) UNIQUE;