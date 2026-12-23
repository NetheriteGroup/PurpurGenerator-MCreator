if (${input$entity} instanceof Player _player)
	_player.sendBlockHighlight(new Location(world, Location.locToBlock(${input$x}), Location.locToBlock(${input$y}), Location.locToBlock(${input$z})), Math.max(1, ${opt.toInt(input$duration)}), ${input$label});
