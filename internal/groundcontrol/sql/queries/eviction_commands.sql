-- name: CreateEvictionCommand :one
INSERT INTO eviction_commands (satellite_id, selector_type, selector, created_by)
VALUES ($1, $2, $3, $4)
RETURNING *;

-- name: ListEvictionCommandsBySatellite :many
SELECT * FROM eviction_commands
WHERE satellite_id = $1
ORDER BY created_at DESC;

-- name: GetPendingEvictionCommands :many
SELECT * FROM eviction_commands
WHERE satellite_id = $1 AND status = 'pending'
ORDER BY created_at ASC;

-- name: CompleteEvictionCommand :exec
UPDATE eviction_commands
SET status = 'completed', completed_at = NOW(), error = NULL
WHERE id = $1;

-- name: FailEvictionCommand :exec
UPDATE eviction_commands
SET status = 'failed', completed_at = NOW(), error = $2
WHERE id = $1;