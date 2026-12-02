.PHONY: build test lint check dev clean

build:
	CGO_ENABLED=0 go build -buildvcs=true -o dictionary .

test:
	go test ./...

lint:
	golangci-lint run ./...

# Run before committing.
check: test lint

dev:
	go run ./cmd/devserver

clean:
	rm -f dictionary
