<#include "mcitems.ftl">
if (${input$entity} instanceof Player _player) {
	int _slot = ${opt.toInt(input$slotid)};
	if (_slot >= 0 && _slot < _player.getInventory().getSize()) {
		int _amount = ${opt.toInt(input$amount)};
		ItemStack _src = ${mappedMCItemToItemStackCode(input$slotitem, 1)};
		if (_src != null && !_src.isEmpty() && _amount > 0) {
			ItemStack _setstack = _src.clone();
			_setstack.setAmount(_amount);
			_player.getInventory().setItem(_slot, _setstack);
		} else {
			_player.getInventory().setItem(_slot, ItemStack.empty());
		}
	}
}