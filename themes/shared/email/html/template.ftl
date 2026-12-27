<#import "brand.ftl" as brand>
<#macro emailLayout>
<!doctype html>
<html lang="${locale.language}" dir="${(ltr)?then('ltr','rtl')}">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width">
	<meta name="color-scheme" content="light dark">
	<style>
		.email-content a {
			display: inline-block;
			padding: ${brand.style.buttonPadding};
			border: ${brand.style.borderWidth} solid ${brand.light.button};
			border-radius: ${brand.style.buttonRadius};
			background: ${brand.light.button};
			color: ${brand.light.buttonText};
			font-weight: ${brand.style.buttonWeight};
			text-decoration: none;
			word-break: break-word;
		}

		@media (prefers-color-scheme: dark) {
			.email-page { background: ${brand.dark.page} !important; }
			.email-card {
				border-color: ${brand.dark.border} !important;
				background: ${brand.dark.card} !important;
				color: ${brand.dark.text} !important;
			}
			.email-content a {
				border-color: ${brand.dark.button};
				background: ${brand.dark.button};
				color: ${brand.dark.buttonText};
			}
			.email-url { color: ${brand.dark.link} !important; }
			.email-footer { color: ${brand.dark.footer} !important; }
		}
	</style>
</head>
<body class="email-page" style="margin: 0; background: ${brand.light.page};">
<table role="presentation" class="email-page" width="100%" cellpadding="0" cellspacing="0"
	style="
		background: ${brand.light.page};
		font-family: ${brand.style.font};
		font-size: ${brand.style.textSize};
		line-height: ${brand.style.lineHeight};
	">
<tr>
<td align="center" style="padding: ${brand.style.spaceMedium};">
	<table role="presentation" width="100%" cellpadding="0" cellspacing="0"
		style="max-width: 600px; text-align: start;">
		<tr>
			<td
				style="
					padding: ${brand.style.spaceSmall} ${brand.style.spaceMedium};
					border-radius: ${brand.style.cardRadius} ${brand.style.cardRadius} 0 0;
					background: ${brand.style.headerBackground};
				">
				<table role="presentation" cellpadding="0" cellspacing="0">
					<tr>
						<#if url??>
						<td style="padding-inline-end: ${brand.style.spaceSmall}; color: ${brand.style.headerText};">
							<img src="${url.resourcesUrl}/img/logo.png" alt="${brand.logo.alt}"
								width="${brand.logo.width}" height="${brand.logo.height}"
								style="display: block;">
						</td>
						</#if>
						<td
							style="
								color: ${brand.style.headerText};
								font-size: ${brand.style.headerSize};
								font-weight: ${brand.style.headerWeight};
							">${realmName}</td>
					</tr>
				</table>
			</td>
		</tr>
		<tr>
			<td class="email-card"
				style="
					padding: ${brand.style.spaceSmall} ${brand.style.spaceLarge};
					border: ${brand.style.borderWidth} solid ${brand.light.border};
					border-top: 0;
					border-radius: 0 0 ${brand.style.cardRadius} ${brand.style.cardRadius};
					background: ${brand.light.card};
					color: ${brand.light.text};
				">
				<div class="email-content">
					<#nested>
				</div>
				<#if link??>
				<p>${msg(properties.messagePrefix + "EmailLinkHelp")}<br>
					<a class="email-url" href="${link}"
						style="
							color: ${brand.light.link};
							font-size: ${brand.style.smallSize};
							word-break: break-all;
						">${link}</a></p>
				</#if>
			</td>
		</tr>
		<tr>
			<td class="email-footer" align="center"
				style="
					padding: ${brand.style.spaceMedium};
					color: ${brand.light.footer};
					font-size: ${brand.style.smallSize};
				">
				${msg(properties.messagePrefix + "EmailFooter", realmName)}
			</td>
		</tr>
	</table>
</td>
</tr>
</table>
</body>
</html>
</#macro>
