/decl/language/varak
	name = "Doratorian"
	desc = "The indigenous language of Doratorians."
	speech_verb = "states"
	exclaim_verb = "objects"
	ask_verb = "inquiries"
	space_chance = 30
	key = "V"
	flags = LANG_FLAG_WHITELISTED | LANG_FLAG_NO_STUTTER
	machine_understands = 1
	partial_understanding = list(
		/decl/language/human/common = 30
	)
	syllables = list(
		"a", "e", "i", "o", "s", "ak", "aka", "f", "fi", "t", "th", "ta", "ka", "ko", "ch", "cha", "ki"
	)



/decl/language/varak/scramble(mob/living/speaker, input, list/known_languages)

	var/understand_chance = 0
	for(var/decl/language/L in known_languages)
		if(LAZYACCESS(partial_understanding, L.name))
			understand_chance += partial_understanding[L.name]

	var/list/replacemap = list(
		"miask" = list("apology", "sorry", "condolences", "consolation", "consoled", "consoling", "apologize", "apologizing", "apologise", "apologising", "apologized", "apologised"),
		"traka" = list("arm", "arms", "arming", "armed", "limb", "limbs"),
		"kraasal" = list("armor", "plating", "plated", "protective", "protect", "shield", "block", "armored", "armour", "armours", "armors", "armoured", "blocked", "blocks", "blocking", "blocker", "protecting", "protected", "protects", "protector"),
		"arao" = list("augh", "ow", "oof", "argh", "ouch", "pain", "painful", "pains", "pained"),
		"cseikac" = list("baton", "bat", "bludgeon", "stick", "club", "rod", "dowel", "shaft"),
		"travasa" = list("beef", "meat", "pork", "protein"),
		"erikaly" = list("behind", "rear", "rearmost", "back", "backside", "bottom", "under", "stern", "sternside", "backward", "backwards", "down", "short", "low"),
		"zatenk" = list("life", "lives", "living", "alive", "lived", "vital", "vitals", "vitality", "blood", "bloody", "bleed", "bleeding", "bleeds", "bled", "goo", "goop", "juice", "juices", "juiced", "juicing", "juicer", "juicy"),
		"lacel" = list("blob", "blobs", "blobbed", "blobber", "blobby", "blobbing", "slime", "slimes", "slimer", "slimy", "slimier", "slimiest", "slimed", "thing", "things", "stuff", "stuffed", "stuffing", "stuffy"),
		"skserin" = list("box", "crate", "barrel", "receptacle", "vessel", "urn", "pot"),
		"mina" = list("break", "damage", "vandalize", "vandalise", "mother", "mom"),
		"alita" = list("egg", "eggs", "egging", "egged", "invest", "investment", "investing", "invested", "investor", "investors", "invests", "finance", "financing", "finances", "financed", "financier"),
		"astrava" = list("bright", "flash", "flashing", "blinding", "blank", "white", "blind"),
		"pakad" = list("hate", "hatred", "hates", "hating", "hated", "hater", "captain", "captains", "captaining", "captained", "authority", "authorities", "authorize", "authorise", "authorized", "authorised", "authorizing", "authorising", "authoritative", "power", "powers", "powered"),
		"amiklas" = list("clear", "transparent", "gas", "invisible", "unseen", "unknowable"),
		"akwa" = list("comfort", "comfy", "cozy", "cushy", "soft", "comfortable", "comforting"),
		"akfyr" = list("compare", "contrast", "compared", "versus", "rival", "rivalry", "comparison", "contrasting"),
		"ensk" = list("electronic", "electric", "electrical", "electronics", "electrified", "computer", "computers", "compute", "computed", "computing", "computes", "digital", "digitized", "digitised", "digitize", "digitise"),
		"sharak" = list("confidence", "confident", "assured", "assure", "confide", "complacent", "assurance", "insurance", "assuage"),
		"mikawu" = list("contemporary", "contemporaries", "contemporaneous", "current", "currents", "electricity", "electric", "electrical", "electrician", "wire", "wired", "wiring", "wires", "adolescent", "adolescence", "adolescents", "teen", "teens", "teenaged", "teenager", "teenagers"),
		"jaka" = list("cool", "awesome", "grand", "great", "cold", "frigid", "chilly", "chill", "freezing", "freeze", "frozen", "froze", "frosty", "icy", "ice"),
		"acit" = list("dead", "death", "deaths", "dying", "died", "dies", "corpse", "corpses", "corpsing"),
		"siklasa" = list("drama", "dramas", "dramatic", "dramatist", "dramatism", "theatre", "theater", "theatric", "theatrical", "chaos", "chaotic", "ridicule", "ridicules", "ridiculing", "ridiculed", "ridiculousness"),
		"a" = list("decision", "shush", "decide", "deciding", "decided", "choice", "choose", "chose", "chooses", "choosing", "choices", "option", "options"),
		"a" = list("delightful", "good", "wonderful", "excellent", "excel", "excelling"),
		"a" = list("dexterous", "skill", "dexterity", "skilled", "skillful", "talented", "talent", "talents", "skills", "experience", "experiences", "experienced"),
		"a" = list("drone", "robot", "drones", "robots", "robotic", "synthetic", "synth", "synthesized", "synthesised", "artificial", "fake", "faking", "faked", "fakes", "faker"),
		"a" = list("elaborate", "elaboration", "explain", "explanation", "elaborated", "elaborating", "explaining", "explains", "explained", "lecture", "lecturing", "lectured", "told", "tell", "telling"),
		"a" = list("feeling", "feel", "felt", "emotion", "emoting", "emotions", "emotional", "sensitive", "sensitivity", "sense", "sensation", "touch", "touched", "touching"),
		"a" = list("feck", "fekk", "fek", "fuck", "shit", "damn", "ass", "butt", "poop", "pee"),
		"a" = list("fecker", "fekker", "feker", "fucker", "bitch", "cunt", "bastard", "motherfucker", "asshole", "peepee", "poopoo", "dumbass", "dumbfuck", "dumbshit"),
		"a" = list("fish", "fisher", "fisherman", "fisherwoman", "fishers", "fished", "fishing", "carp", "carps", "pike", "pikes", "piranha", "piranhas", "monster", "monsters"),
		"a" = list("forged", "forge", "create", "creating", "creation", "created", "forging", "craft", "crafting", "crafted", "devised", "devising"),
		"a" = list("friend", "friendly", "ally", "compatriot", "comrade", "allies", "allied"),
		"a" = list("game", "games", "gaming", "gamer", "entertainment", "entertainer", "entertain", "entertaining", "entertained", "entertains", "fun", "funny", "enjoy", "enjoying", "enjoyed", "enjoys", "enjoyer"),
		"a" = list("gross", "eww", "ew", "ick", "yuck", "disgusting", "disgust", "disgusted", "horrible", "horrid", "horrifying", "horrified", "horrifies"),
		"a" = list("guh"),
		"a" = list("gun", "guns", "gunner", "gunning", "gunned", "bolt", "bolts", "bolted", "bolting", "crossbow", "arrow", "arrows", "projectile", "projectiles", "crossbows", "slingshot", "slingshots", "pebble", "pistol", "shotgun", "handgun", "bullet"),
		"a" = list("hand", "hands", "handing", "handed", "handy", "finger", "fingers", "fingering", "fingered"),
		"a" = list("happiness", "happy", "happier", "happiest"),
		"a" = list("bad", "terrible", "terror", "terrifying", "terrified", "terrifies", "terrorise", "terrorize", "evil", "enemy", "nemesis", "enemies"),
		"a" = list("I", "I'm", "I'd", "I'll", "am"),
		"a" = list("important", "extreme", "powerful", "power", "necessary", "necessity", "need", "needs", "needing", "necessitation", "powers", "magic", "magical", "majick", "majykk"),
		"a" = list("intimidating", "intimidate", "intimidates", "intimidated", "threaten", "threat", "threatening", "threatens", "threatened", "threats", "fear", "fears", "fearful", "feared", "fearing", "scare", "scary", "scared", "scares"),
		"a" = list("itchy", "irritating", "irritate", "irritated", "irritates", "annoy", "annoying", "annoyed", "annoys", "bother", "bothering", "bothered", "bothers", "nuisance", "nuisances"),
		"a" = list("judgement", "judge", "judging", "judged", "judges", "opinion", "opinionated", "opine", "opinions", "assume", "assumption", "assuming", "assumed", "assumes"),
		"a" = list("later", "late", "eventual", "eventually", "sometime"),
		"a" = list("leave", "leaving", "leaves", "exit", "exiting", "exited", "exits", "door", "doors", "doorway", "doorways", "hall", "hallways"),
		"a" = list("left", "port", "portside", "leftmost"),
		"a" = list("location", "locate", "locating", "locator", "located", "locus", "place", "placement", "placing", "placed", "places", "aware", "awareness"),
		"a" = list("masterful", "master", "mastery", "mastered", "mastering", "masters", "expert", "expertise", "experts", "champion", "championing", "championed", "champions"),
		"a" = list("mechanical", "mechanic", "mechanics", "mechanism", "mechanist", "mechanise", "mechanized", "machine", "machined", "machining", "machines", "device", "devices", "engineer", "engineers", "engineered", "engineering"),
		"a" = list("mission", "order", "orders", "ordering", "directive", "directives", "expectation", "expect", "expected", "expecting", "direction", "directions", "direct", "directly", "directed", "directs"),
		"a" = list("mollusc", "clam", "clams", "molluscs", "snail", "snails", "slug", "slugs", "barnacle", "barnacles", "seafood", "shrimp", "squid", "octopus"),
		"a" = list("name", "named", "names", "naming", "design", "designed", "designer", "designs", "designing", "designation", "designations", "surname", "forename", "title", "titles", "titling", "titled", "rank", "ranks", "ranking", "ranked", "ranker"),
		"a" = list("new", "newer", "newest", "news", "late", "latest", "later", "baby", "babies", "child", "children", "young", "younger", "youngest"),
		"a" = list("no", "nope", "negative", "nah", "wrong"),
		"a" = list("okay", "okidoki"),
		"a" = list("old", "older", "oldest", "ancient", "ancients", "early", "earlier", "earliest", "adult", "adults"),
		"a" = list("own", "ownership", "owned", "owns", "owning", "owner", "save", "saving", "saved", "saves", "savior", "rescue", "rescuer", "rescuing", "rescued", "help", "helping", "helps", "helped", "helper", "helpful"),
		"a" = list("pipe", "piping", "piped", "pipes", "tube", "intubate", "intubated", "tubes", "intubation"),
		"a" = list("repair", "repairing", "repairs", "repairer", "repaired", "reparation", "reparations", "fix", "fixing", "fixer", "fixes", "fixed"),
		"a" = list("right", "starboard", "starboardside", "rightmost"),
		"a" = list("scorched", "scorch", "scorching", "scorcher", "scorches", "burn", "burns", "burned", "burner", "burners", "burning", "fire", "fired", "fires", "firer", "firing", "flame", "flames", "flamed", "flaming", "inflamed", "inflame"),
		"a" = list("smell", "smells", "smeller", "smelling", "smelled", "smelt", "scent", "scents", "scented", "sniff", "sniffs", "sniffing", "sniffed", "nose", "snout", "muzzle"),
		"a" = list("soon", "almost", "close", "closer", "closest", "closing", "closed", "imminent"),
		"a" = list("hear", "hearing", "heard", "hears", "sound", "sounds", "sounded", "sounding", "ear", "ears", "music", "song", "songs", "singing", "sings", "singer", "sung", "musical", "musicality", "musician", "musicians"),
		"a" = list("space-time", "reality", "existence", "exist", "existing", "existed", "exists", "real", "realism", "universe", "universes", "realities", "existences", "really", "actually", "fact", "actual", "factually", "factual"),
		"a" = list("spear", "stab", "stabber", "stabbing", "stabbers", "stabs", "stabbed", "spears", "shiv", "shivs", "knife", "knives", "cut", "cuts", "cutting", "puncture", "puncturing", "punctured", "punctures", "dagger", "daggers", "sword"),
		"a" = list("spider", "spiders", "spidery", "spiderly", "spindly", "spindle", "spin", "spins", "spinning", "spinned", "spinny", "leg", "legs", "legging", "legged", "leggy"),
		"a" = list("structure", "structural", "structures", "structured", "build", "building", "builds", "built", "builder", "builders", "scaffold", "scaffolding", "scaffolds"),
		"a" = list("stupid", "stupids", "stupider", "stupidest", "stupidity", "stupidities", "idiot", "idiots", "idiotic", "idiocies", "dumb", "dumber", "dumberer", "dumbest", "dumbiest", "dummy", "dummies", "moron", "morons", "moronic", "insipid", "uneducated"),
		"a" = list("surgery", "surgeries", "surgeon", "surgeons", "surgical", "medical", "medic", "medics", "medicine", "medicines", "medication", "medications", "medicating", "medicated", "heal", "heals", "healer", "healers", "healed", "healing", "doctor", "doctors"),
		"a" = list("taste", "tasting", "tasted", "taster", "flavor", "flavour", "flavoring", "flavouring", "flavored", "flavoured"),
		"a" = list("thank", "thanks", "thanking", "thanked", "thankful", "thankfulness", "gratitude", "grateful", "gratefulness"),
		"a" = list("timeline", "timelines", "multiverse", "multiverses", "confuse", "confusion", "confused", "confusing", "confuser", "concussion", "concussed", "concussing", "headache", "headaches", "migraine", "migraines"),
		"a" = list("time", "times", "timed", "timer", "timers", "timing", "temporal", "temporary", "brief", "briefing", "briefest", "briefer", "clock", "clocks", "clocked", "clocking"),
		"a" = list("tool", "tools", "tooling", "tooled", "implement", "implements", "implementing", "implemented"),
		"a" = list("training", "train", "trainer", "trains", "trainers", "trained", "practise", "practice", "practising", "practicing", "practised", "practiced", "practitioner", "practitioners"),
		"a" = list("uhh", "uh", "umm", "um", "eh", "ehh", "er", "err", "oh", "ohh"),
		"a" = list("unsure", "uncertain", "unknown", "worry", "worrying", "worries", "worried", "worries", "fear", "fears", "feared", "fearing", "undecided", "melancholy"),
		"a" = list("up", "above", "atop", "high", "tall", "fore", "forward", "forwards"),
		"a" = list("useful", "usefulness", "use", "uses", "used", "user", "users", "using", "resource", "resourceful", "resources", "resourcefulness"),
		"a" = list("very", "much", "many", "most", "lot", "lots", "crowd", "crowded", "crowding", "crowds", "gather", "gatherer", "gatherers", "gathers", "gathering", "gathered"),
		"a" = list("watch", "watcher", "watching", "watches", "watched", "view", "viewer", "viewer", "views", "viewing", "viewings", "viewed", "watchers", "look", "looking", "looks", "looked", "looker", "lookers", "onlookers", "observe", "observes"),
		"a" = list("weapon", "weaponise", "weaponize", "weaponised", "weaponized", "weaponising", "weaponizing", "weapons", "bludgeon", "bludgeoned", "bludgeoning", "bludgeons", "club", "clubbed", "clubbing", "clubber", "clubs", "bat", "batted", "batting", "batter", "bats"),
		"a" = list("weird", "weirds", "weirding", "weirded", "weirdness", "weirder", "weirdest", "strange", "stranger", "strangest", "alternate", "alternates", "alternating", "alternated", "alternator", "alternators", "alter", "alters", "altered", "altering", "alterer"),
		"a" = list("word", "words", "worded", "language", "languages", "linguistics", "linguistic", "linguist", "talk", "talking", "talked", "spoke", "spake", "speak", "speaker", "speaking", "speaks", "speech"),
		"a" = list("write", "writer", "writes", "writing", "written", "wrote", "note", "noting", "noted", "notes"),
		"a" = list("yes", "yeah", "yerp", "yep", "yeh", "yup", "yee", "yuh", "affirmative", "absolutely", "definitely", "roger", "aye"),
		"a" = list("you", "you'll", "you're", "you've", "you'd", "you'd've", "your", "yours"),
		"a" = list("him", "he", "he'll", "he's", "he'd", "he'd've", "his"),
		"a" = list("her", "she", "she'll", "she's", "she'd", "she'd've", "hers"),
		"a" = list("them", "they", "they'll", "they're", "they've", "they'd", "they'd've", "their", "theirs"),
		"a" = list("it", "it'd", "it's", "it'd've", "its", "it'll"),
		"a" = list("decimal", "dot", "point", "pointy", "pointed", "pointer", "pointing", "points", "score", "scorer", "scores", "scoring", "scored"),
		"a" = list("none", "zero", "null", "nothing", "zilch", "nada", "empty"),
		"a" = list("one", "single"),
		"a" = list("two", "double"),
		"a" = list("three", "triple"),
		"a" = list("four", "quadruple"),
		"a" = list("five"),
		"a" = list("six"),
		"a" = list("seven"),
		"a" = list("eight"),
		"a" = list("nine"),
		"a" = list("ten"),
		"a" = list("twenty"),
		"a" = list("thirty"),
		"a" = list("forty"),
		"a" = list("fifty"),
		"a" = list("sixty"),
		"a" = list("seventy"),
		"a" = list("eighty"),
		"a" = list("ninety"),
		"a" = list("one-hundred"),
		"a" = list("two-hundred"),
		"a" = list("three-hundred"),
		"a" = list("four-hundred"),
		"a" = list("five-hundred"),
		"a" = list("six-hundred"),
		"a" = list("seven-hundred"),
		"a" = list("eight-hundred"),
		"a" = list("nine-hundred"),
		"a" = list("thousand"),
		"a" = list("million"),
		"a" = list("billion"),
		"a" = list("trillion"),
		"aven" = list("immeasurable", "forever", "eternal", "eternity", "infinite", "inifinity", "ouroboros", "loop", "looping")
	)

	var/list/outext = list()
	var/list/words = splittext(lowertext(input), " ")

	for(var/word in words)
		if(word[length(word)] == ".")	//kill trailing .
			word = copytext(word, 1, length(word))

		var/found = FALSE
		for(var/picked in replacemap)
			var/list/synonyms = replacemap[picked]
			if(synonyms.Find(trim(word)))
				outext.Add(lowertext(picked))
				found = TRUE
				break
		if(!found)
			if(!prob(understand_chance))
				outext.Add(scramble_word(word))
			else
				outext.Add(lowertext(word))



	. = jointext(outext, " ")
	. = capitalize(.)
	. = trim(.)





