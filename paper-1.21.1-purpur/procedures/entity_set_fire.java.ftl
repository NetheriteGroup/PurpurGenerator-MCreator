{
	Entity _ent = ${input$entity};
	if (_ent != null)
		_ent.setFireTicks(Math.max(0, (int) ((${input$seconds}) * 20)));
}