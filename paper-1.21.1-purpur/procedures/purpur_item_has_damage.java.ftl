<#include "mcitems.ftl">(new Object() {
	public boolean hasDamage(ItemStack _item) {
		return _item != null && !_item.isEmpty() && _item.hasDamage();
	}
}.hasDamage(${mappedMCItemToItemStackCode(input$item, 1)}))
