tidy:
	@go mod tidy 

run:
	@go run cmd/main.go
	
build:
	@go build -o diagos cmd/main.go