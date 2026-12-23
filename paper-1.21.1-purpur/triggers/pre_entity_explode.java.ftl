<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onPreEntityExplode(PreEntityExplodeEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "event.getLocation().getX()",
			"y": "event.getLocation().getY()",
			"z": "event.getLocation().getZ()",
			"world": "event.getLocation().getWorld()",
			"entity": "event.getEntity()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
