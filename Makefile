postgres:
	docker run --name spy-cat-agency-postgres -p 5436:5432 -e POSTGRES_USER=postgres -e POSTGRES_PASSWORD=postgres -d postgres

dbclient:
	docker run -it --rm --network mynetwork -e PGPASSWORD=postgres postgres psql -h spy-cat-agency-postgres -p 5432 -U postgres

sqlc:
	sqlc generate -f sqlc/sqlc.yaml

run:
	go run cmd/main.go

.PHONY: postgres dbclient sqlc run
