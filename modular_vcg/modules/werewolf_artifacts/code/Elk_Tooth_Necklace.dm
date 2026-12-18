/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace
	name = "primative necklace"
	desc = "A crude leather cord with a flat tooth attached to it."
	true_name = "Elk tooth necklace"
	true_desc = "A silver bracelet with numerous glyphs."
	icon_state = "tie"
	worn_icon_state = "tie_worn"
	slot_flags = ITEM_SLOT_NECK

	subsystem_type = /datum/controller/subsystem/processing/fastprocess

	ungrant_sound = 'sound/effects/hallucinations/growl1.ogg'

/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace/identify()
	. = ..()
	say("I am [spirit_name]... May you be as brisk as an elk.")

/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace/grant_powers()
	. = ..()
	/datum/movespeed_modifier/Elk_Tooth_Necklace = new()
	multiplicative_slowdown = -0.3

/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace/ungrant_powers()
	. = ..()
	/datum/movespeed_modifier/Elk_Tooth_Necklace = new()

	/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace/Initialize(mapload)
	. = ..()
	spirit_type = pick(SPIRIT_ANIMAL)
	spirit_name = generate_spirit_name(spirit_type)

/obj/item/occult_artifact/werewolf/Elk_Tooth_Necklace/examine(mob/user)
	. = ..()
	if(identified)
		. += span_nicegreen("Hide everything but your bestial eyes in shadow.")
		. += span_notice("<b>EQUIP</b> [src] in the <b>ID</b> slot or <b>GLOVES</b> slot or <b>HOLD</b> it in your hand to become partially invisible in shadow.")
		. += span_purple("Imbued with [spirit_name].")
