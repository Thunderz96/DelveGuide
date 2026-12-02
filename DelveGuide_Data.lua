-- ============================================================
-- DelveGuide_Data.lua
-- ============================================================
DelveGuideData = {}
local L = DelveGuide.L

-- ============================================================
-- SECTION 1: DELVE RANKINGS
-- ============================================================
-- ============================================================
-- RANKINGS: community-timed (data pass 2026-08-22). See tools/RANKING.md
-- for the full spec -- that file is the authority, this is the summary.
--
-- Grade = MEDIAN Tier 8+ clear time, ONE VOTE PER PLAYER, minimum 4
-- players. Player counts are noted per row. Nothing here is hand-estimated.
--
-- Median, not mean: clear time has a hard floor but no ceiling, so one
-- AFK/wipe/disconnect run (we have several 45m+ entries) drags a mean
-- several minutes and can move a grade three letters. Trimming outliers
-- instead was tested and is worse -- 20 of 33 variants changed grade
-- depending only on where the cutoff sat.
--
-- One vote per player, not per run: weighting by run count let a single
-- player with 14 runs outvote 14 players with one run each. Their runs
-- are not 14 independent samples anyway -- same character, gear and route.
-- With a 4-player floor, no one can hold more than 25% of a grade.
--
-- Variants below the floor read "?" rather than keeping a stale estimate:
-- a gap invites data, a wrong grade quietly misleads.
-- Regenerate: python tools/aggregate_rankings.py tools/responses.csv --min-tier 8
-- [Best] now marks the fastest variant of each delve where the sample
-- is solid (>=7 runs). Variants with no submitted times keep their
-- previous estimate and are marked "no data yet".
-- Regenerate with tools/aggregate_rankings.py (see tools/rankings.txt).
-- ============================================================
DelveGuideData.delves = {
    -- ── Atal'Aman ─────────────────────────────────────────
    { name="Atal'Aman",             zone="Zul'Aman",    variant="Ritual Interrupted",           ranking="A", mountable=true,  hasBug=false, isBestRoute=true , medianSec=755, players=15 },  -- 12m 35s, 15 players
    { name="Atal'Aman",             zone="Zul'Aman",    variant="Toadly Unbecoming",            ranking="A", mountable=true,  hasBug=false, isBestRoute=false, medianSec=832, players=32 },  -- 13m 52s, 32 players -- HELD (would be B)
    { name="Atal'Aman",             zone="Zul'Aman",    variant="Totem Annihilation",           ranking="A", mountable=true,  hasBug=false, isBestRoute=false, medianSec=788, players=18 },  -- 13m 08s, 18 players
    -- ── Collegiate Calamity ───────────────────────────────
    { name="Collegiate Calamity",   zone="Quel'Thalas", variant="Academy Under Siege",          ranking="A", mountable=true,  hasBug=false, isBestRoute=true , medianSec=806, players=37 },  -- 13m 26s, 37 players
    { name="Collegiate Calamity",   zone="Quel'Thalas", variant="Invasive Glow",                ranking="B", mountable=true,  hasBug=false, isBestRoute=false, medianSec=881, players=37 },  -- 14m 41s, 37 players
    { name="Collegiate Calamity",   zone="Quel'Thalas", variant="Faculty of Fear",              ranking="B", mountable=true,  hasBug=false, isBestRoute=false, medianSec=876, players=28 },  -- 14m 36s, 28 players
    -- ── Parhelion Plaza ───────────────────────────────────
    { name="Parhelion Plaza",       zone="Quel'Danas",  variant="Bombing Run",                  ranking="S", mountable=true,  hasBug=false, isBestRoute=true , medianSec=417, players=24 },  -- 6m 57s, 24 players
    { name="Parhelion Plaza",       zone="Quel'Danas",  variant="Holding the Line",             ranking="B", mountable=true,  hasBug=false, isBestRoute=false, medianSec=810, players=28 },  -- 13m 30s, 28 players -- HELD (would be A)
    { name="Parhelion Plaza",       zone="Quel'Danas",  variant="March of the Arcane Brigade",  ranking="B", mountable=true,  hasBug=false, isBestRoute=false, medianSec=841, players=15 },  -- 14m 01s, 15 players
    -- ── Shadowguard Point ─────────────────────────────────
    { name="Shadowguard Point",     zone="Voidstorm",   variant="Stolen Mana",                  ranking="C", mountable=true,  hasBug=false, isBestRoute=true , medianSec=1033, players=15 },  -- 17m 13s, 15 players
    { name="Shadowguard Point",     zone="Voidstorm",   variant="Capture Wildlife",             ranking="B", mountable=true,  hasBug=false, isBestRoute=false, medianSec=952, players=17 },  -- 15m 52s, 17 players -- HELD (would be C)
    { name="Shadowguard Point",     zone="Voidstorm",   variant="Calamitous",                   ranking="C", mountable=true,  hasBug=false, isBestRoute=false, medianSec=946, players=19 },  -- 15m 46s, 19 players
    -- ── Sunkiller Sanctum ─────────────────────────────────
    { name="Sunkiller Sanctum",     zone="Voidstorm",   variant="The Gravitational Effect",     ranking="S", mountable=false, hasBug=true,  isBestRoute=true , medianSec=715, players=27 },  -- 11m 55s, 27 players -- HELD (would be A)
    { name="Sunkiller Sanctum",     zone="Voidstorm",   variant="Not What I Expected",          ranking="S", mountable=false, hasBug=false, isBestRoute=false, medianSec=722, players=16 },  -- 12m 02s, 16 players -- HELD (would be A)
    { name="Sunkiller Sanctum",     zone="Voidstorm",   variant="Core of the Problem",          ranking="B", mountable=false, hasBug=false, isBestRoute=false, medianSec=866, players=27 },  -- 14m 26s, 27 players
    -- ── The Darkway ───────────────────────────────────────
    { name="The Darkway",           zone="Quel'Thalas", variant="Focusers Under Pressure",      ranking="B", mountable=false, hasBug=false, isBestRoute=false, medianSec=947, players=39 },  -- 15m 47s, 39 players -- HELD (would be C)
    { name="The Darkway",           zone="Quel'Thalas", variant="Ogre Powered",                 ranking="B", mountable=false, hasBug=false, isBestRoute=false, medianSec=900, players=38 },  -- 15m 00s, 38 players
    { name="The Darkway",           zone="Quel'Thalas", variant="Leyline Technician",           ranking="B", mountable=false, hasBug=false, isBestRoute=false, medianSec=944, players=30 },  -- 15m 44s, 30 players -- HELD (would be C)
    -- ── The Grudge Pit ────────────────────────────────────
    { name="The Grudge Pit",        zone="Harandar",    variant="Lightbloom Invasion",          ranking="C", mountable=true,  hasBug=false, isBestRoute=false, medianSec=1039, players=12 },  -- 17m 19s, 12 players -- HELD (would be D)
    { name="The Grudge Pit",        zone="Harandar",    variant="Arena Champion",               ranking="B", mountable=true,  hasBug=false, isBestRoute=true , medianSec=786, players=25 },  -- 13m 06s, 25 players -- HELD (would be A)
    { name="The Grudge Pit",        zone="Harandar",    variant="Dastardly Rotstalk",           ranking="D", mountable=true,  hasBug=false, isBestRoute=false, medianSec=1086, players=11 },  -- 18m 06s, 11 players
    -- ── The Gulf of Memory ────────────────────────────────
    { name="The Gulf of Memory",    zone="Harandar",    variant="Alnmoth Munchies",             ranking="B", mountable=false, hasBug=false, isBestRoute=true , medianSec=858, players=25 },  -- 14m 18s, 25 players
    { name="The Gulf of Memory",    zone="Harandar",    variant="Sporasaur Special",            ranking="B", mountable=false, hasBug=true,  isBestRoute=false, medianSec=866, players=38 },  -- 14m 26s, 38 players
    { name="The Gulf of Memory",    zone="Harandar",    variant="Descent of the Haranir",       ranking="D", mountable=false, hasBug=false, isBestRoute=false, medianSec=1065, players=17 },  -- 17m 45s, 17 players
    -- ── The Shadow Enclave ────────────────────────────────
    { name="The Shadow Enclave",    zone="Quel'Thalas", variant="Traitor's Due",                ranking="C", mountable=false, hasBug=false, isBestRoute=false, medianSec=989, players=13 },  -- 16m 29s, 13 players
    { name="The Shadow Enclave",    zone="Quel'Thalas", variant="Mirror Shine",                 ranking="C", mountable=false, hasBug=false, isBestRoute=true , medianSec=922, players=32 },  -- 15m 22s, 32 players -- HELD (would be B)
    { name="The Shadow Enclave",    zone="Quel'Thalas", variant="Shadowy Supplies",             ranking="D", mountable=false, hasBug=true,  isBestRoute=false, medianSec=1019, players=6 },  -- 16m 59s, 6 players -- HELD (would be C)
    -- Note: Torment's Rise (Voidstorm, mapID 2405) is the Nemesis delve for Nullaeus, not a rotational delve.
    -- ── Twilight Crypts ───────────────────────────────────
    { name="Twilight Crypts",       zone="Zul'Aman",    variant="Trapped!",                    ranking="A", mountable=false, hasBug=true,  isBestRoute=false, medianSec=793, players=14 },  -- 13m 13s, 14 players
    { name="Twilight Crypts",       zone="Zul'Aman",    variant="Loosed Loa",                  ranking="S", mountable=false, hasBug=true,  isBestRoute=true , medianSec=718, players=17 },  -- 11m 58s, 17 players -- HELD (would be A)
    { name="Twilight Crypts",       zone="Zul'Aman",    variant="Party Crasher",               ranking="B", mountable=false, hasBug=true,  isBestRoute=false, medianSec=848, players=38 },  -- 14m 08s, 38 players

    -- ============================================================
    -- SEASON 2 (12.1 "Curse of Ula'tek")
    -- Two new delves on The Coiled Isle plus venom/serpent variants
    -- added to the existing pools (S1 variants still rotate too).
    -- Variant names confirmed live via /dg export (Aug 2026). ranking="?"
    -- until routes are speed-tested -- "?" rows sort last, and the
    -- Delves-tab fallback still surfaces any active variant not listed
    -- here yet (e.g. Sunkiller Sanctum / The Gulf of Memory S2 variants,
    -- not seen active as of this build).
    -- (Venomfall Deeps is the S2 Nemesis delve -> Nemesis tab, not a row.)
    -- ── The Coiled Isle -- new delves ─────────────────────
    { name="The Ring of Glory",   zone="The Coiled Isle", variant="Game Day",                      ranking="B", mountable=false, hasBug=false, isBestRoute=false, medianSec=815, players=34 },  -- 13m 35s, 34 players
    { name="The Ring of Glory",   zone="The Coiled Isle", variant="Open Night",                    ranking="S", mountable=false, hasBug=false, isBestRoute=false, medianSec=601, players=11 },  -- 10m 01s, 11 players
    { name="The Ring of Glory",   zone="The Coiled Isle", variant="Adopt-a-thon",                  ranking="S", mountable=false, hasBug=false, isBestRoute=true , medianSec=660, players=25 },  -- 11m 00s, 25 players
    { name="Gnarldor Isle",       zone="The Coiled Isle", variant="Speaking Their Language",       ranking="C", mountable=false, hasBug=false, isBestRoute=true , medianSec=955, players=17 },  -- 15m 55s, 17 players
    { name="Gnarldor Isle",       zone="The Coiled Isle", variant="Olds and Ends",                 ranking="A", mountable=false, hasBug=false, isBestRoute=false, medianSec=809, players=9 },  -- 13m 29s, 9 players
    { name="Gnarldor Isle",       zone="The Coiled Isle", variant="Minchi's Osseous Adventure",    ranking="D", mountable=false, hasBug=false, isBestRoute=false, medianSec=1138, players=19 },  -- 18m 58s, 19 players
    -- ── S2 variants on existing delves ────────────────────
    { name="Atal'Aman",           zone="Zul'Aman",    variant="Venomous Vapors",               ranking="C", mountable=true,  hasBug=false, isBestRoute=false, medianSec=1027, players=8 },  -- 17m 07s, 8 players
    { name="Collegiate Calamity", zone="Quel'Thalas", variant="An Elementary Antidote",        ranking="C", mountable=true,  hasBug=false, isBestRoute=false, medianSec=985, players=16 },  -- 16m 25s, 16 players
    { name="Parhelion Plaza",     zone="Quel'Danas",  variant="Caustic Crush",                 ranking="D", mountable=true,  hasBug=false, isBestRoute=false, medianSec=1061, players=10 },  -- 17m 41s, 10 players
    { name="Shadowguard Point",   zone="Voidstorm",   variant="Basalisk Blitz",                ranking="?", mountable=true,  hasBug=false, isBestRoute=false },
    { name="The Darkway",         zone="Quel'Thalas", variant="Eggsplosive Growth",            ranking="B", mountable=false, hasBug=false, isBestRoute=true , medianSec=859, players=22 },  -- 14m 19s, 22 players
    { name="The Grudge Pit",      zone="Harandar",    variant="Fungal Pharmacon",              ranking="D", mountable=true,  hasBug=false, isBestRoute=false, medianSec=1091, players=5 },  -- 18m 11s, 5 players
    { name="The Shadow Enclave",  zone="Quel'Thalas", variant="Infiltrate and Ameliorate",     ranking="F", mountable=false, hasBug=false, isBestRoute=false, medianSec=1258, players=11 },  -- 20m 58s, 11 players
    { name="Twilight Crypts",     zone="Zul'Aman",    variant="Why Did it Have to Be Snakes?", ranking="?", mountable=false, hasBug=false, isBestRoute=false },
    -- Reference IDs -- Coiled Isle uiMapID 2512 / overview 2537 (live, build 69299).
    -- Ring of Glory: widgetSet 2047.  Gnarldor Isle: widgetSet 2044.
    -- Do NOT key anything on a SINGLE poiID -- key on the poiID SET. AreaPOI.db2
    -- holds one stable row per (delve, bountiful state, map), so a delve owns a
    -- small fixed set of IDs rather than one: The Darkway is 8439 regular / 8440
    -- bountiful, and Gnarldor Isle is 8760 on map 2512 / 8759 on 2537. Those
    -- pairs are that fixed layout, not IDs churning between sessions. Any single
    -- one of them is still the wrong key, because which member of the set you see
    -- depends on bountiful state and which map you are looking at. widgetSetID is
    -- the one-per-delve identifier and is what widgetSetDelves uses.
    -- Venomfall Deeps (S2 Nemesis): instanceID 3079 (PTR; verify inside) -- /way #2512 51.2 30.3.
    -- Torment's Rise (S1 Nemesis, legacy, still enterable): instanceID 2966 (PTR; verify inside).
    -- ============================================================
}


-- ============================================================
-- SECTION 1a: RANKING CONTRIBUTORS
-- ------------------------------------------------------------
-- Players who submitted their run times via /dg submit. These are the
-- people whose data produced the rankings above -- shown in-game on the
-- Settings tab. Add new handles here each time rankings are refreshed
-- (handles come from the submission form; anonymous entries excluded).
-- ============================================================
DelveGuideData.rankingStats = {
    submissions = 115,   -- total submissions in this data pass
    variants    = 42,   -- variants with enough Tier 8+ data to rank
    runs        = 3466,  -- every timed run submitted (all tiers)
    updated     = "2026-10-01",
    -- Headline figures for the History tab's community block. Regenerated with
    -- the rankings; keep them in step or the tab will contradict the table.
    mostRun     = "Invasive Glow",
    mostRunRuns = 216,
    fastest     = "Bombing Run",
    fastestSec  = 417,
    slowest     = "Infiltrate and Ameliorate",
    slowestSec  = 1258,
}

