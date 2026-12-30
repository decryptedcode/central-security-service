CREATE TABLE security.refresh_tokens (
    id UUID PRIMARY KEY,
    token_hash VARCHAR(64) NOT NULL,
    user_id UUID NOT NULL,
    family_id UUID NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    CONSTRAINT uk_refresh_tokens_token_hash UNIQUE (token_hash),
    CONSTRAINT fk_refresh_tokens_user FOREIGN KEY (user_id)
        REFERENCES security.app_users(id) ON DELETE CASCADE
);

CREATE INDEX idx_refresh_tokens_family_id ON security.refresh_tokens(family_id);
CREATE INDEX idx_refresh_tokens_user_id ON security.refresh_tokens(user_id);
