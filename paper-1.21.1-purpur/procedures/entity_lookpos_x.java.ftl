<#assign rawFluidMode = field$fluid_mode!"NONE">
<#assign fluidMode = (rawFluidMode == "SOURCE_ONLY")?then("SOURCE_ONLY", (rawFluidMode == "ANY" || rawFluidMode == "WATER")?then("ALWAYS", "NEVER"))>
/*@int*/(new Object() {
	public int getLookPos(Entity _ent, double _dist) {
		if (_ent instanceof LivingEntity _le) {
			RayTraceResult _rt = _le.rayTraceBlocks(Math.max(0.0, _dist), FluidCollisionMode.${fluidMode});
			if (_rt != null && _rt.getHitBlock() != null)
				return _rt.getHitBlock().getX();
		}
		return _ent != null ? _ent.getLocation().getBlockX() : 0;
	}
}.getLookPos(${input$entity}, ${input$maxdistance}))