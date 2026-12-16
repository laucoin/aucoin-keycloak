<#function clientMsg key first="" second="">
  <#-- MessageFormat interprète l'identifiant du client, qui fait partie de la clé. -->
  <#if client?? && client.clientId?has_content && !client.clientId?contains("'") && !client.clientId?contains("{")>
    <#local clientKey = key + "." + client.clientId>
    <#local text = msg(clientKey, first, second)>
    <#if text != clientKey>
      <#return text>
    </#if>
  </#if>
  <#return msg(key, first, second)>
</#function>
