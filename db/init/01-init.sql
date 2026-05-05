-- Schema

CREATE SCHEMA quiz;

-- Users

CREATE ROLE appuser WITH LOGIN PASSWORD 'appuser';

-- Tables

CREATE TABLE quiz.users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE quiz.collections (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES quiz.users(id),
    created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    collection JSONB NOT NULL
);

-- Permissions

GRANT USAGE ON SCHEMA quiz TO appuser;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA quiz TO appuser;

-- Future tables permissions

ALTER DEFAULT PRIVILEGES IN SCHEMA app
    GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO appuser;
