-- Consolidated baseline for the personal finance tracker schema.
--
-- This replaces the original V1-V8 chain (archived under db/legacy-migrations/).
-- Flyway auto-configuration was never active before Spring Boot 4's
-- spring-boot-flyway module was added, so no environment has a
-- flyway_schema_history table and none of the old migrations ever ran -- the
-- schema was built by Hibernate's ddl-auto=update. This file reproduces that
-- schema exactly so that a fresh database and an existing one converge.
--
-- Existing databases are stamped at this version via
-- spring.flyway.baseline-on-migrate and skip it. New schema changes go in V2+.

CREATE TABLE IF NOT EXISTS users (
    id         uuid                     NOT NULL,
    email      varchar(100)             NOT NULL,
    username   varchar(50)              NOT NULL,
    password   varchar(200)             NOT NULL,
    enabled    boolean                  NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (id),
    CONSTRAINT uk_users_email UNIQUE (email),
    CONSTRAINT uk_users_username UNIQUE (username)
);

CREATE TABLE IF NOT EXISTS user_roles (
    user_id uuid        NOT NULL,
    role    varchar(50) NOT NULL,
    CONSTRAINT user_roles_pkey PRIMARY KEY (user_id, role),
    CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS refresh_tokens (
    id          uuid                     NOT NULL,
    token       varchar(500)             NOT NULL,
    user_id     uuid                     NOT NULL,
    expiry_date timestamp(6) with time zone NOT NULL,
    revoked     boolean                  NOT NULL,
    created_at  timestamp(6) with time zone NOT NULL,
    CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id),
    CONSTRAINT uk_refresh_tokens_token UNIQUE (token),
    CONSTRAINT fk_refresh_tokens_user FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE TABLE IF NOT EXISTS categories (
    id      uuid         NOT NULL,
    name    varchar(100) NOT NULL,
    user_id uuid         NOT NULL,
    CONSTRAINT categories_pkey PRIMARY KEY (id),
    CONSTRAINT uk_categories_user_name UNIQUE (user_id, name),
    CONSTRAINT fk_categories_user FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE INDEX IF NOT EXISTS idx_categories_user_id
    ON categories (user_id);

CREATE TABLE IF NOT EXISTS transactions (
    id          uuid           NOT NULL,
    title       varchar(200)   NOT NULL,
    amount      numeric(19, 2) NOT NULL,
    date        date           NOT NULL,
    type        varchar(10)    NOT NULL,
    tags        varchar(500),
    category_id uuid,
    user_id     uuid           NOT NULL,
    CONSTRAINT transactions_pkey PRIMARY KEY (id),
    CONSTRAINT fk_transactions_user FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT fk_transactions_category FOREIGN KEY (category_id) REFERENCES categories (id)
);

CREATE INDEX IF NOT EXISTS idx_transactions_user_id
    ON transactions (user_id);

CREATE INDEX IF NOT EXISTS idx_transactions_user_id_type
    ON transactions (user_id, type);
