<#macro emailLayout>
<!doctype html>
<html lang="${locale.language}" dir="${(ltr)?then('ltr','rtl')}">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width">
	<meta name="color-scheme" content="light dark">
	<style>
		.sgdf-content a {
			display: inline-block;
			padding: ${properties.sgdfButtonPadding};
			border: ${properties.sgdfBorderWidth} solid ${properties.sgdfColorDefault};
			border-radius: ${properties.sgdfRadiusMd};
			background: ${properties.sgdfColorDefault};
			color: ${properties.sgdfColorOnDefault};
			font-weight: ${properties.sgdfFontWeightBold};
			text-decoration: none;
			word-break: break-word;
		}

		@media (prefers-color-scheme: dark) {
			.sgdf-page { background: ${properties.sgdfColorBgPageDark} !important; }
			.sgdf-card {
				border-color: ${properties.sgdfColorBorderDark} !important;
				background: ${properties.sgdfColorBgDefaultDark} !important;
				color: ${properties.sgdfColorTextDefaultDark} !important;
			}
			.sgdf-content a {
				border-color: ${properties.sgdfColorDefaultDark};
				background: ${properties.sgdfColorDefaultDark};
				color: ${properties.sgdfColorOnDefaultDark};
			}
			.sgdf-url { color: ${properties.sgdfColorTextDefaultDark} !important; }
			.sgdf-footer { color: ${properties.sgdfColorTextLightDark} !important; }
		}
	</style>
</head>
<body class="sgdf-page" style="margin: 0; background: ${properties.sgdfColorBgPage};">
<table role="presentation" class="sgdf-page" width="100%" cellpadding="0" cellspacing="0"
	style="
		background: ${properties.sgdfColorBgPage};
		font-family: ${properties.sgdfFontSans};
		font-size: ${properties.sgdfTextBase};
		line-height: ${properties.sgdfButtonLineHeight};
	">
<tr>
<td align="center" style="padding: ${properties.sgdfSpace4};">
	<table role="presentation" width="100%" cellpadding="0" cellspacing="0"
		style="max-width: 600px; text-align: start;">
		<tr>
			<td
				style="
					padding: ${properties.sgdfSpace2} ${properties.sgdfSpace4};
					border-radius: ${properties.sgdfRadiusLg} ${properties.sgdfRadiusLg} 0 0;
					background: ${properties.sgdfNavBg};
				">
				<table role="presentation" cellpadding="0" cellspacing="0">
					<tr>
						<#if url??>
						<td style="padding-inline-end: ${properties.sgdfSpace2}; color: ${properties.sgdfNavText};">
							<img src="${url.resourcesUrl}/img/logo.png" alt="SGDF" width="62" height="40"
								style="display: block;">
						</td>
						</#if>
						<td
							style="
								color: ${properties.sgdfNavText};
								font-size: ${properties.sgdfTextLg};
								font-weight: ${properties.sgdfFontWeightBold};
							">${realmName}</td>
					</tr>
				</table>
			</td>
		</tr>
		<tr>
			<td class="sgdf-card"
				style="
					padding: ${properties.sgdfSpace2} ${properties.sgdfSpace6};
					border: ${properties.sgdfBorderWidth} solid ${properties.sgdfColorBorder};
					border-top: 0;
					border-radius: 0 0 ${properties.sgdfRadiusLg} ${properties.sgdfRadiusLg};
					background: ${properties.sgdfColorBgDefault};
					color: ${properties.sgdfColorTextDefault};
				">
				<div class="sgdf-content">
					<#nested>
				</div>
				<#if link??>
				<p>${msg("sgdfEmailLinkHelp")}<br>
					<a class="sgdf-url" href="${link}"
						style="
							color: ${properties.sgdfColorTextDefault};
							font-size: ${properties.sgdfTextXs};
							word-break: break-all;
						">${link}</a></p>
				</#if>
			</td>
		</tr>
		<tr>
			<td class="sgdf-footer" align="center"
				style="
					padding: ${properties.sgdfSpace4};
					color: ${properties.sgdfColorTextLight};
					font-size: ${properties.sgdfTextXs};
				">
				${msg("sgdfEmailFooter", realmName)}
			</td>
		</tr>
	</table>
</td>
</tr>
</table>
</body>
</html>
</#macro>
