<#include "mcitems.ftl">{
	Block _block = world.getBlockAt(Location.locToBlock(${input$x}), Location.locToBlock(${input$y}), Location.locToBlock(${input$z}));
	BlockState _newState = ${mappedBlockToBlockStateCode(input$block)};
	_block.setBlockData(_newState.getBlockData(), true);
}
