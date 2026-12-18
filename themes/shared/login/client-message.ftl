<#function text name first="" second="">
  <#local key = properties.messagePrefix + name>
  <#-- MessageFormat interprète l'identifiant du client, qui fait partie de la clé. -->
  <#if client?? && client.clientId?has_content && !client.clientId?contains("'") && !client.clientId?contains("{")>
    <#local clientKey = key + "." + client.clientId>
    <#local clientText = msg(clientKey, first, second)>
    <#if clientText != clientKey>
      <#return clientText>
    </#if>
  </#if>
  <#return msg(key, first, second)>
</#function>
