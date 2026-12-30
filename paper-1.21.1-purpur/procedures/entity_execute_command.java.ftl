{
	Entity _ent = ${input$entity};
	String _cmd = ${input$command};
	if (_cmd != null && !_cmd.isEmpty()) {
		String _cleanCmd = _cmd.replaceFirst("^/", "");
		if (_ent instanceof Player _player) {
			_player.performCommand(_cleanCmd);
		} else if (_ent != null) {
			Bukkit.dispatchCommand(_ent, _cleanCmd);
		}
	}
}