# drone-github-comment

Drone plugin to add comments to a Github Issues/PRs.

Based on [jmccann/drone-github-comment](https://github.com/jmccann/drone-github-comment),
with current Go, dependencies and base image. Settings and behaviour are unchanged,
see [DOCS.md](https://github.com/jcalonso/drone-github-comment/blob/master/DOCS.md).

* Source: https://github.com/jcalonso/drone-github-comment
* Image: https://hub.docker.com/r/jcalonso/drone-github-comment (`linux/amd64`, `linux/arm64`)

## Use in Drone

```yaml
steps:
  - name: github-comment
    image: jcalonso/drone-github-comment
    settings:
      api_key:
        from_secret: github_token
      message: Hello World!
      update: true
    when:
      event: pull_request
```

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
