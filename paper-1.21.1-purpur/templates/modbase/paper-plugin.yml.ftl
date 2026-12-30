<#assign sanitizedPluginName = settings.getModName()?replace("[^A-Za-z0-9_.-]", "", "r")>
main: ${package}.${JavaModName}
name: <#if sanitizedPluginName?has_content>${sanitizedPluginName}<#else>${modid}</#if>
version: "${settings.getVersion()?json_string}"
<#if settings.getAuthor()?has_content>
authors: ["${settings.getAuthor()?json_string}"]
</#if>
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
<#list w.getElementsOfType("command") as command>
  <#assign cmdElem = command.getGeneratableElement()>
  <#if cmdElem.permissionLevel != "No requirement">
    <#assign cmdPerm = cmdElem.commandName + ".use">
    <#if !registeredPerms?seq_contains(cmdPerm)>
      <#assign registeredPerms += [cmdPerm]>
    </#if>
  </#if>
</#list>
<#if registeredPerms?has_content>

permissions:
  <#list registeredPerms as cmdPerm>
  ${cmdPerm}:
    default: op
  </#list>
</#if>
</#if>
