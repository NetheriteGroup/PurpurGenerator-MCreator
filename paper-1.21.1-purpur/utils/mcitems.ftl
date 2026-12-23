<#function mappedBlockToBlockStateCode mappedBlock>
	<#if mappedBlock?starts_with("/*@BlockState*/")>
	<#return mappedBlock?replace("/*@BlockState*/","")>
	<#elseif mappedBlock?contains("/*@?*/")>
	<#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
	<#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlockStateCode(outputs?keep_before("/*@:*/"))
		+ ":" + mappedBlockToBlockStateCode(outputs?keep_after("/*@:*/")) + ")">
	<#else>
	<#return mappedBlockToBlock(mappedBlock) + ".createBlockData().createBlockState()">
	</#if>
</#function>

<#function mappedBlockToBlock mappedBlock>
	<#if mappedBlock?starts_with("/*@BlockState*/")>
	<#return "(" + mappedBlock?replace("/*@BlockState*/","") + ").getType()">
	<#elseif mappedBlock?contains("/*@?*/")>
	<#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
	<#return mappedBlock?keep_before("/*@?*/") + "?" + mappedBlockToBlock(outputs?keep_before("/*@:*/"))
		+ ":" + mappedBlockToBlock(outputs?keep_after("/*@:*/")) + ")">
	<#elseif mappedBlock?starts_with("TAG:") || mappedBlock?starts_with("POTION:")>
	<#return "Material.AIR">
	<#else>
	<#return "Material." + mappedBlock?replace("Blocks.", "")?replace("Items.", "")?upper_case>
	</#if>
</#function>

<#function mappedMCItemToItemStackCode mappedBlock amount=1>
	<#if mappedBlock?starts_with("/*@ItemStack*/")>
	<#return mappedBlock?replace("/*@ItemStack*/", "")>
	<#elseif mappedBlock?contains("/*@?*/")>
	<#assign outputs = mappedBlock?keep_after("/*@?*/")?keep_before_last(")")>
	<#return mappedBlock?keep_before("/*@?*/") + "?" + mappedMCItemToItemStackCode(outputs?keep_before("/*@:*/"), amount)
		+ ":" + mappedMCItemToItemStackCode(outputs?keep_after("/*@:*/"), amount) + ")">
	<#elseif mappedBlock?starts_with("POTION:")>
	<#assign potionKey = mappedBlock?replace("POTION:", "")>
	<#assign qty = (amount == 1)?then("1", (amount == amount?floor)?then(amount?string, "(int)(" + amount + ")"))>
	<#return "(new Object() { public ItemStack getPotion(PotionType _type, int _amt) { ItemStack _item = new ItemStack(Material.POTION, _amt); if (_item.getItemMeta() instanceof PotionMeta _meta) { _meta.setBasePotionType(_type); _item.setItemMeta(_meta); } return _item; } }.getPotion(" + generator.map(potionKey, "potions") + ", " + qty + "))">
	<#elseif mappedBlock?starts_with("TAG:")>
	<#return "ItemStack.empty()">
	<#else>
	<#return toItemStack("Material." + mappedBlock?replace("Blocks.", "")?replace("Items.", "")?upper_case, amount)>
	</#if>
</#function>

<#function toItemStack item amount>
	<#if amount == 1>
	<#return "new ItemStack(" + item + ")">
	<#else>
	<#return "new ItemStack(" + item + "," + (amount == amount?floor)?then(amount + ")","(int)(" + amount + "))")>
	</#if>
</#function>

<#function mappedMCItemToItemType mappedBlock amount=1>
	<#return "ItemType." + mappedBlock.getMappedValue()?replace("Blocks.", "")?replace("Items.", "")?upper_case>
</#function>

<#function mappedElementToRegistryEntry mappedElement>
	<#return JavaModName + generator.isBlock(mappedElement)?then("Blocks", "Items") + "."
	+ generator.getRegistryNameFromFullName(mappedElement)?upper_case + transformExtension(mappedElement)?upper_case>
</#function>

<#function transformExtension mappedBlock>
	<#assign extension = mappedBlock?keep_after_last(".")?replace("body", "chestplate")?replace("legs", "leggings")>
	<#return (extension?has_content)?then("_" + extension, "")>
</#function>