/*@int*/(new Object(){
	public int getScore(String score, Entity _ent){
		if (score == null || _ent == null)
			return 0;
		if (_ent instanceof Player _player) {
			Scoreboard _sc = _player.getScoreboard();
			Objective _so = _sc.getObjective(score);
			if (_so != null)
				return _so.getScore(_player.getName()).getScore();
		} else if (Bukkit.getScoreboardManager() != null) {
			Scoreboard _sc = Bukkit.getScoreboardManager().getMainScoreboard();
			Objective _so = _sc.getObjective(score);
			if (_so != null)
				return _so.getScore(_ent.getUniqueId().toString()).getScore();
		}
		return 0;
	}
}.getScore(${input$score}, ${input$entity}))