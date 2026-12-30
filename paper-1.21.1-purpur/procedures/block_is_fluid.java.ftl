<#include "mcitems.ftl">(new Object() {
	public boolean isFluid(BlockState _bs) {
		return _bs.getType() == Material.WATER || _bs.getType() == Material.LAVA;
	}
}.isFluid(${mappedBlockToBlockStateCode(input$block)}))