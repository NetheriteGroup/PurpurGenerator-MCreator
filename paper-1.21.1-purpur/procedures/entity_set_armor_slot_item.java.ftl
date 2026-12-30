<#include "mcelements.ftl"><#include "mcitems.ftl">if (${input$entity} instanceof LivingEntity _entity && _entity.getEquipment() != null) {
	ItemStack _item = ${mappedMCItemToItemStackCode(input$item, 1)};
	_entity.getEquipment().setItem(${toArmorSlot(input$slotid)}, _item != null && !_item.isEmpty() ? _item.clone() : ItemStack.empty());
}
