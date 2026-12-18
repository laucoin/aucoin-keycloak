<#import "client-message.ftl" as clientMessage>
<#macro header>
  <header id="kc-header" class="pf-v5-c-login__header sgdf-header">
    <div class="sgdf-header__app">
      <svg class="sgdf-header__logo" viewBox="0 0 85.04 55.26" aria-hidden="true">
        <use href="${url.resourcesPath}/sgdf-ui/icons/logo-symbole.svg#logo-symbole"/>
      </svg>
      <#if client?? && client.name?has_content>
        <div class="sgdf-header__client">
          <strong>${advancedMsg(client.name)}</strong>
          <#if client.description?has_content>
            <span>${advancedMsg(client.description)}</span>
          </#if>
        </div>
      </#if>
    </div>
    <div class="sgdf-header__realm">
      <svg class="sgdf-header__picto" aria-hidden="true">
        <use href="${url.resourcesPath}/sgdf-ui/icons/mountain.svg#mountain"/>
      </svg>
      <span>${realm.displayName!realm.name}</span>
    </div>
  </header>
</#macro>
<#macro hero>
  <#assign photo = (client?? && client.clientId?has_content)?then(properties["sgdfPhoto." + client.clientId]!properties.sgdfPhoto, properties.sgdfPhoto)>
  <div class="sgdf-hero" style="--sgdf-hero-photo: url('${url.resourcesPath}/${photo}')">
    <p class="sgdf-hero__caption">${clientMessage.text("LoginHeroCaption")}</p>
    <#assign quote = clientMessage.text("LoginHeroQuote")>
    <#if quote?has_content>
      <blockquote class="sgdf-hero__quote">${quote}</blockquote>
    </#if>
  </div>
</#macro>
