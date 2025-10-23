package service

type Storage interface{}

type Service struct {
	Storage Storage
}

func New(storage Storage) *Service {
	return &Service{
		Storage: storage,
	}
}
