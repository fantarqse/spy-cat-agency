package server

import (
	"context"

	"github.com/fantarqse/spy-cat-agency/internal/model"
)

type Service interface {
	// Cat
	CreateCat(ctx context.Context, cat model.Cat) (int, error)
	GetCat(ctx context.Context, id int) (model.Cat, error)
	ListCats(ctx context.Context) ([]model.Cat, error)
	PatchCatSalary(ctx context.Context, salary int)
	DeleteCat(ctx context.Context, id int)

	// Mission
}

type Server struct {
	Service Service
}

func New(service Service) *Server {
	return &Server{
		Service: service,
	}
}

func (s *Server) Serve() error {
	return nil
}
