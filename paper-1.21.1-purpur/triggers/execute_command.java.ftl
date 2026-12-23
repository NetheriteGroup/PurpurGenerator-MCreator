<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onExecuteCommand(ExecuteCommandEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "(event.getSender() instanceof Entity _ent ? _ent.getLocation().getX() : 0.0)",
			"y": "(event.getSender() instanceof Entity _ent ? _ent.getLocation().getY() : 0.0)",
			"z": "(event.getSender() instanceof Entity _ent ? _ent.getLocation().getZ() : 0.0)",
			"world": "(event.getSender() instanceof Entity _ent ? _ent.getWorld() : Bukkit.getWorlds().getFirst())",
			"entity": "(event.getSender() instanceof Entity _ent ? _ent : null)",
			"text": "(event.getLabel() + (event.getArgs().length > 0 ? \" \" + String.join(\" \", event.getArgs()) : \"\"))",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
