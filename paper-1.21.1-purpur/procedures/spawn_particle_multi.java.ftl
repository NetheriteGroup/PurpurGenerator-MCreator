{
	Particle _particle = Particle.${generator.map(field$particle, "particles")};
	int _count = Math.max(1, ${opt.toInt(input$count)});
	if (_particle.getDataType() == Void.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, _count, ${input$dx}, ${input$dy}, ${input$dz}, ${input$speed});
	} else if (_particle.getDataType() == Particle.DustOptions.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, _count, ${input$dx}, ${input$dy}, ${input$dz}, ${input$speed}, new Particle.DustOptions(org.bukkit.Color.RED, 1.0f));
	} else if (_particle.getDataType() == org.bukkit.Color.class) {
		world.spawnParticle(_particle, ${input$x}, ${input$y}, ${input$z}, _count, ${input$dx}, ${input$dy}, ${input$dz}, ${input$speed}, org.bukkit.Color.WHITE);
	}
}
