<#function clientMsg key first="" second="">
  <#if client?? && client.clientId?has_content>
    <#local clientKey = key + "." + client.clientId>
    <#local text = msg(clientKey, first, second)>
    <#if text != clientKey>
      <#return text>
    </#if>
  </#if>
  <#return msg(key, first, second)>
</#function>
