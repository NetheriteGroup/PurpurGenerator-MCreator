<#--
 # This file is part of Paper-Generator-MCreator.
 # Copyright (C) 2020-2025, Goldorion, opensource contributors
 #
 # Paper-Generator-MCreator is free software: you can redistribute it and/or modify
 # it under the terms of the GNU Lesser General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 # Paper-Generator-MCreator is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 # GNU Lesser General Public License for more details.
 #
 # You should have received a copy of the GNU Lesser General Public License
 # along with Paper-Generator-MCreator.  If not, see <https://www.gnu.org/licenses/>.
-->
<#include "../mcitems.ftl">
<#-- @formatter:off -->
package ${package}.init;

import io.papermc.paper.plugin.bootstrap.BootstrapContext;
import io.papermc.paper.plugin.lifecycle.event.LifecycleEventManager;
import org.jetbrains.annotations.NotNull;

@SuppressWarnings("UnstableApiUsage")
public class ${JavaModName}Enchantments {

	public static void register(LifecycleEventManager<BootstrapContext> lifecycle) {
		lifecycle.registerEventHandler(RegistryEvents.ENCHANTMENT.freeze().newHandler(event -> {
			<#list enchantments as enchantment>
			    <#assign supportedItems = enchantment.supportedItems>
			    <#assign hasTag = false>
			    <#list supportedItems as item>
			        <#if item.getUnmappedValue()?starts_with("TAG:") || item.getMappedValue()?contains("TAG:")>
			            <#assign hasTag = true>
			        </#if>
			    </#list>
				event.registry().register(TypedKey.create(RegistryKey.ENCHANTMENT, Key.key("${modid}:${enchantment.getModElement().getRegistryName()}")),
						b -> b.description(Component.text("${enchantment.name?j_string}"))
								.supportedItems(
								    <#if supportedItems?size == 1 && hasTag>
								        event.getOrCreateTag(ItemTypeTagKeys.create(Key.key("${supportedItems?first.getUnmappedValue()?replace("TAG:", "")?replace("#", "")?lower_case}")))
								    <#elseif hasTag>
								        mergeItemSets(<#list supportedItems as item><#if item.getUnmappedValue()?starts_with("TAG:") || item.getMappedValue()?contains("TAG:")>event.getOrCreateTag(ItemTypeTagKeys.create(Key.key("${item.getUnmappedValue()?replace("TAG:", "")?replace("#", "")?lower_case}")))<#else>typedItem(${mappedMCItemToItemType(item)})</#if><#sep>, </#list>)
								    <#else>
								        RegistrySet.keySet(RegistryKey.ITEM<#list supportedItems as item>, typedItem(${mappedMCItemToItemType(item)})</#list>)
								    </#if>
								)
								.anvilCost(${enchantment.anvilCost})
								.maxLevel(${enchantment.maxLevel})
								.weight(${enchantment.weight})
								.minimumCost(EnchantmentRegistryEntry.EnchantmentCost.of(1, 10))
								.maximumCost(EnchantmentRegistryEntry.EnchantmentCost.of(6, 10))
								.activeSlots(${generator.map(enchantment.supportedSlots, "equipmentslots")})
				);
			</#list>
		}));
	}

    private static TypedKey<ItemType> typedItem(ItemType item) {
        return TypedKey.create(RegistryKey.ITEM, item.key());
    }

	@SuppressWarnings("unchecked")
	private static RegistryKeySet<ItemType> mergeItemSets(Object... entries) {
		List<TypedKey<ItemType>> keys = new ArrayList<>();
		for (Object entry : entries) {
			if (entry instanceof TypedKey<?> tk) {
				keys.add((TypedKey<ItemType>) tk);
			} else if (entry instanceof RegistryKeySet<?> rks) {
				for (TypedKey<?> tk : rks.values()) {
					keys.add((TypedKey<ItemType>) tk);
				}
			}
		}
		return RegistrySet.keySet(RegistryKey.ITEM, keys);
	}

	@NotNull
	public static Enchantment getEnchantment(@NotNull String key) {
		return RegistryAccess.registryAccess().getRegistry(RegistryKey.ENCHANTMENT).getOrThrow(new NamespacedKey("${modid}", key));
	}
}
<#-- @formatter:on -->
