<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onGrindstoneTakeResult(GrindstoneTakeResultEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getPlayer().getLocation().getX()",
			"y": "event.getPlayer().getLocation().getY()",
			"z": "event.getPlayer().getLocation().getZ()",
			"world": "event.getPlayer().getWorld()",
			"entity": "event.getPlayer()",
			"itemstack": "(event.getResult() != null ? event.getResult() : ItemStack.empty())",
			"amount": "event.getExperienceAmount()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
