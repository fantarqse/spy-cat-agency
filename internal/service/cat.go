package service

import (
	"context"

	"github.com/fantarqse/spy-cat-agency/internal/model"
	"github.com/fantarqse/spy-cat-agency/internal/storage"
)

func (s *Service) CreateCat(ctx context.Context, cat model.Cat) (int, error) {
	arg := storage.CreateCatParams{
		Name:             cat.Name,
		Breed:            cat.Breed,
		ExperienceMonths: int32(cat.Experience),
		Salary:           int32(cat.Salary),
	}

	id, err := s.storage.CreateCat(ctx, arg)
	if err != nil {
		return 0, err
	}

	return int(id), nil
}

func (s *Service) GetCat(ctx context.Context, id int) (model.Cat, error) {
	var cat model.Cat

	c, err := s.storage.GetCat(ctx, int32(id))
	if err != nil {
		return model.Cat{}, err
	}

	return cat, nil
}

func (s *Service) ListCats(ctx context.Context) {}

func (s *Service) PatchCatSalary(ctx context.Context, salary int) {}

func (s *Service) DeleteCat(ctx context.Context, id int) {}
