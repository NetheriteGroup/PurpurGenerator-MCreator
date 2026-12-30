<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onPlayerBookTooLarge(PlayerBookTooLargeEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getPlayer().getLocation().getX()",
			"y": "event.getPlayer().getLocation().getY()",
			"z": "event.getPlayer().getLocation().getZ()",
			"world": "event.getPlayer().getWorld()",
			"entity": "event.getPlayer()",
			"itemstack": "(event.getBook() != null ? event.getBook() : ItemStack.empty())",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
