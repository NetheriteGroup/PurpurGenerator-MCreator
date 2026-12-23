(new Object() {
	public Entity getSummoner(Entity _ent) {
		java.util.UUID _id = null;
		if (_ent instanceof IronGolem _ig)
			_id = _ig.getSummoner();
		else if (_ent instanceof Snowman _sm)
			_id = _sm.getSummoner();
		else if (_ent instanceof Wither _w)
			_id = _w.getSummoner();
		return _id != null ? Bukkit.getEntity(_id) : null;
	}
}.getSummoner(${input$entity}))
