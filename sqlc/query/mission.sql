-- name: CreateMission :one
INSERT INTO mission (
    cat_id,  
    completed
) VALUES (
    $1, $2
) RETURNING id;

-- name: CreateMissionTarget :exec
INSERT INTO mission_target (
    mission_id,
    target_id
) VALUES (
    $1, $2
);

-- name: GetMission :one
SELECT * FROM mission
WHERE id = $1 LIMIT 1;

-- name: ListMissions :many
SELECT * FROM mission ORDER BY id;

-- name: PatchMission :exec
UPDATE mission
SET cat_id = $2
WHERE id = $1;

-- name: CompleteMission :exec
UPDATE mission
SET completed = true 
WHERE id = $1;

-- name: DeleteMission :exec
DELETE FROM mission WHERE id = $1;
