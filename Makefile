postgres:
	docker run --name spy-cat-agency-postgres -p 5436:5432 -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -d postgres

dbclient:
	docker run -it --rm --network mynetwork -e PGPASSWORD=postgres postgres psql -h spy-cat-agency-postgres -p 5432 -U postgres

createdb:
	docker exec -it spy-cat-agency-postgres createdb --username=postgres --owner=postgres spy-cat-agency

dropdb:
	docker exec -it spy-cat-agency-postgres dropdb --username=postgres spy-cat-agency

migrateup:
	migrate -path ./sqlc/migration/ -database "postgresql://postgres:postgres@localhost:5436/spy-cat-agency?sslmode=disable" -verbose up

migratedown:
	migrate -path ./sqlc/migration/ -database "postgresql://postgres:postgres@localhost:5436/spy-cat-agency?sslmode=disable" -verbose down

sqlc:
	sqlc generate -f sqlc/sqlc.yaml

run:
	go run cmd/main.go

.PHONY: postgres dbclient createdb dropdb migrateup migratedown sqlc run
