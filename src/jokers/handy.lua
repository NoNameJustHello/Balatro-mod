SMODS.Joker {
    key = "handy",
    -- atlas = "placeholders",
    pos = { x = 0, y = 0 },
    rarity = 2,
    blueprint_compat = true,
    cost = 2,
    discovered = true,
    config = { extra = { money = 2 }, },
    loc_txt = {
        name = "Handy",
        text = {
            "Earn {C:money}$#1#{}",
			"after every hand"
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.money } }
    end,
    calculate = function(self, card , context)
        if context.after then
            return {
                dollars = card.ability.extra.money
            }
        end
    end
}
