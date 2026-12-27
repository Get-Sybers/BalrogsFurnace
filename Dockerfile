# syntax=docker/dockerfile:1
FROM --platform=$BUILDPLATFORM golang:1.27.5-alpine AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY go.mod ./
COPY cmd ./cmd
COPY internal ./internal
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -o /hello ./cmd/hello

FROM scratch
ARG IMAGE_VERSION=v0.2.0
LABEL org.opencontainers.image.title="hello" org.opencontainers.image.version="$IMAGE_VERSION"
COPY --from=build /hello /hello
USER 65534:65534
ENTRYPOINT ["/hello", "Docker"]
