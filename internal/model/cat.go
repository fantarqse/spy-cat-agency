package model

import (
	"time"

	"github.com/fantarqse/spy-cat-agency/internal/storage"
)

type Cat struct {
	ID         int
	Name       string
	Breed      string
	Experience int
	Salary     int
	CreatedAt  time.Time
	UpdatedAt  time.Time
}

func (c *Cat) CastStorageModel(cat storage.Cat) {
	c.ID = int(cat.ID)
	c.Name = cat.Name
	c.Breed = cat.Breed
	c.Experience = int(cat.ExperienceMonths)
	c.Salary = int(cat.ExperienceMonths)
}