DelveGuideData.contributors = {
    "AitonAsd", "Avi", "Axxis", "ChanJustWon", "Cyrìl-Thrall", "Daeadin", "Desu", "Douse",
    "Ezcoatl-Tarren Mill", "Farmers00", "Fenixfyre42", "Fennec", "Feralnmuunro", "GhostDog",
    "Hills", "Hot Diggity Dog", "Howreyanow", "Hybridowner", "jabberie", "Jangah",
    "Jemhadar", "Juan/Fury", "Kalduhn-Stormscale", "Kali", "Klar", "Kula", "Lavande",
    "Ledêinhcs - Eredar", "Lisster", "Moogician", "Naxios", "Rahkmon-Area52",
    "Savïna-Thrall", "Soda", "Sommes", "Stoddard-Sargeras", "Sundee", "That_Eriksson",
    "Thunderz", "Tyrania", "Vaelnyssa", "Veloci", "VoteForPedro", "Waketech", "weedyabyss",
    "Widz", "Zaphon", "Zejex", "Zephyrg",
    "Scartotem", "Kudah", "oskarr",
    -- 2026-09-07 form export
    "Aleris-thunderhorn (EU)", "Lowca", "Raifor", "raptor",
    -- 2026-09-13 form export
    "aCOOLa", "Bix", "Caldric", "Terrorbytez91",
    -- 2026-10-01 form export
    "Bobaladin", "CamWrynn", "Tawaporah", "Wata",
}


-- ============================================================
-- SECTION 1b: DELVER'S CALL QUESTS  --  "World Tour" alt-leveling chain
-- ------------------------------------------------------------
-- One Delver's Call quest per rotational delve. The intended workflow:
--   1. While leveling an alt, run each delve once to pick up the quest
--      (do NOT turn it in -- the XP scales with your level at turn-in).
--   2. Bank all 10 quests in your log.
--   3. Once you're a few levels short of cap, turn them in to power
--      through those last levels. Hitting cap before turn-in wastes the
--      XP, so don't hold them too long.
--
-- questID = nil means we haven't catalogued that quest yet. Run
-- /dg questscan with the quest in your log to print its ID, then
-- paste it here. The Quests tab works fine without IDs (manual
-- checkbox fallback), but auto-detection is much nicer once filled.
-- ============================================================
DelveGuideData.delversCall = {
    -- All 10 quest IDs catalogued from wowhead.com (April 2026).
    { delve = "Atal'Aman",           questID = 93409 },
    { delve = "Collegiate Calamity", questID = 93384 },
    { delve = "Parhelion Plaza",     questID = 93386 },
    { delve = "Shadowguard Point",   questID = 93428 },
    { delve = "Sunkiller Sanctum",   questID = 93427 },
    { delve = "The Darkway",         questID = 93385 },
    { delve = "The Grudge Pit",      questID = 93421 },
    { delve = "The Gulf of Memory",  questID = 93416 },
    { delve = "The Shadow Enclave",  questID = 93372 },
    { delve = "Twilight Crypts",     questID = 93410 },
    -- The two Season 2 delves (The Ring of Glory, Gnarldor Isle) have NO
    -- Delver's Call quests -- confirmed in game after Season 2 opened
    -- (2026-08-23). This list is complete; do not add rows for them.
}


-- ============================================================
-- SECTION 1c: DELVER'S JOURNEY  --  Season 2 rank progression
-- ------------------------------------------------------------
-- The seasonal renown-style track that levels as you run delves; each
-- rank unlocks rewards / vendors / QoL. Static reference for now (the
-- player's current rank isn't detected). Ranks 1-10 confirmed for S2.
-- ============================================================
DelveGuideData.delversJourney = {
    { rank=1,  unlock=L["Curiosity boons & first decor"], note=L["Temporary character buffs from Mislaid Curiosities and Heavy Trunks, plus the first housing decor purchase."] },
    { rank=2,  unlock=L["Corrosive Reticule"],            note=L["Unlocks the Corrosive Reticule purchase."] },
    { rank=3,  unlock=L["Shrine of Abundance"],           note=L["Bountiful Delves gain a chance to contain a Shrine of Abundance. The Effigy of Dundun toy becomes purchasable."] },
    { rank=4,  unlock=L["Gilded Stashes appear"],         note=L["Tier 11 Gilded Stashes begin carrying Hero and Myth Mistcrests -- the first rank that changes your upgrade-currency income rather than cosmetics."] },
    { rank=5,  unlock=L["Zah'ran & first mount"],         note=L["Extra Curiosity boons, the Zah'ran gear vendor at the end of Tier 6+ Delves, and the Corroded Soul Crusher purchase."] },
    { rank=6,  unlock=L["Two Restored Coffer Keys"],      note=L["Naleidea Rivergleam hands over two Restored Coffer Keys, plus decor and gravestone options."] },
    { rank=7,  unlock=L["Delve teleports"],               note=L["The Delve-O-Bot 7001 Midnight Software Update Chip adds Midnight Delves to the bot's teleport destinations."] },
    { rank=8,  unlock=L["Champion Warbound gear"],        note=L["Champion Warbound gear can appear in Tier 9+ Delves. The Ula'tek Ritual Stone decor unlocks."] },
    { rank=9,  unlock=L["Hero gear currency"],            note=L["Tier 11 Bountiful Coffers can provide Hero gear or Untainted Mana-Crystals, which Zah'ran accepts for Hero-track items."] },
    { rank=10, unlock=L["Snake Eater"],                   note=L["The Snake Eater title, and increased Coffer Key Shards from every source."] },
}


-- ============================================================
-- SECTION 1c2: DELVE ZONE MAP IDS
-- ------------------------------------------------------------
-- Single source of truth for which maps to scan for delve POIs, shared by
-- the scanner and the Debug tab. These used to be duplicated per-file and
-- the Debug tab's copy was never updated for Season 2, so The Coiled Isle
-- silently vanished from its scan-status readout.
-- ============================================================
DelveGuideData.zoneMapIDs = { 2393, 2437, 2395, 2424, 2444, 2413, 2405, 2512, 2537 }

DelveGuideData.zoneNames = {
    [2393] = "Silvermoon City",
    [2437] = "Zul'Aman",
    [2395] = "Eversong Woods",
    [2424] = "Isle of Quel'Danas",
    [2444] = "Isle of Quel'Danas (overlap)",
    [2413] = "Harandar",
    [2405] = "Voidstorm",
    [2512] = "The Coiled Isle",
    [2537] = "The Coiled Isle (overview)",
}


