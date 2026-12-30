<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onLlamaLeaveCaravan(LlamaLeaveCaravanEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getEntity().getLocation().getX()",
			"y": "event.getEntity().getLocation().getY()",
			"z": "event.getEntity().getLocation().getZ()",
			"world": "event.getEntity().getWorld()",
			"entity": "event.getEntity()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
