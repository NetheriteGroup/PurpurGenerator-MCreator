(new Object() {
	public String getName(Entity _ent) {
		if (_ent instanceof Player _player)
			return _player.getDisplayName();
		return _ent != null ? _ent.getName() : "";
	}
}.getName(${input$entity}))