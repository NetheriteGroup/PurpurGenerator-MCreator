<#include "procedures.java.ftl">
.executes(arguments -> {
	Location _srcLoc = arguments.getSource().getLocation();
	World world = _srcLoc.getWorld() != null ? _srcLoc.getWorld() : Bukkit.getWorlds().getFirst();
	double x = _srcLoc.x();
	double y = _srcLoc.y();
	double z = _srcLoc.z();
	Entity entity = arguments.getSource().getExecutor();
	if (entity == null && arguments.getSource().getSender() instanceof Entity _sender)
		entity = _sender;
	BlockFace direction = BlockFace.DOWN;
	if (entity != null)
		direction = entity.getFacing();

	<@procedureToCode name=procedure dependencies=dependencies/>
	return 1;
})