<#include "mcitems.ftl">{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_item != null && !_item.isEmpty())
		_item.addUnsafeEnchantment(${generator.map(field$enhancement, "enchantments")}, Math.max(1, ${opt.toInt(input$level)}));
}