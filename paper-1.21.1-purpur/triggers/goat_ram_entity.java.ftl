<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onGoatRamEntity(GoatRamEntityEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getRammedEntity().getLocation().getX()",
			"y": "event.getRammedEntity().getLocation().getY()",
			"z": "event.getRammedEntity().getLocation().getZ()",
			"world": "event.getRammedEntity().getWorld()",
			"entity": "event.getRammedEntity()",
			"sourceentity": "event.getEntity()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
