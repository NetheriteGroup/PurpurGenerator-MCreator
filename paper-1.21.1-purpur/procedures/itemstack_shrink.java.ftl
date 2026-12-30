<#include "mcitems.ftl">
{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_item != null && !_item.isEmpty())
		_item.setAmount(Math.max(0, _item.getAmount() - ${opt.toInt(input$amount)}));
}