<#include "mcitems.ftl">
{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_item != null && !_item.isEmpty())
		_item.removeEnchantment(${generator.map(field$enhancement, "enchantments")});
}