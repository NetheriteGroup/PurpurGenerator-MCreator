<#include "mcitems.ftl">
{
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_item != null && !_item.isEmpty()) {
		ItemMeta _meta = _item.getItemMeta();
		if (_meta != null) {
			_meta.displayName(Component.text(${input$displayname}));
			_item.setItemMeta(_meta);
		}
	}
}