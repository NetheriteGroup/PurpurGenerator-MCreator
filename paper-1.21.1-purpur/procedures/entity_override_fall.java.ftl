{
	Entity _ent = ${input$entity};
	if (_ent != null)
		_ent.setFallDistance(${opt.toFloat(input$height)});
}