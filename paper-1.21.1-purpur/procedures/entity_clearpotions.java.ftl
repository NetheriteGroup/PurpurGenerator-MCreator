if (${input$entity} instanceof LivingEntity _entity) {
	for (PotionEffect _pe : new ArrayList<>(_entity.getActivePotionEffects())) {
		_entity.removePotionEffect(_pe.getType());
	}
}