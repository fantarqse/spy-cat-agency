package server

type Service interface{}

type Server struct {
	Service Service
}

func New(service Service) *Server {
	return &Server{
		Service: service,
	}
}
