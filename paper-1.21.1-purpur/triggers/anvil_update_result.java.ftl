<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onAnvilUpdateResult(AnvilUpdateResultEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getView().getPlayer().getLocation().getX()",
			"y": "event.getView().getPlayer().getLocation().getY()",
			"z": "event.getView().getPlayer().getLocation().getZ()",
			"world": "event.getView().getPlayer().getWorld()",
			"entity": "event.getView().getPlayer()",
			"itemstack": "(event.getInventory().getResult() != null ? event.getInventory().getResult() : ItemStack.empty())",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
