{
	String _cmd = ${input$command};
	if (_cmd != null && !_cmd.isEmpty())
		Bukkit.dispatchCommand(Bukkit.getConsoleSender(), "execute in " + world.getKey() + " positioned " + ${input$x} + " " + ${input$y} + " " + ${input$z} + " run " + _cmd.replaceFirst("^/", ""));
}