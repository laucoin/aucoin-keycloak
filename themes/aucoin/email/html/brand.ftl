<#assign logoName = msg("aucoinEmailLogo")>
<#assign logo = {
	"alt": realmName?lower_case?contains(logoName?lower_case)?then("", logoName),
	"width": "32",
	"height": "32"
}>
<#assign style = {
	"font": properties.aucoinFontFamilyText,
	"textSize": properties.aucoinFontSizeMedium,
	"smallSize": properties.aucoinFontSizeSmall,
	"headerSize": properties.aucoinFontSizeMedium,
	"lineHeight": properties.aucoinFontLineHeightNormal,
	"boldWeight": properties.aucoinFontWeightBold,
	"spaceSmall": properties.aucoinSpace2,
	"spaceMedium": properties.aucoinSpace4,
	"spaceLarge": properties.aucoinSpace6,
	"borderWidth": properties.aucoinBorderWidthDefault,
	"cardRadius": properties.aucoinRadiusLarge,
	"buttonRadius": properties.aucoinRadiusMedium,
	"buttonPadding": properties.aucoinButtonPadding,
	"headerBackground": properties.aucoinColorRoleTealFill,
	"headerText": properties.aucoinColorRoleOnFill
}>
<#assign light = {
	"page": properties.aucoinColorBackgroundDefault,
	"card": properties.aucoinColorBackgroundDefault,
	"border": properties.aucoinColorBorderDefault,
	"text": properties.aucoinColorTextPrimary,
	"footer": properties.aucoinColorTextSecondary,
	"button": properties.aucoinColorRoleTealFill,
	"buttonText": properties.aucoinColorRoleOnFill,
	"link": properties.aucoinColorRoleTealOnSurface
}>
<#assign dark = {
	"page": properties.aucoinColorBackgroundDefaultDark,
	"card": properties.aucoinColorBackgroundDefaultDark,
	"border": properties.aucoinColorBorderDefaultDark,
	"text": properties.aucoinColorTextPrimaryDark,
	"footer": properties.aucoinColorTextSecondaryDark,
	"button": properties.aucoinColorRoleTealFillDark,
	"buttonText": properties.aucoinColorRoleOnFillDark,
	"link": properties.aucoinColorRoleTealOnSurfaceDark
}>
