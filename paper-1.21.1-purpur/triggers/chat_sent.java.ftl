<#include "procedures.java.ftl">
<#assign usesEvent = false>
<#list dependencies as dep>
	<#if dep.getName() == "event">
		<#assign usesEvent = true>
	</#if>
</#list>
public class ${name}Procedure implements Listener {
	@EventHandler public void onMessageSent(AsyncPlayerChatEvent event) {
		<#if usesEvent>
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getPlayer().getLocation().getX()",
			"y": "event.getPlayer().getLocation().getY()",
			"z": "event.getPlayer().getLocation().getZ()",
			"world": "event.getPlayer().getWorld()",
			"entity": "event.getPlayer()",
			"text": "event.getMessage()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
		<#else>
		final Player _player = event.getPlayer();
		final Location _loc = _player.getLocation();
		final String _msg = event.getMessage();
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "_loc.getX()",
			"y": "_loc.getY()",
			"z": "_loc.getZ()",
			"world": "_player.getWorld()",
			"entity": "_player",
			"text": "_msg"
			}/>
		</#compress></#assign>
		if (event.isAsynchronous()) {
			if (${JavaModName}.plugin != null && ${JavaModName}.plugin.isEnabled()) {
				Bukkit.getScheduler().runTask(${JavaModName}.plugin, () -> execute(${dependenciesCode}));
			}
		} else {
			execute(${dependenciesCode});
		}
		</#if>
	}