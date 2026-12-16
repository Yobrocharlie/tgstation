/datum/market_item/tool
	category = "Tools"
	abstract_path = /datum/market_item/tool

/datum/market_item/tool/blackmarket_telepad
	name = "Black Market LTSRBT"
	desc = "Need a faster and better way of transporting your illegal goods from and to the \
		station? Fear not, the Long-To-Short-Range-Bluespace-Transceiver is here to help. \
		Contains a LTSRBT circuit. Bluespace crystals and ansible not included."
	item = /obj/item/circuitboard/machine/ltsrbt
	stock_min = 2
	stock_max = 4
	price_min = CARGO_CRATE_VALUE * 2.5
	price_max = CARGO_CRATE_VALUE * 3.25
	availability_prob = 100

/datum/market_item/tool/caravan_wrench
	name = "Experimental Wrench"
	desc = "The extra fast and handy wrench you always wanted!"
	item = /obj/item/wrench/caravan
	stock = 1

	price_min = CARGO_CRATE_VALUE * 2
	price_max = CARGO_CRATE_VALUE * 4
	availability_prob = 20

/datum/market_item/tool/caravan_wirecutters
	name = "Experimental Wirecutters"
	desc = "The extra fast and handy wirecutters you always wanted!"
	item = /obj/item/wirecutters/caravan
	stock = 1

	price_min = CARGO_CRATE_VALUE * 2
	price_max = CARGO_CRATE_VALUE * 4
	availability_prob = 20

/datum/market_item/tool/caravan_screwdriver
	name = "Experimental Screwdriver"
	desc = "The extra fast and handy screwdriver you always wanted!"
	item = /obj/item/screwdriver/caravan
	stock = 1

	price_min = CARGO_CRATE_VALUE * 2
	price_max = CARGO_CRATE_VALUE * 4
	availability_prob = 20

/datum/market_item/tool/caravan_crowbar
	name = "Experimental Crowbar"
	desc = "The extra fast and handy crowbar you always wanted!"
	item = /obj/item/crowbar/red/caravan
	stock = 1

	price_min = CARGO_CRATE_VALUE * 2
	price_max = CARGO_CRATE_VALUE * 4
	availability_prob = 20

/datum/market_item/tool/binoculars
	name = "Binoculars"
	desc = "Increase your sight by 150% with this handy Tool!"
	item = /obj/item/binoculars
	stock = 1

	price_min = CARGO_CRATE_VALUE * 1.75
	price_max = CARGO_CRATE_VALUE * 4
	availability_prob = 30

/datum/market_item/tool/riot_shield
	name = "Riot Shield"
	desc = "Protect yourself from an unexpected Riot at your local Police department!"
	item = /obj/item/shield/riot

	price_min = CARGO_CRATE_VALUE * 2.25
	price_max = CARGO_CRATE_VALUE * 3.25
	stock_max = 2
	availability_prob = 50

/datum/market_item/tool/thermite_bottle
	name = "Thermite Bottle"
	desc = "50u of Thermite to assist in creating a quick access point or get away!"
	item = /obj/item/reagent_containers/cup/bottle/thermite

	price_min = CARGO_CRATE_VALUE * 0.75
	price_max = CARGO_CRATE_VALUE
	stock_max = 3
	availability_prob = 30

/datum/market_item/tool/program_disk
	name = "Bootleg Data Disk"
	desc = "A data disk containing EXCLUSIVE and LIMITED modular programs. Legally, we're not allowed to tell you how we acquired them."
	item = /obj/item/disk/computer/black_market
	price_min = CARGO_CRATE_VALUE * 0.75
	price_max = CARGO_CRATE_VALUE * 2
	stock_max = 3
	availability_prob = 40

/datum/market_item/tool/boom_box
	name = "Boom Box"
	desc = "We bought this from some pirates, its a huge wooden chest that just has 'bOOnn' written on it, well sell you some of the contents."
	item = /obj/structure/closet/crate/wooden
	price_min = CARGO_CRATE_VALUE * 10
	price_max = CARGO_CRATE_VALUE * 40
	stock_max = 1
	availability_prob = 25

/obj/effect/spawner/costume/round_ender
	name = "trtht nke"
	items = list(
		/obj/item/clothing/mask/gas/clown_hat,
		/obj/machinery/nuclearbomb,
		/obj/item/disk/nuclear,
		/obj/item/paper/fluff/junkmail_redpill/true,
		/obj/item/paper/fluff/junkmail_redpill/true,
		/obj/item/paper/fluff/junkmail_redpill/true,
		/obj/item/paper/fluff/junkmail_redpill/true,
		/obj/item/paper/fluff/junkmail_redpill/true,
	)

/obj/effect/spawner/random/boom_box_fill
	name = "scam spawner"
	loot = list(
		/obj/structure/closet/bombcloset = 100,
		/obj/item/grenade/clusterbuster/random = 100,
		/obj/item/grenade/chem_grenade/metalfoam = 100,
		/obj/effect/spawner/random/entertainment/colorful_grenades = 100,
		/obj/effect/spawner/random/armory/barrier_grenades = 100,
		/obj/item/grenade/mirage = 100,
		/obj/item/grenade/smokebomb = 100,
		/obj/item/grown/bananapeel/bombanana = 100,
		/obj/item/grenade/firecracker = 100,
		/obj/item/sticker/syndicate/bomb = 100,
		/obj/item/storage/box/firecrackers = 100,
		/obj/machinery/syndicatebomb/emp = 100,
		/obj/machinery/syndicatebomb/nukie/empty = 100,
		/obj/item/grenade/gluon = 50,
		/obj/item/grenade/frag = 50,
		/obj/item/grenade/c4 = 50,
		/obj/item/spear/explosive = 25,
		/obj/item/bombcore/miniature = 25,
		/obj/item/grenade/syndieminibomb/concussion = 10,
		/obj/item/grenade/chem_grenade/holy = 10,
		/obj/item/storage/backpack/duffelbag/syndie/c4 = 10,
		/obj/item/pizzabox/bomb/armed = 10,
		/obj/item/mine/explosive/heavy = 10,
		/obj/effect/spawner/costume/round_ender = 1,
	)

/datum/market_item/tool/boom_box/spawn_item(loc, datum/market_purchase/purchase)
	. = ..()
	var/obj/structure/closet/crate/wooden = new(loc)
	for (var/i = 1 to 10)
		new /obj/effect/spawner/random/boom_box_fill(loc)
