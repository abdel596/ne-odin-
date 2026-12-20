effect give @s minecraft:jump_boost 3 0 true
execute unless predicate hr:rain run effect give @s minecraft:speed 3 0 true
execute if predicate hr:rain run effect give @s minecraft:speed 3 1 true
execute if predicate hr:rain run effect give @s minecraft:strength 3 0 true
