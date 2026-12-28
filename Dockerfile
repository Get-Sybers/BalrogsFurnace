FROM --platform=$BUILDPLATFORM golang:1.27.5-alpine@sha256:8a75a689dd0c842764e6df05ff6d8a06fd2c2824f3668352f747bef28e6b39fa AS build
ARG TARGETOS TARGETARCH
WORKDIR /src
COPY go.mod ./
COPY cmd ./cmd
COPY internal ./internal
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -o /hello ./cmd/hello

FROM scratch
ARG IMAGE_VERSION=v0.1.1
LABEL org.opencontainers.image.title="hello" org.opencontainers.image.version="$IMAGE_VERSION"
COPY --from=build /hello /hello
USER 65534:65534
ENTRYPOINT ["/hello"]
