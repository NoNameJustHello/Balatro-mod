-- SMODS.atlas{
--     key = "placeholders",
--     path = {
--         ['default'] = "placeholders.png"
--     },
--     px = 71,
--     py = 95
-- }


local jokers_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/jokers")
for _, file in ipairs(jokers_src) do
    assert(SMODS.load_file("src/jokers/" .. file))()
end

local consumables_src = SMODS.NFS.getDirectoryItems(SMODS.current_mod.path .. "src/consumables")
for _, file in ipairs(consumables_src) do
    assert(SMODS.load_file("src/consumables/" .. file))()
end
-- SMODS.Joker {
--     key = "joker",
--     pos = { x = 0, y = 0 },
--     rarity = 1,
--     blueprint_compat = true,
--     cost = 2,
--     discovered = true,
--     config = { extra = { mult = 4 }, },
--     loc_txt = {
--         name = "Joker",
--         text = {
--             "{C:red,s:1.1}+#1#{} Mult",
--         },
--     },
--     loc_vars = function(self, info_queue, card)
--         return { vars = { card.ability.extra.mult } }
--     end,
--     calculate = function(self, card, context)
--         if context.joker_main then
--             return {
--                 mult = card.ability.extra.mult
--             }
--         end
--     end
-- }


