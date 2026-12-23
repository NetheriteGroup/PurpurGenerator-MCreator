{
	Entity _ent = ${input$entity};
	float _yaw = ${opt.toFloat(input$yaw)};
	float _pitch = ${opt.toFloat(input$pitch)};
	if (_ent != null && !Float.isNaN(_yaw) && !Float.isInfinite(_yaw) && !Float.isNaN(_pitch) && !Float.isInfinite(_pitch))
		_ent.setRotation(_yaw, _pitch);
}