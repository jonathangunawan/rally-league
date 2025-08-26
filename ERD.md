---
title: rally-league
---

erDiagram
    user ||--o{ match_detail : play
    match ||--|{ match_detail : contains
    mode ||--o| match : has
    user ||--o| admin : act
    user ||--|| elo : has
    elo ||--|{ mode : has

    user {
        BIGSERIAL user_id PK
        VARCHAR full_name
        VARCHAR code_name
        VARCHAR photo
        INT match_played
        INT win
        INT lose
        DATETIME create_at
    }

    elo {
        BIGSERIAL elo_id PK
        INT rating
        BIGINT user_id FK
        INT mode_id FK
    }

    admin {
        BIGSERIAL admin_id PK
        BIGINT user_id
    }

    mode {
        SERIAL mode_id PK
        VARCHAR name "single or double, indicate match mode"
    }

    match{
        BIGSERIAL match_id PK
        DATETIME created_at
        INT mode_id FK
    }
    
    match_detail {
        BIGSERIAL match_detail_id PK
        BIGINT user_id
        INT elo_before
        INT elo_after
        INT elo_delta "the diff of elo_after and elo_before"
        INT team "0 or 1, indicates player side in singles or doubles match"
        INT score
        BIGINT match_id FK
    }
