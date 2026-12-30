<#include "mcitems.ftl">{
	BlockState _bs = ${mappedBlockToBlockStateCode(input$block)};
	world.getBlockAt(Location.locToBlock(${input$x}), Location.locToBlock(${input$y}), Location.locToBlock(${input$z})).setBlockData(_bs.getBlockData(), true);
}
