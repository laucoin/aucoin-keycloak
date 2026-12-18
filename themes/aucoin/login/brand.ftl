<#macro header>
  <#local realmName = realm.displayName!realm.name>
  <#local clientName = (client?? && client.name?has_content)?then(advancedMsg(client.name), "")>
  <#local isBrandNamed = (clientName + realmName)?lower_case?contains(msg("aucoinLogo")?lower_case)>
  <header id="kc-header" class="pf-v5-c-login__header aucoin-header">
    <span class="aucoin-header__logo"<#if !isBrandNamed> role="img" aria-label="${msg("aucoinLogo")}"</#if>></span>
    <#if clientName?has_content>
      <div class="aucoin-header__client">
        <strong>${clientName}</strong>
        <#if client.description?has_content>
          <span>${advancedMsg(client.description)}</span>
        </#if>
      </div>
      <span class="aucoin-header__realm">${realmName}</span>
    <#else>
      <strong class="aucoin-header__client">${realmName}</strong>
    </#if>
  </header>
</#macro>
<#macro hero></#macro>
