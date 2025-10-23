package main

import (
	"database/sql"
	"fmt"

	"github.com/fantarqse/spy-cat-agency/internal/server"
	"github.com/fantarqse/spy-cat-agency/internal/service"
	"github.com/fantarqse/spy-cat-agency/internal/storage"
)

func main() {
	conn, _ := sql.Open("", "")
	storage := storage.New(conn)
	service := service.New(storage)
	server := server.New(service)

	server.Serve()

	fmt.Println("work in progress...")
}
