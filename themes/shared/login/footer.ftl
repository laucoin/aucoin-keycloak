<#import "client-message.ftl" as clientMessage>
<#function webUrl url>
  <#return url?matches("https?://.*", "i")?then(url, "")>
</#function>
<#-- kcSanitize décode les entités HTML : une adresse nettoyée avec le message pourrait sortir de son lien. -->
<#macro legal key firstUrl secondUrl="">
  <#local firstMark = "https://link.invalid/first">
  <#local secondMark = "https://link.invalid/second">
  <#local text = kcSanitize(clientMessage.text(key, firstMark, secondMark))>
  <p class="login-footer">${text?replace(firstMark, firstUrl?esc?markup_string)?replace(secondMark, secondUrl?esc?markup_string)?no_esc}</p>
</#macro>
<#macro content>
  <#assign termsUrl = webUrl((client.attributes.tosUri)!"")>
  <#assign policyUrl = webUrl((client.attributes.policyUri)!"")>
  <#if termsUrl?has_content && policyUrl?has_content>
    <@legal "LoginLegal" termsUrl policyUrl/>
  <#elseif termsUrl?has_content>
    <@legal "LoginLegalTerms" termsUrl/>
  <#elseif policyUrl?has_content>
    <@legal "LoginLegalPolicy" policyUrl/>
  </#if>
  <#assign supportUrl = clientMessage.text("SupportUrl")>
  <#if supportUrl?starts_with("https://")>
    <p class="login-footer">
      <a href="${supportUrl}" target="_blank" rel="noopener noreferrer">${clientMessage.text("LoginSupport")}<span class="pf-v5-screen-reader"> (${msg(properties.messagePrefix + "NewTab")})</span></a>
    </p>
  </#if>
</#macro>
