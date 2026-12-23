{
	Entity _ent = ${input$entity};
	if (_ent instanceof Player _player) {
		_player.performCommand((${input$command}).replaceFirst("^/", ""));
	} else if (_ent != null) {
		Bukkit.dispatchCommand(_ent, (${input$command}).replaceFirst("^/", ""));
	}
}