<#assign rawFluidMode = field$fluid_mode!"NONE">
<#assign fluidMode = (rawFluidMode == "SOURCE_ONLY")?then("SOURCE_ONLY", (rawFluidMode == "ANY" || rawFluidMode == "WATER")?then("ALWAYS", "NEVER"))>
(new Object() {
	public boolean isLookingAtBlock(Entity _ent, double _dist) {
		if (_ent instanceof LivingEntity _le) {
			RayTraceResult _rt = _le.rayTraceBlocks(Math.max(0.0, _dist), FluidCollisionMode.${fluidMode});
			return _rt != null && _rt.getHitBlock() != null;
		}
		return false;
	}
}.isLookingAtBlock(${input$entity}, ${input$maxdistance}))