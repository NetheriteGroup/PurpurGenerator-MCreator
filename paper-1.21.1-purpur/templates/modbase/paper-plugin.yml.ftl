<#assign sanitizedPluginName = settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")>
main: ${package}.${JavaModName}
name: <#if sanitizedPluginName?has_content>${sanitizedPluginName}<#else>${modid}</#if>
version: "${settings.getVersion()?json_string}"
authors: ["${settings.getAuthor()?json_string}"]
bootstrapper: ${package}.${JavaModName}Bootstrap
<#if settings.getDescription()?has_content>
description: "${settings.getDescription()?json_string}"
</#if>
<#if settings.getWebsiteURL()?has_content>
website: "${settings.getWebsiteURL()?json_string}"
</#if>
api-version: '1.21'
<#if w.hasElementsOfType("command")>
<#assign registeredPerms = []>

permissions:
  <#list w.getElementsOfType("command") as command>
  <#assign cmdPerm = command.getGeneratableElement().commandName + ".use">
  <#if !registeredPerms?seq_contains(cmdPerm)>
  <#assign registeredPerms += [cmdPerm]>
  ${cmdPerm}:
    default: op
  </#if>
  </#list>
</#if>
