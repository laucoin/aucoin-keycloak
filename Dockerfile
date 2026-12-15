FROM node:26-alpine AS themes
RUN apk add --no-cache zip && npm install --global pnpm
WORKDIR /build
COPY .npmrc package.json pnpm-lock.yaml ./
COPY themes/ themes/
RUN pnpm install --frozen-lockfile
COPY META-INF/ jar/META-INF/
RUN cp -R themes jar/theme && cd jar && zip -qr ../aucoin-keycloak-themes.jar .

FROM quay.io/keycloak/keycloak:26.8.2
LABEL org.opencontainers.image.source=https://github.com/laucoin/aucoin-keycloak
COPY --from=themes --chown=keycloak:keycloak /build/aucoin-keycloak-themes.jar /opt/keycloak/providers/
