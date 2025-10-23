package service

import "github.com/fantarqse/spy-cat-agency/internal/storage"

type Service struct {
	storage storage.Querier
}

func New(storage storage.Querier) *Service {
	return &Service{
		storage: storage,
	}
}
