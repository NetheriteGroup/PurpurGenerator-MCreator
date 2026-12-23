<#include "mcitems.ftl">{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_item != null)
		_item.setAmount(Math.max(0, ${opt.toInt(input$amount)}));
}