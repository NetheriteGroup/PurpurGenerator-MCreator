<#include "mcitems.ftl">if (${input$entity} instanceof LivingEntity _entity && _entity.getEquipment() != null) {
	int _amount = ${opt.toInt(input$amount)};
	ItemStack _src = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_src != null && !_src.isEmpty() && _amount > 0) {
		ItemStack _setstack = _src.clone();
		_setstack.setAmount(_amount);
		_entity.getEquipment().setItemInMainHand(_setstack);
	} else {
		_entity.getEquipment().setItemInMainHand(ItemStack.empty());
	}
}