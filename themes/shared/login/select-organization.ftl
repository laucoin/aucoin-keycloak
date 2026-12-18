<#import "template.ftl" as layout>
<@layout.registrationLayout; section>
    <#if section = "header">
        ${msg("organization.select")}
    <#elseif section = "form">
        <form action="${url.loginAction}" class="form-vertical" method="post">
            <div id="kc-user-organizations" class="${properties.kcFormGroupClass!}">
                <ul class="${properties.kcFormSocialAccountListClass!} <#if user.organizations?size gt 3>${properties.kcFormSocialAccountListGridClass!}</#if>">
                    <#list user.organizations as organization>
                        <li>
                            <button type="submit" id="organization-${organization.alias}" class="${properties.kcFormSocialAccountListButtonClass!} <#if user.organizations?size gt 3>${properties.kcFormSocialAccountGridItem!}</#if>"
                               name="kc.org" value="${organization.alias!}">
                                <span class="${properties.kcFormSocialAccountNameClass!}">${organization.name!}</span>
                            </button>
                        </li>
                    </#list>
                </ul>
            </div>
        </form>
    </#if>

</@layout.registrationLayout>
