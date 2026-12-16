<#import "template.ftl" as layout>
<@layout.registrationLayout displayInfo=false; section>
<!-- template: select-authenticator.ftl -->

    <#if section = "header" || section = "show-username">
        <#if section = "header">
            ${msg("loginChooseAuthenticator")}
        </#if>
    <#elseif section = "form">

    <ul class="sgdf-tiles" role="list">
        <#list auth.authenticationSelections as authenticationSelection>
            <li>
                <form action="${url.loginAction}" method="post">
                    <button type="submit" name="authenticationExecution" value="${authenticationSelection.authExecId}" class="sgdf-tile"
                            aria-labelledby="kc-select-method-${authenticationSelection?index}" aria-describedby="kc-select-description-${authenticationSelection?index}">
                        <span class="sgdf-tile__icon">
                            <i class="${properties['${authenticationSelection.iconCssClass}']!authenticationSelection.iconCssClass}" aria-hidden="true"></i>
                        </span>
                        <span class="sgdf-tile__content">
                            <span id="kc-select-method-${authenticationSelection?index}" class="sgdf-tile__title">${msg('${authenticationSelection.displayName}')}</span>
                            <span id="kc-select-description-${authenticationSelection?index}">${msg('${authenticationSelection.helpText}')}</span>
                        </span>
                    </button>
                </form>
            </li>
        </#list>
    </ul>

    </#if>
</@layout.registrationLayout>
