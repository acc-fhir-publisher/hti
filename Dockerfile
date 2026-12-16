# syntax=docker/dockerfile:1
# Builds the HTI FHIR IG (SUSHI + HL7 IG Publisher) and serves the output with nginx.
#   docker build -t hti-fhir-ig .
#   docker run --rm -p 8080:8080 hti-fhir-ig      -> http://localhost:8080
# Behind a TLS-intercepting proxy drop the CA bundle(s) into ./certs/*.crt (gitignored).

ARG PUBLISHER_VERSION=latest

FROM eclipse-temurin:17-jdk AS build
ARG PUBLISHER_VERSION
ENV DEBIAN_FRONTEND=noninteractive

# Optional corporate CAs -> OS store, Java truststore and Node
COPY certs/ /usr/local/share/ca-certificates/extra/
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl gnupg ruby-full build-essential \
 && update-ca-certificates \
 && for f in /usr/local/share/ca-certificates/extra/*.crt; do \
      [ -f "$f" ] && keytool -importcert -noprompt -cacerts -storepass changeit -alias "$(basename $f)" -file "$f" || true; \
    done \
 && curl -fsSL https://deb.nodesource.com/setup_20.x | bash - \
 && apt-get install -y --no-install-recommends nodejs \
 && npm install -g fsh-sushi \
 && gem install jekyll --no-document \
 && rm -rf /var/lib/apt/lists/*
ENV NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt

WORKDIR /ig
RUN mkdir -p input-cache \
 && if [ "$PUBLISHER_VERSION" = "latest" ]; then \
      URL=https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar; \
    else \
      URL=https://github.com/HL7/fhir-ig-publisher/releases/download/$PUBLISHER_VERSION/publisher.jar; \
    fi \
 && curl -fsSL -o input-cache/publisher.jar "$URL"

COPY . .
RUN sushi -s . \
 && java -Xmx4g -jar input-cache/publisher.jar -ig . -no-sushi \
 && cp output/full-ig.zip output/en/full-ig.zip \
 && test -f output/en/index.html

FROM nginxinc/nginx-unprivileged:alpine AS site
COPY --from=build /ig/output /usr/share/nginx/html
EXPOSE 8080
