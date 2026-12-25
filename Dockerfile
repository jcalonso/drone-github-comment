# Docker image for the Drone GitHub comment plugin
#
#     docker build -t jcalonso/drone-github-comment .

#
# Run tests and build binary (compiled natively, cross-compiled for the target)
#
FROM --platform=$BUILDPLATFORM golang:1.27-alpine AS builder

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .

ENV CGO_ENABLED=0
ARG REVISION=dev
ARG TARGETOS TARGETARCH

RUN go test ./...
RUN GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -ldflags "-s -w -X main.revision=${REVISION}" -o /drone-github-comment .

#
# Build the image
#
FROM alpine:3.25

RUN apk upgrade --no-cache && apk add --no-cache ca-certificates

COPY --from=builder /drone-github-comment /bin/drone-github-comment

ENTRYPOINT ["/bin/drone-github-comment"]
