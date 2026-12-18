/obj/item/occult_artifact/werewolf/elk_tooth_necklace
	name = "primative necklace"
	desc = "A crude leather cord with a flat tooth attached to it."
	true_name = "Elk tooth necklace"
	true_desc = "A leather cord with a elk tooth attached, making your stride longer."
	icon = 'modular_vcg/modules/werewolf_artifacts/icons/fetish.dmi'
	icon_state = "elk_tooth_necklace"
	inhand_icon_state = "elk_tooth_necklace"
	lefthand_file = 'modular_vcg/modules/werewolf_artifacts/icons/fetish_inhand_left.dmi'
	righthand_file = 'modular_vcg/modules/werewolf_artifacts/icons/fetish_inhand_right.dmi'
	worn_icon = 'modular_vcg/modules/werewolf_artifacts/icons/fetish_worn.dmi'
	worn_icon_state = "elk_tooth_necklace"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/werewolf_artifacts/icons/fetish_floor.dmi')
	slot_flags = ITEM_SLOT_NECK

	subsystem_type = /datum/controller/subsystem/processing/fastprocess

	ungrant_sound = 'sound/effects/hallucinations/growl1.ogg'

/obj/item/occult_artifact/werewolf/elk_tooth_necklace/identify()
	. = ..()
	say("I am [spirit_name]... May you be as brisk as an elk.")

/obj/item/occult_artifact/werewolf/elk_tooth_necklace/grant_powers()
	. = ..()
	/datum/movespeed_modifier/Elk_Tooth_Necklace = new()
	multiplicative_slowdown = -0.3

/obj/item/occult_artifact/werewolf/elk_tooth_necklace/ungrant_powers()
	. = ..()
	/datum/movespeed_modifier/Elk_Tooth_Necklace = new()

	/obj/item/occult_artifact/werewolf/elk_tooth_necklace/Initialize(mapload)
	. = ..()
	spirit_type = pick(SPIRIT_ANIMAL)
	spirit_name = generate_spirit_name(spirit_type)

/obj/item/occult_artifact/werewolf/elk_tooth_necklace/examine(mob/user)
	. = ..()
	if(identified)
		. += span_nicegreen("Hide everything but your bestial eyes in shadow.")
		. += span_notice("<b>EQUIP</b> [src] in the <b>ID</b> slot or <b>GLOVES</b> slot or <b>HOLD</b> it in your hand to become partially invisible in shadow.")
		. += span_purple("Imbued with [spirit_name].")
