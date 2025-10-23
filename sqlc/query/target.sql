-- name: CreateTarget :one
INSERT INTO target (
    name,
    country,
    note,
    completed
) VALUES (
    $1, $2, $3, $4
) RETURNING id;

-- name: GetTarget :one
SELECT * FROM target
WHERE id = $1 LIMIT 1;

-- name: ListTargets :many
SELECT * FROM target ORDER BY id;

-- name: PatchTarget :exec
UPDATE target
SET note = $2
WHERE id = $1;

-- name: CompleteTarget :exec
UPDATE target
SET completed = true 
WHERE id = $1;

-- name: DeleteTarget :exec
DELETE FROM target WHERE id = $1; 
