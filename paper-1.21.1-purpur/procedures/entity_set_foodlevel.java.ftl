if (${input$entity} instanceof Player _player)
	_player.setFoodLevel(Math.max(0, ${opt.toInt(input$foodlevel)}));