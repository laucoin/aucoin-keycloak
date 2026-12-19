#!/bin/sh
set -eu

SGDF_SOURCE=node_modules/@sgdf/ui/dist
SGDF_TARGET=themes/sgdf/common/resources/sgdf-ui
AUCOIN_SOURCE=node_modules/@laucoin/aucoin-design-system
AUCOIN_TARGET=themes/aucoin/common/resources/aucoin-design-system
SOURCE_DARK_SELECTOR='\[data-theme="dark"]'
KEYCLOAK_DARK_SELECTOR='.pf-v5-theme-dark'

copy_dark_css() {
	grep -q "$SOURCE_DARK_SELECTOR" "$1" || { echo "✖ $SOURCE_DARK_SELECTOR not found in $1" >&2; exit 1; }
	sed "s|$SOURCE_DARK_SELECTOR|$KEYCLOAK_DARK_SELECTOR|" "$1" > "$2"
}

rm -rf "$SGDF_TARGET" "$AUCOIN_TARGET"

mkdir -p "$SGDF_TARGET/styles" "$SGDF_TARGET/icons"
cp "$SGDF_SOURCE/styles/fonts.css" "$SGDF_SOURCE/styles/tokens.css" "$SGDF_TARGET/styles/"
cp "$SGDF_SOURCE/icons/sgdf-picto/logo-symbole.svg" "$SGDF_SOURCE/icons/solid/mountain.svg" "$SGDF_TARGET/icons/"
cp -R "$SGDF_SOURCE/assets" "$SGDF_TARGET/"
sed -e 's|<svg [^>]*><symbol id=[^ ]* |<svg |' -e 's|</symbol>||' \
	"$SGDF_SOURCE/icons/sgdf-picto/logo-symbole.svg" > "$SGDF_TARGET/icons/logo.svg"

mkdir -p "$AUCOIN_TARGET/css" "$AUCOIN_TARGET/theme" "$AUCOIN_TARGET/svg/light" "$AUCOIN_TARGET/svg/dark"
cp "$AUCOIN_SOURCE/../aucoin-design-tokens/css/tokens.css" "$AUCOIN_TARGET/css/"
copy_dark_css "$AUCOIN_SOURCE/../aucoin-design-tokens/css/dark.css" "$AUCOIN_TARGET/css/dark.css"
cp -R "$AUCOIN_SOURCE/../aucoin-design-tokens/fonts" "$AUCOIN_TARGET/"
for mode in light dark; do
	cp "$AUCOIN_SOURCE/../aucoin-design-tokens/svg/$mode/aucoin.svg" \
		"$AUCOIN_SOURCE/../aucoin-design-tokens/svg/$mode/aucoin-on-fill.svg" "$AUCOIN_TARGET/svg/$mode/"
done
cp "$AUCOIN_SOURCE/dist/theme/theme.css" "$AUCOIN_SOURCE/dist/theme/light.css" "$AUCOIN_TARGET/theme/"
copy_dark_css "$AUCOIN_SOURCE/dist/theme/dark.css" "$AUCOIN_TARGET/theme/dark.css"

mkdir -p themes/aucoin/email/resources/img
cp "$AUCOIN_SOURCE/../aucoin-design-tokens/png/light/aucoin-on-fill.png" themes/aucoin/email/resources/img/logo.png
