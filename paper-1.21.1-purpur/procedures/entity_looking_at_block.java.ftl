<#assign fluidMode = (field$fluid_mode!"NONE")?replace("NONE", "NEVER")?replace("ANY", "ALWAYS")>
(new Object() {
	public boolean isLookingAtBlock(Entity _ent, double _dist) {
		if (_ent instanceof LivingEntity _le) {
			RayTraceResult _rt = _le.rayTraceBlocks(Math.max(0.0, _dist), FluidCollisionMode.${fluidMode});
			return _rt != null && _rt.getHitBlock() != null;
		}
		return false;
	}
}.isLookingAtBlock(${input$entity}, ${input$maxdistance}))