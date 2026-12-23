if (${input$entity} instanceof Player _player)
	_player.setRespawnLocation(new Location(_player.getWorld(), ${input$x}, ${input$y}, ${input$z}), true);
