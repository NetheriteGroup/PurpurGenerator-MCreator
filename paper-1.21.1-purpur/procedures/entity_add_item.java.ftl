<#include "mcitems.ftl">if (${input$entity} instanceof Player _player) {
	int _amount = ${opt.toInt(input$amount)};
	ItemStack _src = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_amount > 0 && _src != null && !_src.isEmpty()) {
		ItemStack _setstack = _src.clone();
		_setstack.setAmount(_amount);
		_player.getInventory().addItem(_setstack);
	}
}