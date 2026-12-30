<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onRidableMove(RidableMoveEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getTo().getX()",
			"y": "event.getTo().getY()",
			"z": "event.getTo().getZ()",
			"world": "event.getEntity().getWorld()",
			"entity": "event.getEntity()",
			"sourceentity": "event.getRider()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
