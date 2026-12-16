<#import "sgdf.ftl" as sgdf>
<#function webUrl url>
  <#return url?matches("https?://.*", "i")?then(url, "")>
</#function>
<#-- kcSanitize décode les entités HTML : une adresse nettoyée avec le message pourrait sortir de son lien. -->
<#macro legal key firstUrl secondUrl="">
  <#local firstMark = "https://sgdf.invalid/first">
  <#local secondMark = "https://sgdf.invalid/second">
  <#local text = kcSanitize(sgdf.clientMsg(key, firstMark, secondMark))>
  <p class="sgdf-footer">${text?replace(firstMark, firstUrl?esc?markup_string)?replace(secondMark, secondUrl?esc?markup_string)?no_esc}</p>
</#macro>
<#macro content>
  <#assign termsUrl = webUrl((client.attributes.tosUri)!"")>
  <#assign policyUrl = webUrl((client.attributes.policyUri)!"")>
  <#if termsUrl?has_content && policyUrl?has_content>
    <@legal "sgdfLoginLegal" termsUrl policyUrl/>
  <#elseif termsUrl?has_content>
    <@legal "sgdfLoginLegalTerms" termsUrl/>
  <#elseif policyUrl?has_content>
    <@legal "sgdfLoginLegalPolicy" policyUrl/>
  </#if>
  <#assign supportUrl = sgdf.clientMsg("sgdfSupportUrl")>
  <#if supportUrl?starts_with("https://")>
    <p class="sgdf-footer">
      <a href="${supportUrl}" target="_blank" rel="noopener noreferrer">${sgdf.clientMsg("sgdfLoginSupport")}<span class="pf-v5-screen-reader"> (${msg("sgdfNewTab")})</span></a>
    </p>
  </#if>
</#macro>
