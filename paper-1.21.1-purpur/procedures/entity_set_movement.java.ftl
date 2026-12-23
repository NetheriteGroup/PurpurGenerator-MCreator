{
	Entity _ent = ${input$entity};
	if (_ent != null)
		_ent.setVelocity(new org.bukkit.util.Vector(${input$vx}, ${input$vy}, ${input$vz}));
}
