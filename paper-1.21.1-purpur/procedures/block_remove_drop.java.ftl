{
	Block _block = world.getBlockAt(Location.locToBlock(${input$x}), Location.locToBlock(${input$y}), Location.locToBlock(${input$z}));
	Location _dropLoc = new Location(world, ${input$x2}, ${input$y2}, ${input$z2});
	for (ItemStack _drop : _block.getDrops()) {
		if (_drop != null && !_drop.isEmpty())
			world.dropItemNaturally(_dropLoc, _drop);
	}
	_block.setType(Material.AIR);
}
