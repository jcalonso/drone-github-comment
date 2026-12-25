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

ARG REVISION=dev
LABEL org.opencontainers.image.title="drone-github-comment" \
      org.opencontainers.image.description="Drone plugin to add comments to GitHub issues and pull requests" \
      org.opencontainers.image.source="https://github.com/jcalonso/drone-github-comment" \
      org.opencontainers.image.url="https://hub.docker.com/r/jcalonso/drone-github-comment" \
      org.opencontainers.image.documentation="https://github.com/jcalonso/drone-github-comment/blob/master/DOCS.md" \
      org.opencontainers.image.revision="${REVISION}"

ENTRYPOINT ["/bin/drone-github-comment"]
