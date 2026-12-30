<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	int _amount = ${opt.toInt(input$amount)};
	ItemStack _src = ${mappedMCItemToItemStackCode(input$item, 1)};
	if (_amount > 0 && _src != null && !_src.isEmpty()) {
		ItemStack _stktoremove = _src.clone();
		_stktoremove.setAmount(_amount);
		_player.getInventory().removeItem(_stktoremove);
	}
}