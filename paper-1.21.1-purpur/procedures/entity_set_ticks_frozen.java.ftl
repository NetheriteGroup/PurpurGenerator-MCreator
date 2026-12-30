{
	Entity _ent = ${input$entity};
	if (_ent != null)
		_ent.setFreezeTicks(Math.max(0, ${opt.toInt(input$ticksfrozen)}));
}