FROM node:26-alpine AS themes
RUN apk add --no-cache zip && npm install --global pnpm
WORKDIR /build
COPY .npmrc copy-sources.sh package.json pnpm-lock.yaml pnpm-workspace.yaml ./
COPY themes/ themes/
RUN echo '//npm.pkg.github.com/:_authToken=${NODE_AUTH_TOKEN}' > ~/.npmrc
RUN --mount=type=secret,id=node_auth_token,env=NODE_AUTH_TOKEN,required=true pnpm install --frozen-lockfile
COPY META-INF/ jar/META-INF/
RUN cp -R themes jar/theme && cd jar && zip -qr ../aucoin-keycloak-themes.jar .

FROM quay.io/keycloak/keycloak:26.8.4-1
LABEL org.opencontainers.image.source=https://github.com/laucoin/aucoin-keycloak
ENV KC_SPI_THEME__DEFAULT=aucoin
ENV KC_SPI_THEME__WELCOME_THEME=keycloak
COPY --from=themes --chown=keycloak:keycloak /build/aucoin-keycloak-themes.jar /opt/keycloak/providers/
