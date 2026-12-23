<#include "mcitems.ftl">
(new Object() {
	public String getDisplayName(ItemStack _item) {
		ItemMeta _meta = _item != null ? _item.getItemMeta() : null;
		return _meta != null ? _meta.getDisplayName() : "";
	}
}.getDisplayName(${mappedMCItemToItemStackCode(input$item, 1)}))