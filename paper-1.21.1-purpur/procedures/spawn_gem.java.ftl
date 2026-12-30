<#include "mcelements.ftl">
<#include "mcitems.ftl">
{
	ItemStack _drop = ${mappedMCItemToItemStackCode(input$block, 1)};
	if (_drop != null && !_drop.isEmpty()) {
		world.dropItemNaturally(${toBlockPos(input$x,input$y,input$z)}, _drop, _item -> {
			_item.setPickupDelay(Math.max(0, ${opt.toInt(input$pickUpDelay!10)}));
			<#if (field$despawn!true)?lower_case == "false">
			_item.setUnlimitedLifetime(true);
			</#if>
		});
	}
}