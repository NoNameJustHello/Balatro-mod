SMODS.Consumable{
    key = "E_Magician",
    atlas = "placeholders",
    set = "MyMod_ETarot",
    pos = { x = 1, y = 0 },
    config = {max_highlighted = 2, mod_conv = "m_MyMod_lucky" },
    loc_txt = {
        name = "Enhanced Magician",
        text = {
            "Enhances up to 3 selected cards",
            "to Lucky Cards",
            "If 1 or 2 cards are picked",
            "enhance all cards in their rank"
        },
    },
    loc_vars = function (self, info_queue, card)
        info_queue[#info_queue+1] = G.P_CENTERS[card.ability.mod_conv]
        return { vars = {card.ability.max_highlighted,  localize { type = 'name_text', set = 'Enhanced', key = card.ability.mod_conv }}}
    end
}
