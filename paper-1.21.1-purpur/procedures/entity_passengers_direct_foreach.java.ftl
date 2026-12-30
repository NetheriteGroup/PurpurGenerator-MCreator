{
	Entity _ent${cbi} = ${input$entity};
	if (_ent${cbi} != null) {
		for (Entity entityiterator : new ArrayList<>(_ent${cbi}.getPassengers())) {
			${statement$foreach}
		}
	}
}