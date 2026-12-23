<#include "mcitems.ftl">{
	Material _mat = ${mappedMCItemToItemStackCode(input$item, 1)}.getType();
	if (_mat != Material.AIR)
		Bukkit.addFuel(_mat, Math.max(1, ${opt.toInt(input$burntime)}));
}
