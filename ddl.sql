-- Table: mode
CREATE TABLE mode (
    mode_id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL -- "single or double, indicate match mode"
);

-- Table: user
CREATE TABLE "user" (
    user_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR NOT NULL,
    code_name VARCHAR NOT NULL,
    photo VARCHAR,
    match_played INT DEFAULT 0,
    win INT DEFAULT 0,
    lose INT DEFAULT 0,
    create_at TIMESTAMP NOT NULL
);

-- Table: admin
CREATE TABLE admin (
    admin_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES "user"(user_id)
);

-- Table: elo
CREATE TABLE elo (
    elo_id BIGSERIAL PRIMARY KEY,
    rating INT NOT NULL,
    user_id BIGINT NOT NULL REFERENCES "user"(user_id),
    mode_id INT NOT NULL REFERENCES mode(mode_id)
);

-- Table: match
CREATE TABLE match (
    match_id BIGSERIAL PRIMARY KEY,
    created_at TIMESTAMP NOT NULL,
    mode_id INT NOT NULL REFERENCES mode(mode_id)
);

-- Table: match_detail
CREATE TABLE match_detail (
    match_detail_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES "user"(user_id),
    elo_before INT NOT NULL,
    elo_after INT NOT NULL,
    elo_delta INT NOT NULL, -- "the diff of elo_after and elo_before"
    team INT NOT NULL, -- "0 or 1, indicates player side in singles or doubles match"
    score INT NOT NULL,
    match_id BIGINT NOT NULL REFERENCES match(match_id)
);
