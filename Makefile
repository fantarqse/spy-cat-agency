sqlc:
	sqlc generate -f sqlc/sqlc.yaml

run:
	go run cmd/main.go

.PHONY: sqlc run
