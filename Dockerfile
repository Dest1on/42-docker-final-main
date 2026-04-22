FROM golang:1.22 AS builder

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o /out/parcel-app .

FROM alpine:3.20

WORKDIR /app

COPY --from=builder /out/parcel-app /app/parcel-app
COPY --from=builder /src/tracker.db /app/tracker.db

CMD ["/app/parcel-app"]