-- ============================================================
-- SECTION 1d: TROVEHUNTER'S BOUNTY  (weekly delve map)
-- ------------------------------------------------------------
-- Blizzard reissues these IDs each season, so they live HERE ONLY.
-- Every surface (Delves tab, pre-entry checklist, roster snapshot,
-- debug export) reads them through DelveGuide.GetTroveStatus() --
-- update this table at a season flip and everything follows.
--
-- To find new IDs: shift-click the item for its ID, and run
--   /run for i=1,40 do local a=C_UnitAuras.GetAuraDataByIndex("player",i); if a and a.name:find("Trove") then print(a.spellId, a.name) end end
-- while the buff is up.
-- ============================================================
-- Nemesis delves. NOT rotational, so they never belong in DelveGuideData.delves.
-- Single source of truth: DelveGuide.lua and the pre-entry checklist both read
-- this. It used to be a local list in DelveGuide.lua only, which meant the
-- checklist had no idea these delves existed.
DelveGuideData.nemesisDelves = {
    "Torment's Rise",    -- S1 (Nullaeus), still enterable
    "Venomfall Deeps",   -- S2 (Azta'rec), The Coiled Isle
}

-- Nemesis entrances. Same shape as DelveGuideData.mapPins (x/y are 0.0-1.0,
-- i.e. /way coords over 100) but kept separate, because mapPins feeds the
-- Delves tab and Nemesis delves are not rotational. The Nemesis tab renders
-- its /way lines and its waypoint clicks from here, so there is exactly one
-- number per entrance to correct -- it previously carried its own copy and the
-- two had already drifted (51.2 31.0 in the tab vs 51.2 30.3 here).
-- VERIFY IN GAME: stand at the entrance and
--   /dump C_Map.GetPlayerMapPosition(<mapID>, "player")
-- then replace the value below. Both were read off the PTR client on 2026-09-06.
DelveGuideData.nemesisEntrances = {
    { name="Venomfall Deeps", zone="The Coiled Isle", mapID=2512, x=0.5123, y=0.3033 },  -- verified in game 2026-09-06 (/dg export #33)
    { name="Torment's Rise",  zone="Voidstorm",       mapID=2405, x=0.6117, y=0.7182 },  -- verified in game 2026-09-06 (/dg export #34)
}

-- Nemesis access item, tracked on the Delves tab's Weekly Items row.
-- Centralised for the same reason the trove IDs are: this ID changed between
-- seasons and was hardcoded in DelveGuide_UI_Delves.lua, so the row silently
-- tracked a retired Season 1 item once 12.1 replaced it.
DelveGuideData.nemesisItem = {
    ITEM_ID = 275910,   -- "Scalebound Herald's Flute" (Season 2 / 12.1)
    NAME    = "Herald's Flute",
    -- Summons the Nemesis into ANY delve after you activate the Abandoned
    -- Restoration Stone (1h cooldown), and guarantees a Trovehunter's Bounty map
    -- if you have not looted one that week. Sources: Mislaid Curiosities, 5,000
    -- Undercoin from Naleidea Rivergleam in Silvermoon City, or the weekly prey
    -- quest "A Nightmarish Task".
    -- Season 1 (retired): 253342 "Beacon of Hope" -- functionally identical.
}

DelveGuideData.trove = {
    ITEM_ID      = 274374,   -- "Trovehunter's Bounty" (Season 2 / 12.1)
    AURA_ID      = 1293799,  -- buff applied while the bounty is active
    WEEKLY_QUEST = 95520,    -- "Purging the Vaults" -- the weekly that awards it
    -- Season 1 (retired): item 265714, aura 1254631
}

-- Coffer Key economy. The two currency IDs and the 100/600 numbers used to be
-- typed out separately in DelveGuide.lua, DelveGuide_Widget.lua,
-- DelveGuide_Checklist.lua, DelveGuide_UI_Roster.lua and
-- DelveGuide_UI_Delves.lua -- five files to edit whenever Blizzard reissues the
-- currency or moves the cap.
DelveGuideData.cofferKeys = {
    SHARD_CURRENCY_ID    = 3310,  -- "Coffer Key Shard" (verified in game via /dg currencydebug)
    RESTORED_CURRENCY_ID = 3028,  -- "Restored Coffer Key" (same source)
    SHARDS_PER_KEY       = 100,   -- 100 shards restore one key
    -- Weekly shard cap. Only a fallback: every read prefers the live
    -- maxWeeklyQuantity off GetCurrencyInfo and drops to this when the currency
    -- has not been discovered yet on this character.
    SHARD_WEEKLY_CAP     = 600,
}


-- ── Labyrinths (Patch 12.1.5) ──────────────────────────────
-- Not delves, and never treated as one. Inside a Labyrinth, scenario type 8,
-- diffID 208 and diffName "Delves" are all IDENTICAL to a real delve, so every
-- cheap test says "delve". instanceID is the only stable discriminator: 3043
-- held across tiers 11, 1 and 8 on PTR build 69594. Outdoors the Labyrinth POI
-- comes back from GetDelvesForMap like any delve and is keyed by its widget
-- set; without that set listed here it rendered as a quarantined
-- "[Missing Translation] Unknown Variant Text" row. See PTR_12.1.5_Findings.md.
-- verifiedBuild is the PTR build the IDs were read from. Content there was
-- still placeholder ("[PH]" scenario names), so re-check on the launch build.
-- Vault credit is granted every three chambers cleared (3 / 6 / 9), at any
-- tier -- see DelveGuide.LogLabyrinthRun. The Kindo'jan kill at Tier 8+ is a
-- separate weekly reward (item 285875: one more vault credit and a Heroic Soul
-- Fragment, once per week per character); it is a tip, not counted in tallies.
DelveGuideData.labyrinths = {
    { name = "The Labyrinth of Kindo'jan", instanceID = 3043, widgetSetID = 2316, verifiedBuild = 69594 },
}
-- Delve glove enhancements (12.1.5, "Ancient Hash'ey Battle Art"): permanent
-- bonuses that only work inside delves (about two procs a minute), for gloves
-- of item level 334 or below. Warband-bound items, not consumed; they are
-- Labyrinth of Kindo'jan renown rewards (renown 3/5/7/9 on build 70077 --
-- the levels moved once already, so they are not shown). Enchant IDs, names
-- and effects from client data (PTR_12.1.5_Findings.md 7.4). Keyed by the
-- enchant ID in the gloves' item link (item:itemID:ENCHANT:...), which is
-- what the checklist reads. The checklist only ever shows the green
-- "applied" line (Thunderz, 2026-09-29: no red reminder); the Loot tab
-- lists them.
DelveGuideData.delveGloveEnhancements = {
    [8727] = { name = "Falco Strikes",     effect = L["Strikes a nearby enemy for Nature damage; each strike has a 20% chance to strike again."] },
    [8728] = { name = "Ursine's Ironhide", effect = L["A damage-absorbing shield for 15s."] },
    [8729] = { name = "Heat Wave",         effect = L["Flames for 20s, dealing Fire damage every 4s split among nearby enemies."] },
    [8730] = { name = "Eye of the Lynx",   effect = L["Haste and Leech for 15s, for you and a random nearby ally."] },
}
DelveGuideData.DELVE_GLOVE_ENHANCEMENT_MAX_ILVL = 334

-- Derived lookups; the table above is the single source of truth.
DelveGuideData.labyrinthInstances  = {}   -- instanceID  -> name
DelveGuideData.labyrinthWidgetSets = {}   -- widgetSetID -> name
for _, lab in ipairs(DelveGuideData.labyrinths) do
    DelveGuideData.labyrinthInstances[lab.instanceID]   = lab.name
    DelveGuideData.labyrinthWidgetSets[lab.widgetSetID] = lab.name
end

-- ------------------------------------------------------------
-- Labyrinth tab content (D4). Two kinds of fact live here:
--
--   * numbers we have SEEN: a vault credit every three chambers at any
--     tier, nine chambers in a full run (achievement 63721), on build
--     69594. These are what `tips` says.
--   * rewards, keyed by the game IDs they come from (client data, build
--     70077, PTR_12.1.5_Findings.md 7.1), so the tab can ask the game which
--     ones this account already has: achievementID (titles, and the tier
--     ladder), itemID (toys), mountID. Title IDs are NOT used: they
--     renumbered between PTR builds, the achievements did not. Rows with no
--     ID (the transmog, not found in the data) stay verified=false and
--     render with an "unverified" tag.
--
-- Reward `name` is game data and stays unwrapped; `source` is prose and is
-- wrapped, the same split the loot rows use.
-- ------------------------------------------------------------
DelveGuideData.labyrinthContent = {
    verifiedBuild     = 70077,
    chambersPerRun    = 9,
    chambersPerCredit = 3,
    -- "3 chambers on Tier N" for N = 1..11, in tier order; each one unlocks
    -- the next tier. The IDs are not contiguous (Tiers 1-3 were added later).
    tierAchievements  = { 63863, 63864, 63865, 63846, 63847, 63848, 63849, 63850, 63851, 63852, 63853 },
    statChambers      = 63730,   -- statistic: Labyrinth chambers completed
    statKills         = 63731,   -- statistic: Kindo'jan defeated
    rewards = {
        { name="Loa-Blessed Wayfarer",              group="Mount",        mountID=3144, achievementID=63715, source=L["Kindo'jan solo on Tier 11 (Let Me Solo Him)"] },
        { name="Loa-Blessed",                       group="Titles",       achievementID=63716, source=L["defeat Kindo'jan"] },
        { name="Maze Runner",                       group="Titles",       achievementID=63722, source=L["9 chambers in one run on Tier 11"] },
        { name="Treasure Hound",                    group="Titles",       achievementID=63717, source=L["find every Sturdy Chest"] },
        { name="Lockpickin'",                       group="Titles",       achievementID=63719, source=L["open the hidden locked door 20 times"] },
        { name="Lone Raider",                       group="Titles",       achievementID=64118, source=L["Tier 11 solo: 9 chambers, no lives lost"] },
        { name="Fabled Vanquisher of The First Hash'ey", group="Titles",  achievementID=64039, source=L["Kindo'jan solo on Tier 11 before the first weekly reset after 12.1.5 -- a one-week window"] },
        { name="of the Labyrinth",                  group="Titles",       renown=9, source=L["Labyrinth renown 9"] },
        { name="Loa-Blessed Victory",               group="Toys",         itemID=280820, source=L["Kindo'jan drop"] },
        { name="Trail of Halazzi",                  group="Toys",         itemID=280821, source=L["Ancient Chest"] },
        { name="Nalorakk's Strength Charm",         group="Toys",         itemID=280822, source=L["Ancient Chest"] },
        { name="Feathers of Akil'zon",              group="Toys",         itemID=280823, source=L["Ancient Chest"] },
        { name="Rite of Jan'alai's Flame",          group="Toys",         itemID=280825, source=L["Ancient Chest"] },
        { name="Kinduru's Spiriting Quill",         group="Toys",         itemID=286643, source=L["quest in Eversong Woods"] },
        { name="Troll-themed mini-set",             group="Transmog",     source=L["helm, shoulders and cape"],                verified=false },
        { name="Amani back piece",                  group="Transmog",     source=L["separate from the mini-set"],              verified=false },
        { name="Two Mythic-track armor pieces",     group="Weekly quest", source=L["your choice, from a six-step weekly chain"] },
    },
    tips = {
        L["Vault credit lands every 3 chambers cleared, at any tier -- it is not tied to a boss kill."],
        L["A run is up to 9 chambers, which is three vault credits."],
        L["Kindo'jan on Tier 8 or higher also pays out once a week per character: one more vault credit and a Heroic Soul Fragment."],
        L["Labyrinth renown unlocks Rank 5 curios (from Bountiful Coffers and Hidden Troves in Tier 8+ Labyrinths) and the delve glove enhancements listed on the Loot tab."],
    },
}

-- ============================================================
-- SECTION 2: DELVE MAP PINS
-- ------------------------------------------------------------
-- mapID = WoW uiMapID for the zone
-- x, y  = 0.0–1.0 fractions (in-game /way coords divided by 100)
--
-- Zone mapIDs:
--   2393 = Silvermoon City     (Collegiate Calamity, The Darkway)
--   2437 = Zul'Aman            (Atal'Aman, Twilight Crypts)
--   2395 = Eversong Woods      (The Shadow Enclave)
--   2424 = Isle of Quel'Danas  (Parhelion Plaza)
--   2413 = Harandar            (The Grudge Pit, The Gulf of Memory)
--   2405 = Voidstorm           (Shadowguard Point, Sunkiller Sanctum)
--
-- Coordinates verified from in-game map data (March 2026).
-- ============================================================
DelveGuideData.mapPins = {
    -- ── Silvermoon City (2393) ────────────────────────────
    { name="Collegiate Calamity", mapID=2393, x=0.3989, y=0.5359 },  -- verified in-game
    { name="The Darkway",         mapID=2393, x=0.3930, y=0.3178 },  -- verified in-game

    -- ── Zul'Aman (2437) ───────────────────────────────────
    { name="Atal'Aman",           mapID=2437, x=0.2426, y=0.5288 },  -- verified in-game
    { name="Twilight Crypts",     mapID=2437, x=0.2592, y=0.8417 },  -- verified in-game

    -- ── Eversong Woods (2395) ─────────────────────────────
    { name="The Shadow Enclave",  mapID=2395, x=0.4549, y=0.8638 },  -- verified in-game

    -- ── Isle of Quel'Danas (2424) ─────────────────────────
    { name="Parhelion Plaza",     mapID=2424, x=0.4850, y=0.5200 },  -- verified in-game

    -- ── Harandar (2413) ───────────────────────────────────
    { name="The Grudge Pit",      mapID=2413, x=0.7051, y=0.6535 },  -- verified in-game
    { name="The Gulf of Memory",  mapID=2413, x=0.3666, y=0.4953 },  -- verified in-game

    -- ── Voidstorm (2405) ──────────────────────────────────
    { name="Shadowguard Point",   mapID=2405, x=0.3705, y=0.4880 },  -- verified in-game
    { name="Sunkiller Sanctum",   mapID=2405, x=0.5524, y=0.4741 },  -- verified in-game

    -- ── The Coiled Isle (2512) -- 12.1 Season 2 ───────────
    { name="Gnarldor Isle",       mapID=2512, x=0.6445, y=0.7771 },  -- verified in-game
    { name="The Ring of Glory",   mapID=2512, x=0.7126, y=0.5654 },  -- verified in-game
    -- Venomfall Deeps (S2 Nemesis) entrance: The Serpent's Tail -- intentionally
    -- not pinned here (Nemesis delves aren't rotational). It lives in
    -- DelveGuideData.nemesisEntrances, which the Nemesis tab reads.
}


-- Companion friendship/renown faction. Valeera Sanguinar = 2744, confirmed in
-- the 12.1.5 faction sweep. The Companion tab used to find this by matching
-- "Valeera"/"Sanguinar" against 501 factions three times over, which never
-- matched on ruRU/zhCN/zhTW/koKR clients. It now asks C_DelvesUI first and
-- falls back to this constant. Update at a season flip if the companion changes.
DelveGuideData.companionFactionID = 2744

-- ============================================================
-- SECTION 3: CURIOS
-- ============================================================
-- Season 2 (12.1) curio set. Season 1's curios were retired at the season
-- flip. Confirmed via wowhead / in-game (Aug 2026). ranking "?" until the
-- meta settles. id / ids are the curio's spell IDs, one per rank, Rank 1 to
-- Rank 5 (build 70077, PTR_12.1.5_Findings.md 7.4): the Companion tab
-- matches a socketed curio by them, and by English name only as a last
-- resort, so a missing rank means no match on a non-English client. 12.1.5
-- adds a Rank 5 to every curio (from Tier 8+ Labyrinth coffers).
DelveGuideData.curios = {
    -- ── Combat ──
    { name="Corrosive Bilespear",        id=1248877, ids={1248878, 1248877, 1248876, 1248875, 1315061}, description=L["Chance in combat for your companion to impale the highest- and lowest-health nearby targets for tremendous Nature damage."], curiotype="Combat",  ranking="?" },
    { name="Ouroboric Curse",            id=1248856, ids={1248856, 1248858, 1248859, 1248860, 1315060}, description=L["At <50% HP: Horrify nearby enemies 6s; you gain +20% primary & +50% leech/avoid/speed for 20s (2 min cd)."],                                          curiotype="Combat",  ranking="?" },
    { name="Essence Trap",               id=1288788, ids={1288788, 1288789, 1288790, 1288791, 1315062}, description=L["In combat your companion may place a trap. An enemy within 3 yds triggers it: slows 20% for 5s, then detonates for moderate Nature damage and stuns for 5s."], curiotype="Combat",  ranking="?" },
    { name="Viperwind Idol",             id=1288794, ids={1288794, 1288796, 1288797, 1288798, 1314570}, description=L["Your spells can turn you into a venom vortex for 15s: nearby enemies take Nature damage every 0.5s, you take less damage (up to 50%), and your venom trail explodes afterwards. Rank 5 also pulls in enemies beyond 8 yds."], curiotype="Combat",  ranking="?" },
    -- ── Utility ──
    { name="Soul-Cracking Dreamcatcher", id=1248899, ids={1248899, 1248898, 1248897, 1248896, 1315064}, description=L["When a party member interrupts or crowd-controls an Elite, that enemy takes +15% damage for 10s (stacks up to 1)."],                                     curiotype="Utility", ranking="?" },
    { name="Dundun's Favor",             id=1248894, ids={1248895, 1248894, 1248893, 1248892, 1315063}, description=L["In combat a Mislaid Spirit may appear; walking over a Mislaid Curiosity/Spirit fires 4 Volatile Sprites at random enemies. Curiosity contents auto-loot."], curiotype="Utility", ranking="?" },
    { name="Venom Infusion",             id=1288782, ids={1288782, 1288783, 1288785, 1288786, 1315065}, description=L["On entering combat the party is Poisoned: 1% current HP/min as Nature, but +1% move & +1% haste per 5% HP missing (reversed for the first 6s)."],       curiotype="Utility", ranking="?" },
    -- Read off Valeera's trait node on the PTR (2026-09-07, /dg export #2/#3):
    -- spell 1288805, entry 137816. Description from C_Spell.GetSpellDescription,
    -- markup stripped.
    { name="Dusty Loa Totem",            id=1288805, ids={1288801, 1288803, 1288804, 1288805, 1314978}, ranking="?", description=L["On entering combat, and every 60s, gain Might of the Loa (+20% max health, +12% Strength) or Grace of the Loa (+20% Speed, +12% Haste) for 30s."], curiotype="Utility" },
}

-- ============================================================
-- SECTION 3b: POISONS  (new 12.1 choice node -- independent of Valeera's role)
-- ------------------------------------------------------------
-- base=true are available from the start; base=false unlock via quests.
-- No source crowns a "best" one, so `use` is an effect-based hint, not a meta.
-- ============================================================
DelveGuideData.poisons = {
    { name="Bloodcrypt Toxin",               id=1251120, base=true,  effect=L["Enemies hit deal -10% damage & -10% Haste (20s)."],                                  use=L["Survivability -- solo, progression, high tiers."] },
    { name="Poison of the Forgotten Master", id=1249934, base=true,  effect=L["+5% damage, stacking every 3s up to 5 -- ALL stacks are lost when you take damage."], use=L["Best when you can avoid damage; weak while getting hit."] },
    { name="Soulthirst Venom",               id=1250826, base=true,  effect=L["+10% Leech / Avoidance / Speed."],                                                   use=L["Niche stat-stick."] },
    { name="Frostheart Venom",               base=false, effect=L["Enemies hit: -30% movement and -20% melee/ranged/cast speed (10s)."],               use=L["Strong control/defense vs melee & caster packs."] },
    { name="Phantasmal Spore Toxin",         base=false, effect=L["Enemies hit are interrupted and feared for 1s."],                                    use=L["Interrupt-heavy or caster-dense pulls."] },
    { name="Bursting Toad Toxin",            base=false, effect=L["Enemies hit occasionally burst: Nature damage every 1s for 8s to enemies within 8 yds."], use=L["Extra AoE for trash-heavy runs."] },
}

-- ============================================================
-- SECTION 4: NOTABLE LOOT
-- ------------------------------------------------------------
-- Field convention, added in the 2026-09-06 Season 2 audit so the NEXT audit
-- is a diff rather than a re-read:
--   season   = the season the item was introduced in (1 = 12.0, 2 = 12.1).
--              NOT "retired in": the Season 1 trinkets and weapons below still
--              drop from the delves that carried over into Season 2.
--   source   = where it comes from, in as few words as are actually known.
--   verified = false marks a row taken from a web source and never seen on a
--              live client. Absent means the row predates this convention.
--
-- Audit note (2026-09-06): no public source lists a Season 2 delve-exclusive
-- TRINKET or WEAPON -- Season 2 delve gear appears to be the generic seasonal
-- track, not named pieces like Season 1's. The named Season 2 delve rewards
-- are all cosmetic, and are listed below with slot="Cosmetic". Nothing renders
-- them yet: DelveGuide_UI_Loot.lua only draws the "Trinket" and "Weapon"
-- groups, so surfacing them needs a Cosmetic section added there.
-- Cosmetic item IDs from https://conquestcapped.com/guides/wow/midnight-delves-rewards/
-- ============================================================
DelveGuideData.loot = {
    -- ── Season 1 (12.0) ───────────────────────────────────
    { name="Withered Saptor's Paw",        id=251782, slot="Trinket", season=1, source=L["delve"], notes=L["Crits grant Agility / main stat"] },
    { name="Desecrated Chalice",           id=251790, slot="Trinket", season=1, source=L["delve"], notes=L["Tank: on-damage versatility + damage"] },
    { name="Ever-Collapsing Void Fissure", id=251786, slot="Trinket", season=1, source=L["delve"], notes=L["On-use ramping haste"] },
    { name="Glorious Crusader's Keepsake", id=251792, slot="Trinket", season=1, source=L["delve"], notes=L["RNG incarnate idol"] },
    { name="Holy Retributor's Order",      id=251791, slot="Trinket", season=1, source=L["delve"], notes=L["On-hit damage + heal"] },
    { name="Lost Idol of the Hash'ey",     id=251783, slot="Trinket", season=1, source=L["delve"], notes=L["On-hit summons a companion"] },
    { name="Sealed Chaos Urn",             id=251787, slot="Trinket", season=1, source=L["delve"], notes=L["On-use all-stat buff"] },
    { name="Sylvan Wakrapuku",             id=251784, slot="Trinket", season=1, source=L["delve"], notes=L["On-hit physical proc"] },
    { name="Void-Reaper's Libram",         id=251785, slot="Trinket", season=1, source=L["delve"], notes=L["Damage proc + crit buff"] },
    { name="Ultradon Cuirass",             id=264694, slot="Trinket", season=1, source=L["delve"], notes=L["Tank on-use absorb"] },
    { name="Gift of Light",                id=251788, slot="Trinket", season=1, source=L["delve"], notes=L["Healer: on-hit ally stat buff"] },
    { name="Cosmic Bell",                  id=264701, slot="Trinket", season=1, source=L["delve"], notes=L["Healer on-use"] },
    { name="Consecrated Chalice",          id=251789, slot="Trinket", season=1, source=L["delve"], notes=L["Healer on-use absorb"] },
    { name="Lightgrasp Worldroot",         id=251935, slot="Weapon",  season=1, source=L["delve"], notes=L["Staff with a delve-only banish ability"] },
    { name="Radiant Foil",                 id=251885, slot="Weapon",  season=1, source=L["delve"], notes=L["2-set 1h sword with on-hit proc"] },
    { name="Abyss Sabre",                  id=251884, slot="Weapon",  season=1, source=L["delve"], notes=L["2-set 1h sword with on-hit proc"] },

    -- ── Season 2 (12.1, The Coiled Isle) ──────────────────
    -- Every row here is verified=false: sourced from the web, never seen in game.
    { name="Apophic Soul Crusher",         id=275657, slot="Cosmetic", season=2, verified=false, source=L["Azta'rec, solo Tier ??"],           notes=L["Mount"] },
    { name="Corroded Soul Crusher",        id=276162, slot="Cosmetic", season=2, verified=true,  source=L["Telemancer Astrandis, 10 Voidlight Marl"], notes=L["Mount (guides say Delver's Journey rank 5 unlocks it)"] },
    { name="Delver's Arcane Golem",        id=262496, slot="Cosmetic", season=2, verified=false, source=L["Sturdy Chest, Gnarldor Isle"],      notes=L["Mount"] },
    { name="Giganto Manis",                id=257199, slot="Cosmetic", season=2, verified=false, source=L["Glory of the Midnight Delver"],     notes=L["Mount -- meta achievement"] },
    { name="Apophic Patagia",              id=276163, slot="Cosmetic", season=2, verified=false, source=L["Azta'rec, any difficulty"],         notes=L["Back"] },
    { name="Ophidian Patagia",             id=276165, slot="Cosmetic", season=2, verified=true,  source=L["Naleidea Rivergleam, 2500 Undercoin"], notes=L["Back"] },
    { name="Corroded Patagia",             id=276164, slot="Cosmetic", season=2, verified=false, source=L["Season 2 delves (exact source unverified)"], notes=L["Back"] },
    { name="Corrosive Victory",            id=275988, slot="Cosmetic", season=2, verified=false, source=L["Season 2 Nemesis intro questline"], notes=L["Toy"] },
    { name="Effigy of Dundun",             id=276189, slot="Cosmetic", season=2, verified=true,  source=L["Telemancer Astrandis, 10 Voidlight Marl"], notes=L["Toy"] },
    -- Telemancer Astrandis' stock, /dg export #37 on 2026-09-06 (22 items, all
    -- priced in Voidlight Marl). Listed: the two above plus the two delve
    -- items below. Not listed: housing decor (Amani awning, brazier post,
    -- totem, ritual stone, memorial...), the Reliquary Expedition bag/notes,
    -- the Cosmetic Surprise Bag, and seven 500-Marl housing chests (Twilight
    -- Tabernacle, Fungal Chest, Amani Strongbox, Ancient Kaldorei Coffer,
    -- Root-Wrapped Reliquary, Corewarden's Spoils, Delver's Bountiful Coffer)
    -- that export #37 had caught uncached and #38 named.
    { name="Corrosive Reticule",           id=276536, slot="Cosmetic", season=2, verified=true,  source=L["Telemancer Astrandis, 10 Voidlight Marl"], notes="" },
    { name="Delve-O-Bot 7001: Midnight Software Update Chip", id=275936, slot="Cosmetic", season=2, verified=true, source=L["Telemancer Astrandis, 10 Voidlight Marl"], notes="" },
    -- Naleidea Rivergleam's stock, read off the PTR with /dg export #36 on
    -- 2026-09-06 (Silvermoon City, 40 items, all priced in Undercoin). Listed:
    -- the mounts, pets, toys and transmog. Not listed: the 15 housing-decor
    -- items (Amani grill, urns, tapestry, canoe...), the consumables (Starter
    -- Kit, Coffer Key Glue, Restored Coffer Keys, Undercoin/Marl pouches) and
    -- the flute, which is DelveGuideData.nemesisItem. Item types not stated
    -- where the name alone does not make them certain; hover shows them.
    { name="Kreepah'zoyd",                 id=262393, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 10000 Undercoin"], notes="" },
    { name="Corewarden's Hearthstone",     id=265100, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 10000 Undercoin"], notes=L["Hearthstone toy"] },
    { name="Midnight Delver's Flare Gun",  id=264414, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes="" },
    { name="Ensemble: Sprawling Garb",     id=263520, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes=L["Transmog set"] },
    { name="Ensemble: Osseoclad's Wear",   id=263574, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes=L["Transmog set"] },
    { name="Ensemble: Elder Moss Outfit",  id=263575, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes=L["Transmog set"] },
    { name="Ensemble: Rampant Thorn Armor",id=263576, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes=L["Transmog set"] },
    { name="Arsenal: Rootlands Weaponry",  id=263577, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 5000 Undercoin"],  notes=L["Transmog weapon set"] },
    { name="Spirit Effigy",                id=284056, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2500 Undercoin"],  notes="" },
    { name="Hexbinder's Spaulders",        id=284055, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2500 Undercoin"],  notes=L["Transmog"] },
    { name="Twilight Magus's Cowl",        id=264860, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2500 Undercoin"],  notes=L["Transmog"] },
    { name="Gilded Twilight Spaulder",     id=264853, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2500 Undercoin"],  notes=L["Transmog"] },
    { name="Dewy Vinepouch",               id=264849, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2500 Undercoin"],  notes=L["Transmog"] },
    { name="Well Urned Rest",              id=279289, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2000 Undercoin"],  notes="" },
    { name="Sin'dorei Gravestone",         id=262951, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2000 Undercoin"],  notes="" },
    { name="Vilebranch Lifeseer",          id=264856, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 2000 Undercoin"],  notes=L["Transmog"] },
    { name="L00T RAID-R Mini",             id=244193, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 1000 Undercoin"],  notes="" },
    { name="Delve-O-Bot 7001",             id=230850, slot="Cosmetic", season=2, verified=true, source=L["Naleidea Rivergleam, 500 Undercoin"],   notes="" },
}


-- ============================================================
-- SECTION 5: FUTURE / PATCH NOTES
-- ============================================================
-- The two Season 2 delve currencies, described once. Every tab that mentions
-- them reads these (Loot, Voidforge, Future) so the wording cannot drift
-- (review 1.8). What they are, from Thunderz's live play (2026-09-06), which
-- outranks the tooltip's flavour text ("transmutable into powerful
-- equipment ... once per difficulty level"):
--   * Nebulous Voidcore = a BONUS-ROLL token: after a boss or a completed
--     run you spend one to roll for additional loot. It does NOT drop from
--     delves at any tier -- the Great Vault awards them, and from the week of
--     Oct 6 Orin Straylight trades one more a week for gold, Voidlight Marl or
--     Veteran crests (Blizzard, 2026-09-29). A roll can be used after a Bountiful Delve
--     of ANY tier (Thunderz rolled after a Tier 1, PTR 2026-09-06), so
--     MIN_VOIDCORE_TIER in DelveGuide_Voidforge.lua is only about where a roll
--     is WORTH spending -- the end-of-run loot pool is max from Tier 8.
--   * Ascendant Venomstone = the UPGRADE material, and it upgrades weapons and
--     trinkets and necks ONLY (Blizzard's 12.1.5 dev notes: weapon/trinket/necklace)
--     -- hence the Voidforge tab's slot list is those five slots. The 12.1.5
--     content update notes add: only a FULLY UPGRADED Season 2 Hero or Myth
--     piece (or a max-quality Tidal Crafted one) takes them. Blizzard lists the
--     sources; the 100% drop rate, the once-per-item rule, the item level 344
--     exclusion and the resulting levels (Hero 328, Myth 340; crafted 325 and
--     338) are from Wowhead's guide (2026-10-09). No source states a quantity,
--     so the note gives none.
DelveGuideData.currencyNotes = {
    voidcore   = L["Bonus-roll token. After a raid boss, Mythic+ dungeon, Bountiful Delve (any tier -- Tier 8+ has the max loot pool) or Nightmare Prey Hunt, spend one to roll for additional loot; one item per difficulty level until your spec's pool is exhausted. They don't drop from delves: the Great Vault awards them, and Orin Straylight trades one more a week (gold, Voidlight Marl or Veteran Crests)."],
    venomstone = L["Upgrade material: 10 take one fully upgraded Hero or Myth weapon, trinket or necklace a step further (Hero to 328, Myth to 340), once per item. Unlock them at Orin Straylight, by the Catalyst in Silvermoon City: 'Ancient Depths, Ancient Venom', then 'Ascending with Venomstones' from the Oct 20 reset. After that they always drop from Tier 11 Bountiful Delves, Heroic and Mythic raid bosses, Mythic+ 10 and higher, and the Champion chest from Nightmare Prey hunts."],
}

DelveGuideData.future = {
    -- ── Later in Season 2 (12.1) ────────────────────────────
    { category=L["Later in Season 2"], note=string.format(L["Ascendant Venomstone: %s"], DelveGuideData.currencyNotes.venomstone) },
    -- ── Eclipse (Patch 12.2) and Season 3 ───────────────────
    -- BlizzCon 2026, checked 2026-10-01 against Blizzard's "What's Next" panel
    -- recap and roadmap graphic. Only what Blizzard itself said: its text
    -- gives no level number for Valeera (press reports 100) and no delve tier
    -- change, and Agony Mode is a Prey difficulty, not a delve one.
    { category=L["Eclipse (Patch 12.2) and Season 3"], note=L["Announced at BlizzCon 2026 for early 2027. Season 3 starts shortly after the patch; Blizzard's timing and details can still change."] },
    { category=L["Eclipse (Patch 12.2) and Season 3"], note=L["A new Nemesis, Astalor Bloodsworn, arrives with Season 3 and brings optional challenges."] },
    { category=L["Eclipse (Patch 12.2) and Season 3"], note=L["More variations for the existing delves. Blizzard's roadmap also lists new delves, with no details yet."] },
    { category=L["Eclipse (Patch 12.2) and Season 3"], note=L["Valeera's level cap rises again, and there are new curios to find."] },
    -- The pre-launch Labyrinth notes that sat here (written before the PTR,
    -- some since contradicted) went with 2.0.0: the Labyrinth tab covers it.
}

-- ============================================================
-- ============================================================
-- SECTION 6: DELVE TIER REWARDS
-- coffer  = Bountiful Coffer base drop ilvl
-- vault   = Great Vault reward ilvl for completing this tier
-- ============================================================
-- Season 2 (12.1) item levels. coffer = end-of-run / Bountiful Coffer reward;
-- vault = the Great Vault item level that a delve of THAT TIER contributes.
-- Without a Restored Coffer Key, end-of-run caps at Tier 3 (272).
--
-- IMPORTANT: the vault column is per-TIER, not the reward you'll actually get.
-- A Great Vault slot pays out at the level of your Nth-best activity (N = 2, 4,
-- 8), so a single Tier 9 run does NOT mean a 305 reward -- if your 2nd-best
-- activity that week was Tier 8, slot 1 pays at Tier 8. The Delves tab reads
-- the real numbers from C_WeeklyRewards; this table is only a per-tier guide.
--
-- vault values marked (confirmed) were read off in-game Great Vault tooltips.
-- The community guide this was first sourced from had the upper tiers shifted
-- one step high (it listed T7=302 / T8=305). Use /dg vaultdebug to verify more.
DelveGuideData.tierRewards = {
    [1]  = { coffer=266, vault=279 },  -- vault confirmed in-game
    [2]  = { coffer=269, vault=282 },
    [3]  = { coffer=272, vault=285 },
    [4]  = { coffer=276, vault=289 },
    [5]  = { coffer=279, vault=292 },
    [6]  = { coffer=282, vault=295 },  -- inferred (between confirmed 292 and 298)
    [7]  = { coffer=292, vault=298 },  -- vault confirmed in-game
    [8]  = { coffer=295, vault=302 },  -- vault confirmed in-game
    [9]  = { coffer=295, vault=305 },  -- inferred
    [10] = { coffer=295, vault=305 },  -- inferred
    [11] = { coffer=295, vault=305 },  -- inferred
}

-- SECTION 7: SPEC -> VALEERA COMPANION RECOMMENDATIONS
-- ------------------------------------------------------------
-- Keys are WoW specIDs returned by GetSpecializationInfo().
-- companion = recommended Valeera role for that spec. This is the ONLY field
-- the UI renders (HUD, Curios tab, Companion tab); spec/role are labels.
--
-- This table used to also carry per-spec combat/utility curio picks and notes.
-- All six curios they named -- Mandate of Sacred Death, Porcelain Blade Tip,
-- Sanctum's Edict, Ebon Crown of Subjugation, Mantle of Stars, Time Lost Edict
-- -- were retired in 12.1. The curio rework changed the UI to stop rendering
-- them but left the data in place, so they kept leaking out through the Delves
-- tab's [Nemesis] tooltip and /dg specinfo. Removed in 1.8.9.
--
-- Do NOT re-add per-spec picks until the Season 2 meta settles and there is
-- data behind them -- the S2 curios in DelveGuideData.curios are all ranked "?"
-- for exactly that reason, and the Curios tab says so on screen.
-- ============================================================
DelveGuideData.specCurioRecs = {
    -- ── Tanks ─────────────────────────────────────────────────
    [250] = { spec="Blood Death Knight",    role="Tank",   companion="Damage Dealer" },
    [73]  = { spec="Protection Warrior",    role="Tank",   companion="Healer" },
    [66]  = { spec="Protection Paladin",    role="Tank",   companion="Damage Dealer" },
    [104] = { spec="Guardian Druid",        role="Tank",   companion="Damage Dealer" },
    [268] = { spec="Brewmaster Monk",       role="Tank",   companion="Healer" },
    [581] = { spec="Vengeance Demon Hunter",role="Tank",   companion="Damage Dealer" },
    -- ── Healers ───────────────────────────────────────────────
    [65]  = { spec="Holy Paladin",          role="Healer", companion="Healer" },
    [257] = { spec="Holy Priest",           role="Healer", companion="Healer" },
    [256] = { spec="Discipline Priest",     role="Healer", companion="Healer" },
    [105] = { spec="Restoration Druid",     role="Healer", companion="Healer" },
    [264] = { spec="Restoration Shaman",    role="Healer", companion="Healer" },
    [270] = { spec="Mistweaver Monk",       role="Healer", companion="Healer" },
    [1468]= { spec="Preservation Evoker",   role="Healer", companion="Healer" },
    -- ── DPS ───────────────────────────────────────────────────
    [70]  = { spec="Retribution Paladin",   role="DPS",    companion="Damage Dealer" },
    [71]  = { spec="Arms Warrior",          role="DPS",    companion="Healer" },
    [72]  = { spec="Fury Warrior",          role="DPS",    companion="Healer" },
    [251] = { spec="Frost Death Knight",    role="DPS",    companion="Damage Dealer" },
    [252] = { spec="Unholy Death Knight",   role="DPS",    companion="Damage Dealer" },
    [102] = { spec="Balance Druid",         role="DPS",    companion="Healer" },
    [103] = { spec="Feral Druid",           role="DPS",    companion="Healer" },
    [262] = { spec="Elemental Shaman",      role="DPS",    companion="Healer" },
    [263] = { spec="Enhancement Shaman",    role="DPS",    companion="Healer" },
    [258] = { spec="Shadow Priest",         role="DPS",    companion="Healer" },
    [259] = { spec="Assassination Rogue",   role="DPS",    companion="Healer" },
    [260] = { spec="Outlaw Rogue",          role="DPS",    companion="Healer" },
    [261] = { spec="Subtlety Rogue",        role="DPS",    companion="Healer" },
    [253] = { spec="Beast Mastery Hunter",  role="DPS",    companion="Damage Dealer" },
    [254] = { spec="Marksmanship Hunter",   role="DPS",    companion="Damage Dealer" },
    [255] = { spec="Survival Hunter",       role="DPS",    companion="Healer" },
    [265] = { spec="Affliction Warlock",    role="DPS",    companion="Healer" },
    [266] = { spec="Demonology Warlock",    role="DPS",    companion="Healer" },
    [267] = { spec="Destruction Warlock",   role="DPS",    companion="Healer" },
    [62]  = { spec="Arcane Mage",           role="DPS",    companion="Healer" },
    [63]  = { spec="Fire Mage",             role="DPS",    companion="Healer" },
    [64]  = { spec="Frost Mage",            role="DPS",    companion="Healer" },
    [269] = { spec="Windwalker Monk",       role="DPS",    companion="Healer" },
    [577] = { spec="Havoc Demon Hunter",    role="DPS",    companion="Healer" },
    [1480]= { spec="Devourer Demon Hunter", role="DPS",    companion="Healer" },
    [1467]= { spec="Devastation Evoker",    role="DPS",    companion="Healer" },
    [1473]= { spec="Augmentation Evoker",   role="DPS",    companion="Healer" },
}

-- ============================================================
-- GRADE COLORS
-- ============================================================
-- The one grade palette (Delves tab, Curios, HUD, widget, Settings). The
-- tier-list convention players already know, warm at the top and cool at the
-- bottom: S is the only salmon, so it never reads as D or F, and the warm top
-- grades stay visible over the HUD's green highlight (Thunderz, 2026-09-07 --
-- replaced two disagreeing palettes whose S was orange next to an orange D).
DelveGuideData.gradeColors = {
    S = "|cFFFF7F7F",
    A = "|cFFFFBF7F",
    B = "|cFFFFDF7F",
    C = "|cFFFFFF7F",
    D = "|cFFBFFF7F",
    F = "|cFF7FFF7F",
}
-- ============================================================
-- SECTION 8: CHANGELOG
-- ============================================================
DelveGuideData.changelog = {
    {
        version = "2.0.1",
        date    = "2026-12-01",
        entries = {
            "Marked compatible with patch 12.1.7. Nothing else changed.",
        }
    },
    {
        version = "2.0.0",
        date    = "2026-10-13",
        entries = {
            "Built for patch 12.1.5. It still runs on 12.1.0.",
            "New Labyrinth tab: this week's runs, your renown, how far up the tier ladder you are, the chambers you have seen with your own times, the rewards with the ones you already have marked, and a few tips. /dg lab opens it.",
            "Community rankings are the Oct 1 pass: 115 submissions across 42 variants.",
            "Russian clients: the first 12 delve variant names are recognised, from a player's /dg submit report.",
            "Loot tab: the four delve glove enhancements, what they do and where they come from. The checklist shows a green line when one is on your gloves.",
            "Curios: Viperwind Idol added, and Rank 5 curios (new in 12.1.5) are recognised in any language.",
            "Labyrinths: DelveGuide now recognises the Labyrinth of Kindo'jan. It is not a delve, so it no longer starts a delve timer or leaves half-empty rows in your history. It has its own in-run HUD -- chamber, tier, lives, objective and chambers cleared -- and its runs are logged and counted toward the weekly vault, one vault credit for every 3 chambers cleared, at any tier. When you leave, a summary says what the run came to.",
            "This is Labyrinth support rather than a Labyrinth guide: there are no route or chamber tips yet.",
            "The pre-entry checklist finally opens by itself, with the delve entrance dialog. It never fired automatically before: it was watching your target, and a delve entrance is not something you can target. You can drag it, and it remembers where you put it.",
            "A reload in the middle of a run no longer loses the run. The timer picks up where it was and the variant is kept, so the run still counts toward the rankings.",
            "The Victory screen now tells you how the run went against your own best for that delve and variant, and against the community median. The same line is printed to chat.",
            "New: keybindings for the window, HUD and widget; an addon compartment entry; a countdown to the daily variant rotation; a native map waypoint when you click a delve; a Cosmetics group on the Loot tab; and an About block in Settings.",
            "Nebulous Voidcores are bonus-roll tokens you spend after a boss or a completed run for extra loot -- they do not drop from delves at all. The Great Vault awards them, and Orin Straylight trades one more a week. Ascendant Venomstones upgrade weapons, trinkets and necks only, so the Voidforge priority list is those five slots; their drops start the week of Oct 20.",
            "Fixed: runs finished near the weekly reset could land in the previous week and go missing from your counts; the Loot tab errored on every render on 12.1.5; tier and lives are read from the delve's own header now, so they work in any language and inside a Labyrinth; the Companion tab reads Valeera's live role and curios from game data instead of the panel text.",
            "One grade palette everywhere now, in the tier-list convention: S salmon down to F green. The Debug tab is hidden unless you tick it on in Settings; the debug commands still run.",
            "Every string in the addon can now be translated. Copy Locales/TEMPLATE.lua, translate it, and open a pull request -- there are no translations yet, so English is unchanged.",
            "Under the hood: tabs reuse their frames instead of leaking a new set on every render, so the window no longer costs you frames-per-second over a session, and a broken tab can no longer take the whole window down.",
        }
    },
    {
        version = "1.11.2",
        date    = "2026-10-01",
        entries = {
            "Ready for patch 12.1.5: the Loot tab no longer errors after the patch removes an old item function.",
            "Clicking a delve opens the world map through Blizzard's own map code. The old way could leave map pins blocked in combat. The map only opens outside combat and restricted content; the waypoint is always set.",
            "Nebulous Voidcores are described correctly: bonus-roll tokens that don't drop from delves. For now the Great Vault awards them, and from the week of Oct 6 Orin Straylight trades one a week. The map tooltip's \"drops Nebulous Voidcore\" line is gone.",
            "Rankings updated from the Oct 1 pass: 115 submissions across 42 variants. Open Night (S), Venomous Vapors (C) and Fungal Pharmacon (D) are graded for the first time.",
        }
    },
    {
        version = "1.11.1",
        date    = "2026-09-05",
        entries = {
            "Hotfix: the HUD's lives counter had quietly stopped working after a game API change -- it showed \"--\" instead of your remaining lives, with no error to notice. Fixed.",
            "Marked compatible with patch 12.1.5.",
        }
    },
    {
        version = "1.11.0",
        date    = "2026-09-03",
        entries = {
            "Rankings updated from the latest round of submissions.",
            "Added French translations for delve variants.",
        }
    },
    {
        version = "1.10.3",
        date    = "2026-08-29",
        entries = {
            "Hotfix: changing target in a raid or delve could spam an error. Introduced in the last update -- sorry about that one.",
        }
    },
    {
        version = "1.10.2",
        date    = "2026-08-29",
        entries = {
            "Rankings refreshed from 89 submissions, now covering 37 variants. Adopt-a-thon and Totem Annihilation move up, Caustic Crush improves, and Infiltrate and Ameliorate is graded for the first time.",
            "Grades no longer flip back and forth between updates. Times are packed close together, so a variant sitting a few seconds either side of a grade boundary used to change letter almost every refresh even when nothing about it had really changed. A grade now only moves once its time is clearly past the line. Four grades held steady this update that would otherwise have flipped -- one of them by three seconds.",
        }
    },
    {
        version = "1.10.1",
        date    = "2026-08-29",
        entries = {
            "Fixed the Weekly Items row tracking the wrong item. It was still counting Season 1's Beacon of Hope, so it read None for everyone no matter what you were carrying. It now tracks the Scalebound Herald's Flute.",
            "The pre-entry checklist reminds you when you are carrying a flute, and tells you whether using it will get you this week's Trovehunter's Bounty map.",
            "Corrected the Nemesis tab. The flute summons the Nemesis into ANY delve once you have activated the Abandoned Restoration Stone -- you do not need to run Venomfall Deeps at all. Added the tooltip, the cooldown, and all three ways to get one.",
            "The pre-entry checklist now appears on non-English clients. It was matching your target against English delve names only, so it never opened for those players.",
        }
    },
    {
        version = "1.10.0",
        date    = "2026-08-29",
        entries = {
            "The History tab now shows community numbers: how many delvers have contributed, the most-run and fastest variants, and how much time picking a good one actually saves.",
            "It also compares your own Tier 8+ times against the community median, so you can see which variants you are quick on and where you are losing time.",
        }
    },
    {
        version = "1.9.3",
        date    = "2026-08-28",
        entries = {
            "Every delve variant is now recognised in at least one other language. German clients filled the last gaps automatically -- Adopt-a-thon, An Elementary Antidote, Caustic Crush, Eggsplosive Growth and Speaking Their Language had no translation on file in any language until now.",
            "Rankings refreshed from 87 submissions, now covering 36 variants. 12 grades moved. Eggsplosive Growth (A), Adopt-a-thon (B) and Speaking Their Language (D) are graded for the first time, so both Coiled Isle delves are now fully ranked.",
            "More fixes for oversized /dg submit codes, following on from the last update.",
        }
    },
    {
        version = "1.9.2",
        date    = "2026-08-26",
        entries = {
            "Rankings refreshed from 80 player submissions, now covering 33 variants. 23 grades moved, most of them upward -- the delves people run most are being cleared faster than the earlier data suggested. Biggest movers: Faculty of Fear D to B, Caustic Crush F to C, and The Darkway's Ogre Powered, Focusers Under Pressure and Leyline Technician all up a grade.",
            "Gnarldor Isle has a ranked variant again -- Minchi's Osseous Adventure, at F. It had been showing nothing since the minimum was raised to four players.",
            "Changed how grades are scaled. They used to be measured against whichever variant happened to be fastest, so if that one variant's time shifted, everything else moved with it. They are now measured against the middle of the pack, which holds steady as data comes in.",
            "March of the Arcane Brigade and An Elementary Antidote are graded for the first time.",
        }
    },
    {
        version = "1.9.1",
        date    = "2026-08-24",
        entries = {
            "Fixed /dg submit producing a code far too long to paste into the form. The list of unrecognised variants could grow without limit -- one report had a code over 116,000 characters past what the form accepts. The junk clears itself on your next login, and the code is capped from now on.",
            "/dg submit now reports unrecognised variants even when you have runs to send. It was only including them if you had no runs at all, so in practice they were never getting through.",
            "Added a Copy Form Link button to the /dg submit window, so you can get the form address out of the game without retyping it.",
            "The main window and the changelog window now close when you press ESC, like the rest of the game.",
            "Ten more Spanish variant names recognised, including four that had no Spanish entry at all.",
        }
    },
    {
        version = "1.9.0",
        date    = "2026-08-23",
        entries = {
            "Delve runs are now recorded on non-English clients. Before this they were not being saved at all, so those players had no run history and could not submit times.",
            "Clicking a delve now opens the map and sets the waypoint.",
            "Other non-English fixes: the Season 2 Nemesis delve no longer shows up as a regular delve, the [B] bountiful filter works, and variants stop being listed as untranslated once they have been added.",
            "Voidforge: item levels are colour-coded again, and \"Equipped average\" now matches your character sheet.",
            "Thanks to Kajunnas for reporting most of this.",
        }
    },
    {
        version = "1.8.8",
        date    = "2026-08-22",
        entries = {
            "Rankings updated from 66 submissions. Thank you to everyone sending times in -- this only works because you do.",
            "Changed how grades are worked out. Every run used to get averaged in together, so one bad one -- an AFK, a wipe, a disconnect -- could pull a whole variant down several grades on its own. Now each player counts once and the grade uses the middle time rather than the average, and a variant needs at least 4 different players before it gets graded at all. Most grades went up.",
            "Three variants dropped back to \"?\" until more players report them: Olds and Ends, Shadowy Supplies and March of the Arcane Brigade. Gnarldor Isle is the biggest gap -- none of its three variants have enough clears yet. Tier 8 or higher, then /dg submit.",
            "Spanish clients: ten more variants are recognised now, including all the Season 2 ones. Basalisk Blitz was also being logged as Bombing Run -- a different variant on a different delve -- which is fixed. Thanks to Kajunnas for sending the esMX dump.",
        }
    },
    {
        version = "1.8.7",
        date    = "2026-08-22",
        entries = {
            "Fixed runs being logged with no time on them. Two parts of the addon both cleared the run timer when a delve finished, so depending on which ran first the time could get wiped a moment before it was saved. If /dg submit kept telling you to go run more, this was why. Big thanks to Zaph0n for tracking it down.",
            "Fixed the delve tier not being detected while the in-run HUD is switched off. Those runs were being logged without a tier, which quietly filtered them out of the community rankings.",
            "The version number now shows in the window title and in /dg help, which makes bug reports a lot easier.",
        }
    },
    {
        version = "1.8.6",
        date    = "2026-08-21",
        entries = {
            "Rankings updated from 60 player submissions -- 7 variants shifted a grade, and Gnarldor Isle's 'Olds and Ends' picks up the first Season 2 ranking (A).",
            "A variant now needs times from at least three different players before it gets a grade, so one person's runs can't set a ranking on their own.",
            "Want the Coiled Isle delves and the venom variants ranked? Run them at Tier 8 or higher and hit /dg submit -- low-tier times get filtered out, so those are the ones we are short on.",
        }
    },
    {
        version = "1.8.5",
        date    = "2026-08-19",
        entries = {
            "Rankings updated from 54 player submissions -- 10 variants shifted a grade. Thanks to the 27 delvers sending times in; your handles are on the Settings tab.",
            "New: /dg resethud recentres the in-run HUD if it ends up somewhere awkward.",
        }
    },
    {
        version = "1.8.4",
        date    = "2026-08-18",
        entries = {
            "Rankings refreshed from 47 player submissions -- 9 variants changed grade. The Gravitational Effect (Sunkiller Sanctum) is the fastest measured variant so far. [Best] now marks each delve's fastest well-tested variant.",
            "Great Vault item levels now show what you'll actually receive, and History tracks vault progress per character instead of pooling your alts together.",
            "Curio and poison descriptions corrected -- a few were plain wrong. Corrosive Bilespear is a damage proc, and Poison of the Forgotten Master loses all its stacks when you take damage.",
            "Tier detection, the in-run HUD and the run timer are all more reliable, and the Trovehunter's Bounty row works again.",
            "New Coiled Isle variants added, the widget fits all 12 delves, and Bountiful runs are tagged in History.",
            "/dg submit now also reports variants your client doesn't recognise, which is how new and non-English variants get found. Thanks to everyone sending data in -- your handles are on the Settings tab.",
        }
    },
    {
        version = "1.8.3",
        date    = "2026-08-17",
        entries = {
            "The rankings are yours now! 36 player submissions covering 28 variants have replaced the old hand-estimated grades -- every rank below is an average Tier 8+ clear time.",
            "Biggest surprises: The Gravitational Effect (Sunkiller Sanctum) is the fastest variant measured at ~11m, Bombing Run / Trapped! / Loosed Loa all jumped from D-F up to A, and the old speed-meta picks Ogre Powered (S->B) and Sporasaur Special (A->D) didn't survive the stopwatch.",
            "[Best] flags were rebuilt from the data -- each delve now marks its fastest well-sampled variant.",
            "Thank you to the 18 delvers who sent times in. Your handles are on the Settings tab under Community Rankings -- send more with /dg submit and the next pass gets sharper.",
        }
    },
    {
        version = "1.8.2",
        date    = "2026-08-16",
        entries = {
            "Help rank the delves! DelveGuide already times your runs -- now /dg submit copies your clear times to paste into the community ranking form. The more players pitch in, the faster the new [?] variants get real rankings.",
            "New 'Your Fastest Variants' panel on the History tab: your average clear time per variant, fastest first.",
        }
    },
    {
        version = "1.8.1",
        date    = "2026-08-16",
        entries = {
            "Fixed: the new Coiled Isle delves (The Ring of Glory, Gnarldor Isle) and the new venom variants now show up in Active Today and the widget -- they were being detected but not displayed. Rankings show as [?] until routes are tested.",
            "The Delves tab now surfaces any active delve even when its exact variant isn't catalogued yet, so daily rotations of new variants won't vanish from Active Today.",
            "Loot: delve reward item levels updated to Season 2 -- end-of-run up to 295 at Tier 8+, and the Great Vault delve slot up to 305 (Hero).",
            "Curios tab refreshed for Season 2: Season 1's curios are gone and were replaced by the confirmed S2 set (Corrosive Bilespear, Ouroboric Curse, Essence Trap, Soul-Cracking Dreamcatcher, Dundun's Favor, Venom Infusion). Per-spec picks that pointed at retired curios were removed; a strong general pick (Corrosive Bilespear) is surfaced instead.",
            "Poisons: all six 12.1 poisons (3 base + 3 quest-unlocked) are now listed on the Curios and Companion tabs, with what each does and a rule-of-thumb pick.",
            "Future tab: cleared out stale entries and refreshed it with confirmed upcoming content -- Ascendant Venomstones later this season, and Labyrinths (the mega-delve) confirmed for patch 12.1.5.",
            "The Quests tab is now the Journey tab: it lists the Season 2 Delver's Journey rank unlocks (ranks 1-10) on top of the Delver's Call quest tracker. Open with /dg journey.",
            "Fixed the Trovehunter's Bounty status on the Delves tab -- it was checking old item/buff IDs and never lit up. It now shows Active (buff up), In Bags (item held), Done this week (weekly done), or None.",
            "Nemesis tab: the Azta'rec guide is expanded and corrected from the live guide -- clearer main-phase abilities, the intermission memory game (Sermon -> Echo), the intro questline for the Corrosive Victory toy, and exact rewards per difficulty.",
            "Season 2 currencies: Nebulous Voidcore is now tracked as the bonus-roll token. The new gear-upgrade material -- Ascendant Venomstone (10 per upgrade, guaranteed from Tier 11 Bountiful Delves) -- is flagged in the Voidforge and Loot tabs and lights up once it goes live later this season.",
            "Retired the old Patch 12.0.5 Voidforge upgrade loop (Elementary Shards / the 'Building the Voidforge' weekly quest).",
        }
    },
    {
        version = "1.8.0",
        date    = "2026-08-11",
        entries = {
            "Patch 12.1 / Season 2 ready! The Coiled Isle and its two new delves -- The Ring of Glory and Gnarldor Isle -- are fully integrated: map pins, Active Today detection, compact widget, and variant tracking.",
            "New Nemesis tab (replaces the Nullaeus tab): dedicated guide for Season 2's Nemesis delve, Venomfall Deeps, and its boss Azta'rec -- location (The Serpent's Tail, /way #2512 51.2 30.3), unlock requirements, mechanics, and rewards.",
            "Nullaeus isn't gone! Torment's Rise remains enterable as legacy content. The Nemesis tab keeps a compact Season 1 section: location, unlock, the Beacon of Hope skip, and exactly which rewards are still collectible vs. retired.",
            "Season 2 story variants added -- and good news: Season 1 variants (and all existing rankings) remain in rotation. Season 2 adds new venom/serpent variants on top of the existing pools rather than replacing them.",
            "Rankings for the new delves and new variants will be refined over the first weeks of Season 2 as routes get tested -- keep an eye on 1.8.x updates.",
            "Delver's Call: quests for The Ring of Glory and Gnarldor Isle will be auto-detected as soon as they're catalogued at Season 2 launch.",
            "New command: /dg export -- snapshots your current zone/delve/quest state to SavedVariables. Handy for bug reports: run it where something looks wrong and attach the file.",
            "Launch schedule: the new delves, Nemesis, and venom variants are live now (Aug 11). Bountiful Delves, Coffer Keys, and the seasonal Great Vault unlock with Season 2 on Aug 18 -- so the bountiful filter and key checklist stay quiet that first week. That's expected, not a bug.",
        }
    },
    {
        version = "1.7.17",
        date    = "2026-04-25",
        entries = {
            "New Voidforge tab: weekly Cores/Shards/Ascendant state, where-to-earn reference, slot upgrade priority (weapons & trinkets first, then armor by lowest ilvl), and alt stockpile rollup.",
            "New Quests tab (Delver's Call): tracks all 10 per-delve quests with 4 auto-detected states -- Available / In Progress / Banked (gold-highlighted sweet spot) / Turned In. Hold quests until close to max level for a big XP push.",
            "All 10 Delver's Call quest IDs catalogued from wowhead.com -- the tab is fully auto-detect on day one.",
            "Slash commands: /dg voidforge (alias /dg forge), /dg quests, /dg questscan (lists Delver's Call quests in your log + IDs).",
            "Roster snapshot now captures Voidforge state per character so the Alt Stockpile works without each alt being logged in right now.",
        }
    },
    {
        version = "1.7.16",
        date    = "2026-04-24",
        entries = {
            "CI Hotfix: Removed dead lib externals from .pkgmeta -- libraries now ship from the committed Libs/ folder. v1.7.15 failed to publish on CurseForge; this republishes the same code under a new tag. No functional changes.",
        }
    },
    {
        version = "1.7.15",
        date    = "2026-04-24",
        entries = {
            "Settings: Added 'Show only bountiful delves' checkbox to the Compact Widget section -- syncs with the [B] button and /dg bountiful.",
        }
    },
    {
        version = "1.7.14",
        date    = "2026-04-24",
        entries = {
            "New Feature: Bountiful-Only filter on the widget. Click the new [B] button in the widget header to hide all non-bountiful variants (gold = ON, grey = OFF).",
            "New Command: /dg bountiful -- toggles the same filter from chat.",
            "Improvement: Share button now respects the bountiful filter -- only broadcasts bountiful delves when the toggle is ON.",
        }
    },
    {
        version = "1.7.13",
        date    = "2026-04-24",
        entries = {
            "Fix: Companion tab now correctly displays Valeera's level (e.g. 38) by parsing the rank number out of the friendship 'Level X' string.",
        }
    },
    {
        version = "1.7.12",
        date    = "2026-04-24",
        entries = {
            "Fix: Companion XP now reads the correct friendship rank (80-level XP track) instead of the 1-8 reaction. The tab was showing 'Level 8' for Exalted reputations -- now shows the real rank.",
            "Improvement: Faction auto-discovery scans friendship factions before falling through to Major Factions and regular reputations.",
        }
    },
    {
        version = "1.7.11",
        date    = "2026-04-24",
        entries = {
            "Fix: /dg companionfaction <id> no longer hardcodes Major Faction type -- the renown lookup auto-detects whether the ID is a Major Faction or regular reputation.",
            "Improvement: Cached faction type self-corrects when the wrong API was guessed.",
        }
    },
    {
        version = "1.7.10",
        date    = "2026-04-23",
        entries = {
            "New Feature: Companion XP via Reputation -- the Companion tab now reads Valeera's XP/level from her reputation faction, so the progress bar works outside of delves too.",
            "New Command: /dg companionscan -- clears the cached companion faction so it re-scans on next open.",
            "New Command: /dg companionfaction <id> -- manually pin a faction ID if auto-discovery can't find it.",
        }
    },
    {
        version = "1.7.9",
        date    = "2026-04-23",
        entries = {
            "New Feature: Voidforge integration (Patch 12.0.5)! Surfaces across the widget, pre-entry checklist, history tab, world map tooltip, and loot tab.",
            "Widget: New 'Cores / Forge' line shows Nebulous Voidcore count and weekly shard progress.",
            "Checklist: New 'Voidforge weekly' row flags if you still owe shards before your next Bountiful Delve.",
            "History: Per-week summary now reports how many T8+ runs were Voidcore-eligible.",
            "Map: Active-delve tooltips now flag T8+ as Voidcore-eligible.",
            "Loot: New Voidforge Currencies section explains Nebulous / Elementary Shard / Ascendant Voidcores.",
        }
    },
    {
        version = "1.7.8",
        date    = "2026-04-23",
        entries = {
            "New Feature: Separate Widget Font Scale -- the compact widget now has its own independent font scale, decoupled from the main UI font.",
            "New Command: /dg widgetfont <0.6-2.0> -- adjusts only the widget font size.",
            "Settings: Added Widget Font Scale section with A-/A+/Reset buttons.",
        }
    },
    {
        version = "1.7.7",
        date    = "2026-04-23",
        entries = {
            "Fix: Compact widget now displays up to 10 active variants (previously capped at 8).",
            "Fix: /dg font command and Settings A-/A+/Reset buttons now resize the compact widget too.",
        }
    },
    {
        version = "1.7.6",
        date    = "2026-04-21",
        entries = {
            "Patch 12.0.5 Compatibility: Added interface version 120005 so the addon is no longer flagged as 'Out of Date' on the latest client.",
        }
    },
    {
        version = "1.7.5",
        date    = "2026-04-17",
        entries = {
            "Fix: Parhelion Plaza now detects correctly -- scanner queries mapID 2424 (the actual Isle of Quel'Danas uiMapID).",
            "Fix: Registered widget set ID 1799 for Parhelion Plaza so non-EN clients can resolve the localized delve name.",
            "Fix: Torment's Rise no longer logged as a missing translation -- correctly recognized as a Nemesis delve. Stale entries auto-purged on load.",
            "Improvement: POI scan dedup -- delves exposed on multiple map IDs are processed once instead of twice.",
            "New Command: /dg findplaza -- brute-force scans map IDs 2200-2700 to locate Parhelion Plaza POI for future map changes.",
        }
    },
    {
        version = "1.7.4",
        date    = "2026-04-12",
        entries = {
            "New Feature: Story variant captured in run history (e.g. 'Ogre Powered' displayed in the History tab and chat log).",
            "Localization: Traditional Chinese (zhTW) -- 4 new variant translations.",
            "Fix: HUD overlay font size now respects the fontScale setting.",
            "Fix: Spanish 'Trapped!' corrected to '¡Atrapados!'.",
            "Fix: Parhelion Plaza esES variants properly labeled.",
        }
    },
    {
        version = "1.7.3",
        date    = "2026-04-01",
        entries = {
            "Localization: Spanish (esES/esMX) now at full 30/30 variant coverage!",
            "New Command: /dg resetwidget -- resets widget position to center if lost off-screen.",
            "Fix: Widget now auto-detects off-screen position on load and resets to center.",
        }
    },
    {
        version = "1.7.2",
        date    = "2026-03-30",
        entries = {
            "Localization: Added 3 Traditional Chinese (zhTW) Darkway variants + alternate Mirror Shine translation.",
            "Fix: Replaced unicode characters (em dashes, checkmarks) that rendered as squares in WoW's default font.",
            "Data: Updated The Darkway coordinates in Silvermoon City to verified in-game location.",
            "Data: Cleaned up stale Future tab entries (removed already-live system changes and past releases).",
        }
    },
    {
        version = "1.7.1",
        date    = "2026-03-28",
        entries = {
            "Hotfix: Compact widget position reset for users upgrading from pre-1.7.0. You may need to reposition your widget once.",
            "Bug Fix: DataBroker (LDB) vault text now matches the main tracker format.",
        }
    },
    {
        version = "1.7.0",
        date    = "2026-03-27",
        entries = {
            "Localization: Expanded Italian (itIT) coverage from 17 to 26 variants.",
            "Bug Fix: HUD now works on non-English clients (variant, grade, tier, lives, nemesis, bountiful).",
            "Bug Fix: Great Vault tracker updated for Midnight API changes (was showing 0/8).",
            "Bug Fix: Restored Coffer Key now reads from currency system instead of item system.",
            "Bug Fix: World Quest counter now deduplicates quests across overlapping zones.",
            "Bug Fix: Vault row now shows actual reward ilvl instead of tier number.",
            "Bug Fix: Compact widget position now saves correctly across reloads.",
            "Improvement: Keys tracker shows (Capped) when weekly shard cap is reached.",
            "Improvement: Vault progress shows completions toward max threshold (e.g. 8/8).",
            "New Command: /dg huddump -- dumps localized HUD data for debugging.",
        }
    },
    {
        version = "1.6.2",
        date    = "2026-03-25",
        entries = {
            "Localization: Added Spanish (esES/esMX) variant translations - new language!",
            "Localization: Expanded Italian (itIT) coverage from 8 to 17 variants.",
            "Improvement: Active variants in the Delves tab are now sorted by rank (S first, F last).",
        }
    },
    {
        version = "1.6.1",
        date    = "2026-03-25",
        entries = {
            "Improvement: Missing translation notifications are now silent. A single one-time flag prints on login if untranslated variants exist on your client.",
            "Removed per-variant chat spam that fired during POI scanning on non-English clients.",
        }
    },
    {
        version = "1.6.0",
        date    = "2026-03-24",
        entries = {
            "New Feature: Share to Chat - share today's active variants to Party (left-click) or Guild (right-click) from the Delves tab and compact widget.",
            "New Feature: Completion Timer - live timer on the HUD during delve runs, saved to run history on completion.",
            "New Feature: Victory Screen now displays your completion time.",
            "New Feature: DataBroker text feed - info bar addons (Titan Panel, ElvUI, Bazooka) now show your top active variant and rank.",
            "Improvement: Delve flags ([Best], [Bug], [Mt], [Nemesis], [Bountiful], [TODAY]) are now interactive buttons with hover tooltips explaining each tag.",
            "Improvement: Added a 'What are Delves?' tooltip for new players (hover the ? in the Delves tab).",
            "Improvement: Missing translations are now automatically logged to SavedVariables with locale, delve name, and first-seen date. Check the Debug tab to review.",
            "Bug Fix: Restored Coffer Key item ID corrected in roster character cache.",
        }
    },
    {
        version = "1.5.1",
        date    = "2026-03-23",
        entries = {
            "Hotfix: Resolved a Lua error that triggered when hovering over protected UI elements with map tooltips enabled."
        }
    },
    {
        version = "1.5.0",
        date    = "2026-03-23",
        entries = {
            "Milestone: Thank you all so much for 25,000+ downloads! Your feedback and chat dumps make this addon possible.",
            "New Feature: Hover over active delves on the World Map to instantly see their Speed Grade and Variant!",
            "Settings: Added a toggle to enable/disable the new World Map tooltips.",
            "Bug Fix: The minimap toggle button in the settings menu now works flawlessly.",
            "Localization: Massive updates to German and Korean tracking, and added a workaround for a Blizzard spelling typo."
        }
    },
    {
        version = "1.4.7",
        date    = "2026-03-21",
        entries = {
            "Hotfix to fix Blizzard Spelling Error l0l",
            "Shadowguard Point Story Variant Captured Widlife"
        }
    },
    {
        version = "1.4.6",
        date    = "2026-03-21",
        entries = {
            "Minor localization additions to koKR client"
        }
    },   
    {
        version = "1.4.5",
        date    = "2026-03-21",
        entries = {
            "Localization Upgrade: Unknown variants are now safely quarantined with a [Missing Translation] tag instead of breaking the UI.",
            "Traditional Chinese (zhTW) Support: Added full variant translations for the zhTW client."
        }
    },    
    {
        version = "1.4.4",
        date    = "2026-03-21",
        entries = {
            "Hotfix: Fixed a Lua bug preventing localization dictionaries from loading on non-English clients."
        }
    },
    {
        version = "1.4.3",
        date    = "2026-03-21",
        entries = {
            "New Feature: Animated Victory Screen on Delve completion!",
            "Custom Audio: Plays a satisfying victory fanfare when you finish a run.",
            "UI Customization: You can now unlock, drag, and reposition the Victory popup via the Settings tab.",
            "Vault Tracking Fix: Bypassed a Blizzard API bug where World Bosses were counting as Delve completions. Vault tracking is now 100% accurate."
        }
    },
    {
        version = "1.4.2",
        date    = "2026-03-21",
        entries = {
            "New Companion Tab: Track Valeera/Brann's level, role, and XP progress.",
            "Live Curio Scanning: Compares your currently equipped curios against S-Tier spec recommendations and shows dynamic warnings.",
            "Smart Tier Auto-Detection: The In-Run HUD now automatically detects your Delve tier - no more /dg tier commands!",
            "Automated Vault Tracking: Auto-detected tiers are now seamlessly logged to your History tab.",
            "Resizable Windows: Both the Main Window and the In-Run HUD can now be dragged and resized.",
            "Korean (koKR) Support: Added full variant translation support for the Korean client.",
            "Localization Upgrade: Added graceful fallbacks to show all possible variants if a translated name isn't found.",
            "System Health Dashboard: Overhauled the Debug tab to show live API status, database size, and troubleshooting commands.",
            "Under the hood: Modularized the Pre-Entry Checklist and Compact Widget for better performance."
        }
    },
    {
        version = "1.4.0",
        date    = "2026-03-19",
        entries = {
            "Massive architecture refactor: extracted all 9 UI tabs into separate modules for better performance and maintainability.",
            "Added native LibDataBroker (LDB) support for the minimap button (supports Titan Panel, ElvUI, Bazooka, etc.).",
            "Added native TomTom support for all delve and nemesis waypoints.",
            "Loot Tab: Added native WoW item icons to all trinket and weapon rows.",
            "Roster Tab: Added class/spec icons to the character list.",
            "Roster Tab: Added interactive hover tooltips showing exact delve runs and highest Great Vault item level unlocked.",
        },
    },
    {
        version = "1.3.8",
        date    = "2026-03-18",
        entries = {
            "Fixed: variant detection and all badges now work on all non-English clients (KR, TW, CN, DE, FR, RU, etc.)",
            "Variant matching uses locale-independent widget set IDs - no English text matching required",
            "HUD now correctly detects you are inside a Delve on non-English clients",
            "Zone names normalized to English internally so TODAY and Bountiful badges work globally",
        },
    },
    {
        version = "1.3.7",
        date    = "2026-03-18",
        entries = {
            "Debug tab: now shows per-map-ID scan status even when results are empty",
            "Debug tab: clear messaging when map IDs return no POIs (helps diagnose non-English client issues)",
            "New command: /dg chatdump - prints full scan results to chat for easy copy-paste sharing",
        },
    },
    {
        version = "1.3.6",
        date    = "2026-03-17",
        entries = {
            "Bountiful detection now uses atlas name (reliable, no map hover required)",
            "Delves tab: active bountiful delves show a gold [Bountiful] badge",
            "Compact widget: bountiful variants marked with gold [B]",
            "Debug tab: atlasName now shown per POI to aid future detection work",
        },
    },
    {
        version = "1.3.5",
        date    = "2026-03-17",
        entries = {
            "Settings: added toggle to disable the What's New changelog popup on login",
            "Changelog popup can still be opened manually via the View Changelog button in Settings",
        },
    },
    {
        version = "1.3.4",
        date    = "2026-03-17",
        entries = {
            "New tab: Nullaeus - dedicated Season 1 Nemesis guide",
            "Covers location, unlock requirements, all mechanics (Umbral Rage, Oblivion Shell), phase transitions, recommended setup, tips, and rewards",
            "Includes Beacon of Hope workflow for earning the weekly Bounty without entering Torment's Rise",
        },
    },
    {
        version = "1.3.3",
        date    = "2026-03-17",
        entries = {
            "Tracking Restored Coffer Keys (item 3028) - shown in compact widget, checklist, roster, and Delves tab",
            "Checklist: coffer key check now passes if you have a Restored Coffer Key, even without 100 shards",
            "Roster: restored key count shown next to shard total as +(N)r",
        },
    },
    {
        version = "1.3.2",
        date    = "2026-03-17",
        entries = {
            "Fixed: HUD showing in Zul'Aman overworld (seamless sub-zone name bleeding into detection)",
            "Detection now requires C_Scenario.IsInScenario() - zone name alone is no longer sufficient",
        },
    },
    {
        version = "1.3.1",
        date    = "2026-03-16",
        entries = {
            "Fixed: HUD now closes on delve completion (SCENARIO_COMPLETED + ZONE_CHANGED events)",
            "Settings: added HUD enable/disable toggle",
        },
    },
    {
        version = "1.3.0",
        date    = "2026-03-16",
        entries = {
            "In-Run HUD - auto-shows when inside a Delve, hides on exit",
            "HUD shows: delve name, active variant + grade, tier, curio rec, nemesis warning, bountiful status",
            "HUD is draggable and remembers its position",
            "/dg hud - toggle the HUD manually (also works as a preview outside of Delves)",
        },
    },
    {
        version = "1.2.2",
        date    = "2026-03-16",
        entries = {
            "History: each run now shows which character completed it",
            "History: added Clear History button with confirmation",
        },
    },
    {
        version = "1.2.1",
        date    = "2026-03-16",
        entries = {
            "Fixed: opening world map no longer triggers ADDON_ACTION_BLOCKED (SetPassThroughButtons taint)",
            "Waypoint click now sets the pin silently - press M to open your map and navigate",
        },
    },
    {
        version = "1.2.0",
        date    = "2026-03-15",
        entries = {
            "Roster tab - track all level-80+ alts' weekly delves, shards, ilvl, and vault slots",
            "Roster: per-character remove button with confirmation dialog",
            "Fixed: targeting a delve entrance no longer triggers a taint error",
        },
    },
    {
        version = "1.1.0",
        date    = "2026-03-14",
        entries = {
            "Settings tab - minimap, compact widget, tier filter, font scale",
            "Compact floating widget with tier filter and lock button",
            "Clickable delve names open the map and set a waypoint",
            "Loot tab item tooltips on hover",
            "Weekly reset timer and Great Vault tracker in the header",
            "Coffer Key shard tracker in the header bar",
            "/dg help command listing all slash commands",
        },
    },
    {
        version = "1.0.4",
        date    = "2026-03-14",
        entries = {
            "Fixed a crash when dragging the minimap button",
        },
    },
    {
        version = "1.0.2",
        date    = "2026-03-14",
        entries = {
            "Fixed the minimap button drifting to the wrong spot while you dragged it",
        },
    },
    {
        version = "1.0.1",
        date    = "2026-03-13",
        entries = {
            "The minimap button now moves with a left-click drag",
        },
    },
    {
        version = "1.0.0",
        date    = "2026-03-01",
        entries = {
            "Initial release - delve rankings, curio DB, loot tables, run history",
            "Active variant scanner, minimap button, font scale setting",
        },
    },
}

-- ============================================================================
-- LOCALIZATION DICTIONARIES
-- ============================================================================

-- Widget set ID → English DELVE name (not variant name).
-- Set IDs are per-delve-entrance; their text content changes daily.
-- This is the ONLY copy -- the scanner reads it at DelveGuide.lua to resolve
-- localized delve names to English on non-EN clients. Add new delves here.
DelveGuideData.widgetSetDelves = {
    [1611] = "Collegiate Calamity",
    [1738] = "The Grudge Pit",
    [1799] = "Parhelion Plaza",
    [1800] = "Sunkiller Sanctum",
    [1801] = "Shadowguard Point",
    [1802] = "Atal'Aman",
    [1803] = "The Gulf of Memory",
    [1804] = "The Shadow Enclave",
    [1805] = "Twilight Crypts",
    [1806] = "The Darkway",
    [2044] = "Gnarldor Isle",       -- 12.1, The Coiled Isle
    [2047] = "The Ring of Glory",   -- 12.1, The Coiled Isle
    -- Note: Torment's Rise (set=0) is the Nullaeus Nemesis delve, not a rotational delve.
    -- Venomfall Deeps (S2 Nemesis) is likewise widget set 0 -- stated outright rather
    -- than left implied by its absence here, because set 0 + no widget text is the
    -- test the scanner uses to recognise a Nemesis delve on non-English clients.
    -- It also has no world-map delve POI -- detect by instanceID 3079.
}


-- Localized variant name → English variant name.
-- TRANSLATION GAPS (as of 1.7.5):
--   koKR, itIT — Parhelion Plaza: Holding the Line, Bombing Run, March of the Arcane Brigade
--   Need verified text from a koKR/itIT client while those variants are active.
--   Submit via /dg chatdump when they hit rotation.
DelveGuideData.localeVariants = {
    -- French (frFR) -- first French coverage, harvested from /dg submit reports
    ["Focalisateurs sous pression"] = "Focusers Under Pressure",       -- The Darkway
    ["Antiquités et fins"]          = "Olds and Ends",                 -- Gnarldor Isle
    ["Tenir le front"]              = "Holding the Line",              -- Parhelion Plaza
    ["Luisance de miroir"]          = "Mirror Shine",                  -- The Shadow Enclave
    ["Mana volé"]                   = "Stolen Mana",                   -- Shadowguard Point
    ["Descente des Haranir"]        = "Descent of the Haranir",        -- The Gulf of Memory
    ["Pharmakon fongique"]          = "Fungal Pharmacon",              -- The Grudge Pit
    ["Un piège !"]                  = "Trapped!",                      -- Twilight Crypts -- note the no-break space before '!'
    ["Un antidote élémentaire"]     = "An Elementary Antidote",        -- Collegiate Calamity
    ["Sur un coup de tête"]         = "Adopt-a-thon",                  -- The Ring of Glory -- by elimination: Game Day and Open Night have their own frFR names
    ["L’effet gravitationnel"]      = "The Gravitational Effect",      -- Sunkiller Sanctum -- note the typographic apostrophe
    ["Rituel interrompu"]           = "Ritual Interrupted",            -- Atal'Aman
    -- English Typos (Blizzard mistakes)
    ["Captured Widlife"] = "Capture Wildlife",     -- Shadowguard Point typo
    ["Captured Wildlife"] = "Capture Wildlife",    -- Just in case they fix the 'L' but keep 'Captured'
    -- Korean (koKR)
    ["하라니르의 후예"] = "Descent of the Haranir",      -- The Gulf of Memory
    ["침입하는 불빛"]   = "Invasive Glow",               -- Collegiate Calamity 
    ["배신자의 대가"]   = "Traitor's Due",               -- The Shadow Enclave 
    ["연회 훼방꾼"]     = "Party Crasher",               -- Twilight Crypts 
    ["토템 말살"]       = "Totem Annihilation",          -- Atal'Aman 
    ["문제의 중심"]     = "Core of the Problem",         -- Sunkiller Sanctum 
    ["악랄한 부식줄기"] = "Dastardly Rotstalk",          -- The Grudge Pit 
    ["도둑맞은 마나"]   = "Stolen Mana",                 -- Shadowguard Point 

    -- Korean (koKR) - Batch 2
    ["포위당한 학술원"]   = "Academy Under Siege",       -- Collegiate Calamity
    ["어둠의 보급품"]     = "Shadowy Supplies",          -- The Shadow Enclave
    ["함정이다!"]         = "Trapped!",                  -- Twilight Crypts
    ["의식 방해"]         = "Ritual Interrupted",        -- Atal'Aman
    ["중력 효과"]         = "The Gravitational Effect",  -- Sunkiller Sanctum
    ["투기장의 용사"]     = "Arena Champion",            -- The Grudge Pit
    ["알른나방 간식"]     = "Alnmoth Munchies",          -- The Gulf of Memory
    ["재앙을 부르는 자"]   = "Calamitous",                -- Shadowguard Point

    -- German (deDE)
        -- Verified via /dg chatdump
    ["Belagerte Akademie"]       = "Academy Under Siege",       
    ["Schattenhafte Vorräte"]    = "Shadowy Supplies",          
    ["Gefangen!"]                = "Trapped!",                  
    ["Ritual unterbrochen"]      = "Ritual Interrupted",        
    ["Der Gravitationseffekt"]   = "The Gravitational Effect",  
    ["Arenachampion"]            = "Arena Champion",            
    ["Heißhunger der Alnmotten"] = "Alnmoth Munchies",          
    ["Verhängnisvoll"]           = "Calamitous",                
    ["Invasives Leuchten"]       = "Invasive Glow",           
    ["Schuld eines Verräters"]   = "Traitor's Due",           
    ["Ungeladene Gäste"]         = "Party Crasher",           
    ["Totemvernichtung"]         = "Totem Annihilation",      
    ["Der Kern des Problems"]    = "Core of the Problem",     
    ["Durchtriebener Faulstrunk"]= "Dastardly Rotstalk",      
    ["Abstieg der Haranir"]      = "Descent of the Haranir",  
    ["Gestohlenes Mana"]         = "Stolen Mana",   

        -- Unverified 
    ["Krötal unwürdig"]              = "Toadly Unbecoming",
    ["Fakultät der Furcht"]          = "Faculty of Fear",
    ["Die Stellung halten"]          = "Holding the Line",
    ["Bomberangriff"]                = "Bombing Run",
    ["Marsch der arkanen Brigade"]   = "March of the Arcane Brigade",
    ["Gefangene Tiere"]              = "Capture Wildlife",
    ["Nicht, was ich erwartet hatte"]= "Not What I Expected",
    ["Fokussierer unter Druck"]      = "Focusers Under Pressure",
    ["Leylinientechniker"]           = "Leyline Technician",
    ["Ogerbetrieben"]                = "Ogre Powered",
    ["Lichtblüteninvasion"]          = "Lightbloom Invasion",
    ["Sporasaurus Spezial"]          = "Sporasaur Special",
    ["Spiegelglanz"]                 = "Mirror Shine",
    ["Gelöste Loa"]                  = "Loosed Loa",

    -- Italiano (itIT)
    -- Five below came in through the rankings form on 2026-09-07 (players'
    -- own clients report the variant text); each maps to the only English
    -- variant of that delve it can be. "Blitz del Basilisco" follows the
    -- deDE "Basiliskenblitz" mapping.
    ["Il grande giorno"]         = "Game Day",                  -- The Ring of Glory
    ["Parlare la loro lingua"]   = "Speaking Their Language",   -- Gnarldor Isle
    ["Crescita esplosuova"]      = "Eggsplosive Growth",        -- The Darkway
    ["Schiacciamento Caustico"]  = "Caustic Crush",             -- Parhelion Plaza
    ["Blitz del Basilisco"]      = "Basalisk Blitz",            -- Shadowguard Point
    ["L'Assedio dell'Accademia"] = "Academy Under Siege",       -- Collegiate Calamity
    ["Bagliore Invasivo"]        = "Invasive Glow",             -- Collegiate Calamity
    ["Scorte Tenebrose"]         = "Shadowy Supplies",          -- The Shadow Enclave
    ["Il Prezzo del Traditore"]  = "Traitor's Due",             -- The Shadow Enclave
    ["In Trappola!"]             = "Trapped!",                  -- Twilight Crypts
    ["Imbucati"]                 = "Party Crasher",             -- Twilight Crypts
    ["Rituale Interrotto"]       = "Ritual Interrupted",        -- Atal'Aman
    ["Annientamento dei Totem"]  = "Totem Annihilation",        -- Atal'Aman
    ["Effetto Gravitazionale"]   = "The Gravitational Effect",  -- Sunkiller Sanctum
    ["Il nucleo del problema"]   = "Core of the Problem",       -- Sunkiller Sanctum
    ["Campione dell'arena"]      = "Arena Champion",            -- The Grudge Pit
    ["Micostelo Ignobile"]       = "Dastardly Rotstalk",        -- The Grudge Pit
    ["Delizie per Falenaln"]     = "Alnmoth Munchies",          -- The Gulf of Memory
    ["Discesa degli Haranir"]    = "Descent of the Haranir",    -- The Gulf of Memory
    ["Calamità"]                 = "Calamitous",                -- Shadowguard Point
    ["Mana rubato"]              = "Stolen Mana",              -- Shadowguard Point
    ["Concentrazione Sotto Pressione"] = "Focusers Under Pressure", -- The Darkway
    ["Facoltà della Paura"]           = "Faculty of Fear",         -- Collegiate Calamity
    ["Potenza da Ogre"]               = "Ogre Powered",            -- The Darkway
    ["Splendore dello Specchio"]      = "Mirror Shine",            -- The Shadow Enclave
    ["Loa Scatenato"]                 = "Loosed Loa",              -- Twilight Crypts
    ["Rospamente Sconveniente"]       = "Toadly Unbecoming",       -- Atal'Aman
    ["Non come mi aspettavo"]         = "Not What I Expected",     -- Sunkiller Sanctum
    ["Invasione della Fioritura di Luce"] = "Lightbloom Invasion", -- The Grudge Pit
    ["Specialità da Sporasauri"]      = "Sporasaur Special",       -- The Gulf of Memory
    ["Fauna catturata"]               = "Capture Wildlife",        -- Shadowguard Point

    -- Español (esES / esMX)
    ["Resplandor invasivo"]              = "Invasive Glow",             -- Collegiate Calamity
    ["Facultad del miedo"]               = "Faculty of Fear",           -- Collegiate Calamity
    ["Academia asediada"]                = "Academy Under Siege",       -- Collegiate Calamity
    ["Concentradores bajo presión"]      = "Focusers Under Pressure",   -- The Darkway
    ["Energía de ogro"]                  = "Ogre Powered",              -- The Darkway
    ["Técnico de líneas Ley"]            = "Leyline Technician",        -- The Darkway
    ["Recompensa de una traición"]       = "Traitor's Due",             -- The Shadow Enclave
    ["Brillo de espejo"]                 = "Mirror Shine",              -- The Shadow Enclave
    ["Suministros sombríos"]             = "Shadowy Supplies",          -- The Shadow Enclave
    ["Aguafiestas"]                      = "Party Crasher",             -- Twilight Crypts
    ["Loa a la fuga"]                    = "Loosed Loa",                -- Twilight Crypts
    ["¡Atrapados!"]                      = "Trapped!",                  -- Twilight Crypts
    ["Aniquilación de tótems"]           = "Totem Annihilation",        -- Atal'Aman
    ["Sapos impropios"]                  = "Toadly Unbecoming",         -- Atal'Aman
    ["Ritual interrumpido"]              = "Ritual Interrupted",        -- Atal'Aman
    ["El núcleo del problema"]           = "Core of the Problem",       -- Sunkiller Sanctum
    ["No es lo que esperaba"]            = "Not What I Expected",       -- Sunkiller Sanctum
    ["El efecto gravitatorio"]           = "The Gravitational Effect",  -- Sunkiller Sanctum
    ["Acecho putrefacto despiadado"]     = "Dastardly Rotstalk",        -- The Grudge Pit
    ["Invasión de flor de Luz"]          = "Lightbloom Invasion",       -- The Grudge Pit
    ["Campeón de la arena"]              = "Arena Champion",            -- The Grudge Pit
    ["Descenso de los haranir"]          = "Descent of the Haranir",    -- The Gulf of Memory
    ["Especial de esporasaurio"]         = "Sporasaur Special",         -- The Gulf of Memory
    ["Bocaditos para polillas de Aln"]   = "Alnmoth Munchies",          -- The Gulf of Memory
    ["Maná robado"]                      = "Stolen Mana",               -- Shadowguard Point
    ["Fauna cautiva"]                    = "Capture Wildlife",           -- Shadowguard Point
    ["Calamitoso"]                       = "Calamitous",                 -- Shadowguard Point
    ["Defender el frente"]               = "Holding the Line",           -- Parhelion Plaza
    ["Bombardeo"]                        = "Bombing Run",                -- Parhelion Plaza

    -- Español (esMX) -- reported by Kajunnas, GitHub issue #5 (esMX client, 12.1).
    -- esMX uses different wording from esES for several variants, so these are
    -- additions, not corrections. "Bombardeo basilisco" is why the matcher above
    -- now prefers the LONGEST match: it contains esES "Bombardeo" (Bombing Run).
    ["Destello invasor"]                 = "Invasive Glow",              -- Collegiate Calamity (esES: Resplandor invasivo)
    ["Potenciamiento ogro"]              = "Ogre Powered",               -- The Darkway (esES: Energía de ogro)
    ["Brillo espejado"]                  = "Mirror Shine",               -- The Shadow Enclave (esES: Brillo de espejo)
    ["Última defensa"]                   = "Holding the Line",           -- Parhelion Plaza (esES: Defender el frente)
    ["Invasión de floraluz"]             = "Lightbloom Invasion",        -- The Grudge Pit (esES: Invasión de flor de Luz)
    ["¿Tenían que ser serpientes?"]      = "Why Did it Have to Be Snakes?", -- Twilight Crypts
    ["Vapores venenosos"]                = "Venomous Vapors",            -- Atal'Aman
    ["Bombardeo basilisco"]              = "Basalisk Blitz",             -- Shadowguard Point
    ["La aventura ósea de Minchi"]       = "Minchi's Osseous Adventure", -- Gnarldor Isle
    ["Noche abierta"]                    = "Open Night",                 -- The Ring of Glory

    -- Español (esMX) batch 2 -- reported by Kajunnas, GitHub issue #5, on v1.9.0.
    -- Six are esMX wording that differs from esES; four had no Spanish mapping at
    -- all. "Aniquilación de tótems" and "Especial de esporasaurio" were in the
    -- same dump but already resolved, so they are not repeated here.
    ["Asedio a la academia"]             = "Academy Under Siege",         -- Collegiate Calamity (esES: Academia asediada)
    ["Tecnicatura en líneas ley"]        = "Leyline Technician",          -- The Darkway (esES: Técnico de líneas Ley)
    ["Loa liberado"]                     = "Loosed Loa",                  -- Twilight Crypts (esES: Loa a la fuga)
    ["Marcha de la Brigada Arcana"]      = "March of the Arcane Brigade", -- Parhelion Plaza (esES: La marcha de la brigada Arcana)
    ["No era lo que esperaba"]           = "Not What I Expected",         -- Sunkiller Sanctum (esES: No es lo que esperaba)
    ["Fauna capturada"]                  = "Capture Wildlife",            -- Shadowguard Point (esES: Fauna cautiva)
    ["Infiltrar y aliviar"]              = "Infiltrate and Ameliorate",   -- The Shadow Enclave (no prior Spanish mapping)
    ["Fármaco fúngico"]                  = "Fungal Pharmacon",            -- The Grudge Pit (no prior Spanish mapping)
    ["Antigüedades varias"]              = "Olds and Ends",               -- Gnarldor Isle (no prior Spanish mapping)
    ["Día de partido"]                   = "Game Day",                    -- The Ring of Glory (no prior Spanish mapping)

    -- Deutsch (deDE) -- the first batch harvested from /dg submit's MISSING section
    -- rather than a hand-filed report. All 14 arrived automatically once 1.9.1 made
    -- that section actually transmit, and they include every variant that had no
    -- mapping in ANY language.
    ["Alterlei Kleinkram"]               = "Olds and Ends",                -- Gnarldor Isle
    ["Ihre Sprache sprechen"]            = "Speaking Their Language",      -- Gnarldor Isle
    ["Minchis Knochenabenteuer"]         = "Minchi's Osseous Adventure",   -- Gnarldor Isle
    ["Adoptionsmarathon"]                = "Adopt-a-thon",                 -- The Ring of Glory
    ["Nacht der offenen Tür"]            = "Open Night",                   -- The Ring of Glory
    ["Spieltag"]                         = "Game Day",                     -- The Ring of Glory
    ["Ei-xplosives Wachstum"]            = "Eggsplosive Growth",           -- The Darkway
    ["Ätzendes Zerschmettern"]           = "Caustic Crush",                -- Parhelion Plaza
    ["Ein wichtiges Gegengift"]          = "An Elementary Antidote",       -- Collegiate Calamity
    ["Pilzgebräu"]                       = "Fungal Pharmacon",             -- The Grudge Pit
    ["Infiltrieren und ameliorieren"]    = "Infiltrate and Ameliorate",    -- The Shadow Enclave
    ["Basiliskenblitz"]                  = "Basalisk Blitz",               -- Shadowguard Point
    ["Giftige Dämpfe"]                   = "Venomous Vapors",              -- Atal'Aman
    ["Warum mussten es ausgerechnet Schlangen sein?"] = "Why Did it Have to Be Snakes?", -- Twilight Crypts
    ["La marcha de la brigada Arcana"]   = "March of the Arcane Brigade", -- Parhelion Plaza

    -- Traditional Chinese (zhTW)

    ["圖騰滅絕"] = "Totem Annihilation", 	-- Atal'Aman
    ["蟾蜍災難"] = "Toadly Unbecoming", 	-- Atal'Aman
    ["儀式中斷"] = "Ritual Interrupted", 	-- Atal'Aman
    ["恐懼教授"] = "Faculty of Fear", 		-- Collegiate Calamity
    ["被圍攻的學院"] = "Academy Under Siege", -- Collegiate Calamity
    ["入侵之光"] = "Invasive Glow", 		-- Collegiate Calamity
    ["災厄"] = "Calamitous", 				-- Shadowguard Point
    ["被捕獲的野生動物"] = "Capture Wildlife", -- Shadowguard Point
    ["遭竊的法力"] = "Stolen Mana", 			-- Shadowguard Point
    ["非我所望"] = "Not What I Expected",  		-- Sunkiller Sanctum
    ["重力效應"] = "The Gravitational Effect",  -- Sunkiller Sanctum
    ["麻煩的核心"] = "Core of the Problem",  	-- Sunkiller Sanctum
    ["殘虐腐柄"] = "Dastardly Rotstalk", 		-- The Grudge Pit
    ["光綻入侵"] = "Lightbloom Invasion", 		-- The Grudge Pit
    ["競技場勇士"] = "Arena Champion", 		    -- The Grudge Pit
    ["哈拉尼爾進入地底"] = "Descent of the Haranir", -- The Gulf of Memory
    ["艾恩蛾點心"] = "Alnmoth Munchies", 		-- The Gulf of Memory
    ["孢龍快遞"] = "Sporasaur Special", 		-- The Gulf of Memory
    ["叛徒的死期"] = "Traitor's Due",          	-- The Shadow Enclave
    ["暗影補給品"] = "Shadowy Supplies",        -- The Shadow Enclave
    ["鏡子發光"] = "Mirror Shine",              -- The Shadow Enclave (achievement name)
    ["鏡光閃閃"] = "Mirror Shine",              -- The Shadow Enclave (in-game variant name)
    ["派對破壞者"] = "Party Crasher",           -- Twilight Crypts
    ["受困！"] = "Trapped!",                    -- Twilight Crypts
    ["失控羅亞"] = "Loosed Loa",                -- Twilight Crypts
    ["地脈技師"] = "Leyline Technician",        -- The Darkway
    ["高壓聚焦器"] = "Focusers Under Pressure", -- The Darkway
    ["強化巨魔"] = "Ogre Powered",              -- The Darkway
    ["獲釋的羅亞"] = "Loosed Loa",              -- Twilight Crypts (alt translation)
    ["堅守陣線"] = "Holding the Line",           -- Parhelion Plaza
    ["秘法兵團行軍"] = "March of the Arcane Brigade", -- Parhelion Plaza
    ["轟炸任務"] = "Bombing Run",                -- Parhelion Plaza

    -- Русский (ruRU) -- first Russian coverage: one variant of each delve, from the
    -- MISSING section of a /dg submit report (2026-10-01 form export). Each is a
    -- direct translation of a variant of the delve it was reported on.
    ["В глубины за харанирами"]    = "Descent of the Haranir",      -- The Gulf of Memory
    ["Ключевой матч"]              = "Game Day",                    -- The Ring of Glory
    ["Факультет страха"]           = "Faculty of Fear",             -- Collegiate Calamity
    ["Василиск-блиц"]              = "Basalisk Blitz",              -- Shadowguard Point
    ["Понятным им языком"]         = "Speaking Their Language",     -- Gnarldor Isle
    ["Прерванный ритуал"]          = "Ritual Interrupted",          -- Atal'Aman
    ["Освобожденные лоа"]          = "Loosed Loa",                  -- Twilight Crypts
    ["Гнусная Гнилоножка"]         = "Dastardly Rotstalk",          -- The Grudge Pit
    ["Марш чародейской дружины"]   = "March of the Arcane Brigade", -- Parhelion Plaza
    ["Проникай, совершенствуй"]    = "Infiltrate and Ameliorate",   -- The Shadow Enclave
    ["Сердечник проблемы"]         = "Core of the Problem",         -- Sunkiller Sanctum
    ["Техник силовых линий"]       = "Leyline Technician",          -- The Darkway

    -- Русский (ruRU) batch 2 -- the other 32, which completes ruRU. Taken from the
    -- client's own widget strings (UiWidgetStringSource.db2, ruRU, via wago.tools):
    -- the "Story Variant: ..." text the POI scan reads, paired with the English
    -- row of the same ID. The 12 above match that table exactly. Do NOT use the
    -- "<Delve> Stories" achievement criteria instead: five of them are worded
    -- differently from the POI text (e.g. "Бедствие" vs "Критическая угроза").
    ["Аннигиляция тотемов"]        = "Totem Annihilation",          -- Atal'Aman
    ["С жабами поведешься"]        = "Toadly Unbecoming",           -- Atal'Aman
    ["Ядовитые пары"]              = "Venomous Vapors",             -- Atal'Aman
    ["Академия в осаде"]           = "Academy Under Siege",         -- Collegiate Calamity
    ["Проникающее сияние"]         = "Invasive Glow",               -- Collegiate Calamity
    ["Стихийное противоядие"]      = "An Elementary Antidote",      -- Collegiate Calamity
    ["Заход на цель"]              = "Bombing Run",                 -- Parhelion Plaza
    ["Держать строй"]              = "Holding the Line",            -- Parhelion Plaza
    ["Едкое сокрушение"]           = "Caustic Crush",               -- Parhelion Plaza
    ["Украденная мана"]            = "Stolen Mana",                 -- Shadowguard Point
    ["Критическая угроза"]         = "Calamitous",                  -- Shadowguard Point
    ["Пойманные звери"]            = "Capture Wildlife",            -- Shadowguard Point
    ["Гравитационный эффект"]      = "The Gravitational Effect",    -- Sunkiller Sanctum
    ["Неожиданные последствия"]    = "Not What I Expected",         -- Sunkiller Sanctum
    ["Фокусировщики на пределе"]   = "Focusers Under Pressure",     -- The Darkway
    ["Огр-мотор"]                  = "Ogre Powered",                -- The Darkway
    ["Змеиный омлет"]              = "Eggsplosive Growth",          -- The Darkway
    ["Светоцветное нашествие"]     = "Lightbloom Invasion",         -- The Grudge Pit
    ["Чемпион арены"]              = "Arena Champion",              -- The Grudge Pit
    ["Грибное лекарство"]          = "Fungal Pharmacon",            -- The Grudge Pit
    ["Закуска для мотыльков Альн"] = "Alnmoth Munchies",            -- The Gulf of Memory
    ["Спасение от спорозавров"]    = "Sporasaur Special",           -- The Gulf of Memory
    ["Месть предателю"]            = "Traitor's Due",               -- The Shadow Enclave
    ["Зеркальный блеск"]           = "Mirror Shine",                -- The Shadow Enclave
    ["Сумеречные склады"]          = "Shadowy Supplies",            -- The Shadow Enclave
    ["В ловушке!"]                 = "Trapped!",                    -- Twilight Crypts
    ["Незваный гость"]             = "Party Crasher",               -- Twilight Crypts
    ["Ну почему именно змеи?"]     = "Why Did it Have to Be Snakes?", -- Twilight Crypts
    ["Ночь открытых дверей"]       = "Open Night",                  -- The Ring of Glory
    ["Ваш питомец у нас"]          = "Adopt-a-thon",                -- The Ring of Glory
    ["Древности и ценности"]       = "Olds and Ends",               -- Gnarldor Isle
    ["Костяное приключение Минчи"] = "Minchi's Osseous Adventure",  -- Gnarldor Isle
}