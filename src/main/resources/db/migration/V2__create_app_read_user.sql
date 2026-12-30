INSERT INTO security.permissions (id, code, name, description, resource, action)
VALUES
    ('10000000-0000-4000-8000-000000000001',
     'weather_read',
     'Read weather',
     'Allows reading weather data',
     'weather',
     'READ'),
    ('10000000-0000-4000-8000-000000000002',
     'stock_read',
     'Read stock',
     'Allows reading stock data',
     'stock',
     'READ')
ON CONFLICT (code) DO NOTHING;

INSERT INTO security.roles (id, code, name, description, system_role)
VALUES (
    '20000000-0000-4000-8000-000000000001',
    'APP_READ_ONLY',
    'Application read-only',
    'Allows reading weather and stock data',
    FALSE
)
ON CONFLICT (code) DO NOTHING;

INSERT INTO security.role_permissions (role_id, permission_id)
SELECT role.id, permission.id
FROM security.roles role
CROSS JOIN security.permissions permission
WHERE role.code = 'APP_READ_ONLY'
  AND permission.code IN ('weather_read', 'stock_read')
ON CONFLICT (role_id, permission_id) DO NOTHING;

INSERT INTO security.app_users (
    id,
    username,
    email,
    password_hash,
    status
)
VALUES (
    '30000000-0000-4000-8000-000000000001',
    'appuser',
    'appuser@local',
    '$2b$12$lmRCxANMLOqZ2EmwGqDHXuRJ/W9HYo2VUgPqh8PUMrrAv7NYNRsn.',
    'ACTIVE'
)
ON CONFLICT (username) DO NOTHING;

INSERT INTO security.user_roles (user_id, role_id)
SELECT app_user.id, role.id
FROM security.app_users app_user
CROSS JOIN security.roles role
WHERE app_user.username = 'appuser'
  AND role.code = 'APP_READ_ONLY'
ON CONFLICT (user_id, role_id) DO NOTHING;
