{
	Entity _ent = ${input$entity};
	String _score = ${input$score};
	if (_ent != null && _score != null) {
		if (_ent instanceof Player _player) {
			Scoreboard _sc = _player.getScoreboard();
			Objective _so = _sc.getObjective(_score);
			if (_so == null)
				_so = _sc.registerNewObjective(_score, Criteria.DUMMY, Component.text(_score), RenderType.INTEGER);
			_so.getScore(_player.getName()).setScore(${opt.toInt(input$value)});
		} else if (Bukkit.getScoreboardManager() != null) {
			Scoreboard _sc = Bukkit.getScoreboardManager().getMainScoreboard();
			Objective _so = _sc.getObjective(_score);
			if (_so == null)
				_so = _sc.registerNewObjective(_score, Criteria.DUMMY, Component.text(_score), RenderType.INTEGER);
			_so.getScore(_ent.getUniqueId().toString()).setScore(${opt.toInt(input$value)});
		}
	}
}