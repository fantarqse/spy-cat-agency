-- name: CreateCat :one
INSERT INTO cat (
    name, 
    breed, 
    experience_months, 
    salary
) VALUES (
    $1, $2, $3, $4
) RETURNING id;

-- name: GetCat :one
SELECT * FROM cat
WHERE id = $1 LIMIT 1;

-- name: LisCats :many
SELECT * FROM cat ORDER BY id;

-- name: PatchCat :exec
UPDATE cat
SET salary = $2
WHERE id = $1;

-- name: DeleteCat :exec
DELETE FROM cat WHERE id = $1;
