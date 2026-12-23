<#include "mcelements.ftl"><#include "mcitems.ftl">if (${input$entity} instanceof LivingEntity _entity && _entity.getEquipment() != null) {
	_entity.getEquipment().setItem(${toArmorSlot(input$slotid)}, ${mappedMCItemToItemStackCode(input$item, 1)}.clone());
}
