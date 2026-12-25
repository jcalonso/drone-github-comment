# drone-github-comment

Drone plugin to add comments to a Github Issues/PRs.

Based on [jmccann/drone-github-comment](https://github.com/jmccann/drone-github-comment),
with current Go, dependencies and base image. Settings and behaviour are unchanged,
see [DOCS.md](DOCS.md).

## Build

```
go build
go test ./...
```

## Docker

The Dockerfile needs BuildKit (`docker buildx`). Build and push both architectures:

```
docker buildx build --platform linux/amd64,linux/arm64 \
  --build-arg REVISION=$(git rev-parse --short HEAD) \
  -t jcalonso/drone-github-comment:latest --push .
```

## Usage

Execute from the working directory:

```
docker run --rm \
  jcalonso/drone-github-comment --repo-owner jmccann --repo-name drone-github-comment \
  --issue-num 12 --api-key abcd1234 --message "Hello World!"
```
