<#import "sgdf.ftl" as sgdf>
<#macro content>
  <#assign termsUrl = (client.attributes.tosUri)!"">
  <#assign policyUrl = (client.attributes.policyUri)!"">
  <#if termsUrl?has_content && policyUrl?has_content>
    <p class="sgdf-footer">${kcSanitize(sgdf.clientMsg("sgdfLoginLegal", termsUrl, policyUrl))?no_esc}</p>
  <#elseif termsUrl?has_content>
    <p class="sgdf-footer">${kcSanitize(sgdf.clientMsg("sgdfLoginLegalTerms", termsUrl))?no_esc}</p>
  <#elseif policyUrl?has_content>
    <p class="sgdf-footer">${kcSanitize(sgdf.clientMsg("sgdfLoginLegalPolicy", policyUrl))?no_esc}</p>
  </#if>
  <#assign supportUrl = sgdf.clientMsg("sgdfSupportUrl")>
  <#if supportUrl?starts_with("https://")>
    <p class="sgdf-footer">
      <a href="${supportUrl}" target="_blank" rel="noopener noreferrer">${sgdf.clientMsg("sgdfLoginSupport")}<span class="pf-v5-screen-reader"> (${msg("sgdfNewTab")})</span></a>
    </p>
  </#if>
</#macro>
