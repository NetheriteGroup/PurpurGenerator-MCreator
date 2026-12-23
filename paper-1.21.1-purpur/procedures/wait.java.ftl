if (${JavaModName}.plugin != null && ${JavaModName}.plugin.isEnabled()) {
	Bukkit.getScheduler().runTaskLater(${JavaModName}.plugin, () -> {
		${statement$do}
	}, Math.max(1L, ${opt.toInt(input$ticks)}));
}
