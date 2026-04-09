FROM golang:1.25-alpine AS build

RUN apk add --no-cache bash git make

WORKDIR /src
COPY . .
RUN make build

FROM alpine:3.20

RUN apk add --no-cache ca-certificates

COPY --from=build /src/bin/gog /usr/local/bin/gog

ENTRYPOINT ["gog"]
