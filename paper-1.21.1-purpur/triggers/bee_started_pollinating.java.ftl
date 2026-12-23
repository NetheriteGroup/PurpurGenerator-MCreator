<#include "procedures.java.ftl">
public class ${name}Procedure implements Listener {
	@EventHandler public void onBeeStartedPollinating(BeeStartedPollinatingEvent event) {
		<#assign dependenciesCode><#compress>
			<@procedureDependenciesCode dependencies, {
			"x": "(event.getLocation() != null ? event.getLocation() : event.getEntity().getLocation()).getX()",
			"y": "(event.getLocation() != null ? event.getLocation() : event.getEntity().getLocation()).getY()",
			"z": "(event.getLocation() != null ? event.getLocation() : event.getEntity().getLocation()).getZ()",
			"world": "event.getEntity().getWorld()",
			"entity": "event.getEntity()",
			"event": "event"
			}/>
		</#compress></#assign>
		execute(${dependenciesCode});
	}
