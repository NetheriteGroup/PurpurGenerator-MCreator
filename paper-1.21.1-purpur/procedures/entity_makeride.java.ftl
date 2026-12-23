{
	Entity _veh = ${input$entity};
	Entity _pass = ${input$sourceentity};
	if (_veh != null && _pass != null && _veh != _pass)
		_veh.addPassenger(_pass);
}