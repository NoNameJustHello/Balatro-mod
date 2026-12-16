SMODS.Joker {
    key = "enhanced",
    -- atlas = "placeholders",
    pos = { x = 2, y = 0 },
    rarity = 2,
    config = { extra = { money = 2 }, },
    blueprint_compat = false,
    cost = 2,
    discovered = true,
    loc_txt = {
        name = "Enhanced",
        text = {
            "Enhances all Tarot cards",
            "Create one negative tarot card",
            "at the start of every round",
            "Cannot be copied"
        },
    },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.money } }
    end,
    calculate = function(self, card , context)
        if context.using_consumeable then 
            if context.consumeable.config.center_key == "c_magician" then
                if #G.hand.highlighted < 3 then
                    for i = 1, #G.hand.highlighted do
                        local id = G.hand.highlighted[i]:get_id()
                        for j =1, #G.playing_cards do
                            if G.playing_cards[j]:get_id() == id then
                                G.playing_cards[j]:set_ability(G.P_CENTERS["m_lucky"])
                            end
                        end
                    end
                end
            else return {dollars = card.ability.extra.money - 1}
            end

            if context.consumeable == "c.Magician" then
                
            end
        end
    end
}
