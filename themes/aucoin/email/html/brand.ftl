<#assign logoName = msg("aucoinEmailLogo")>
<#assign logo = {
	"alt": realmName?lower_case?contains(logoName?lower_case)?then("", logoName),
	"width": properties.aucoinSizeLogo?remove_ending("px"),
	"height": properties.aucoinSizeLogo?remove_ending("px")
}>
<#assign style = {
	"font": properties.aucoinFontFamilyText,
	"textSize": properties.aucoinFontSizeSmall,
	"smallSize": properties.aucoinFontSizeXSmall,
	"headerSize": properties.aucoinFontSizeSmall,
	"lineHeight": properties.aucoinFontLineHeightNormal,
	"headerWeight": properties.aucoinFontWeightSemibold,
	"buttonWeight": properties.aucoinFontWeightMedium,
	"spaceSmall": properties.aucoinSpace2,
	"spaceMedium": properties.aucoinSpace4,
	"spaceLarge": properties.aucoinSpace6,
	"borderWidth": properties.aucoinBorderWidthDefault,
	"cardRadius": properties.aucoinRadiusMedium,
	"buttonRadius": properties.aucoinRadiusSmall,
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
