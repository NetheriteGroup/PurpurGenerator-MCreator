<#include "mcitems.ftl">{
	Material _mat = ${mappedMCItemToItemStackCode(input$item, 1)}.getType();
	if (_mat != Material.AIR)
		Bukkit.removeFuel(_mat);
}
