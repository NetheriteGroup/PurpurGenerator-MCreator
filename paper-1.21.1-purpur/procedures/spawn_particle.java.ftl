{
	Particle _particle = Particle.${generator.map(field$particle, "particles")};
	if (_particle.getDataType() == Void.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, 0, ${input$xs}, ${input$ys}, ${input$zs});
	} else if (_particle.getDataType() == Particle.DustOptions.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, 1, 0, 0, 0, new Particle.DustOptions(org.bukkit.Color.RED, 1.0f));
	} else if (_particle.getDataType() == org.bukkit.Color.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, 1, 0, 0, 0, org.bukkit.Color.WHITE);
	}
}
