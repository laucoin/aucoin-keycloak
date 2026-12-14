FROM quay.io/keycloak/keycloak:26.8.2
LABEL org.opencontainers.image.source=https://github.com/laucoin/aucoin-keycloak
COPY --chown=keycloak:keycloak providers/ /opt/keycloak/providers/
