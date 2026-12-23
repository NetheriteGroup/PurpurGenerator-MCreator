private static BlockPosition commandParameterBlockPos(CommandContext<CommandSourceStack> arguments, String parameter) {
	try {
		return arguments.getArgument(parameter, BlockPositionResolver.class).resolve(arguments.getSource());
	} catch (CommandSyntaxException | IllegalArgumentException e) {
		e.printStackTrace();
		return Position.BLOCK_ZERO;
	}
}