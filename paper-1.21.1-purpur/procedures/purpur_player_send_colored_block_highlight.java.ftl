if (${input$entity} instanceof Player _player) {
	int _r = Math.max(0, Math.min(255, ${opt.toInt(input$red)}));
	int _g = Math.max(0, Math.min(255, ${opt.toInt(input$green)}));
	int _b = Math.max(0, Math.min(255, ${opt.toInt(input$blue)}));
	int _a = Math.max(0, Math.min(255, ${opt.toInt(input$alpha)}));
	_player.sendBlockHighlight(new Location(world, Location.locToBlock(${input$x}), Location.locToBlock(${input$y}), Location.locToBlock(${input$z})), Math.max(1, ${opt.toInt(input$duration)}), ${input$label}, org.bukkit.Color.fromRGB(_r, _g, _b), _a);
}
