CHANGQING_ATPRIESTed_TEST <- false
ENUM_CHARACTERJOB_ATPRIEST <- 6	

IRDSQRCharacter.pushScriptFiles("character/atpriest/atpriest_header.nut");					

IRDSQRCharacter.pushScriptFiles("character/atpriest/atpriest_common.nut");					
IRDSQRCharacter.pushScriptFiles("character/atpriest/passive_skill_atpriest.nut");				


IRDSQRCharacter.pushPassiveObj("character/atpriest/changqing751675335_obj.nut", 24382);	


IRDSQRCharacter.pushState(6, "character/atpriest/attack/attack.nut", "ATPriestJump", 6, -1);
IRDSQRCharacter.pushState(6, "character/atpriest/attack/attack.nut", "ATPriestJumpAttack", 7, -1);
IRDSQRCharacter.pushState(6, "character/atpriest/attack/attack.nut", "ATPriestAttack", 8, -1);
IRDSQRCharacter.pushState(6, "character/atpriest/attack/attack.nut", "ATPriestDashAttack", 15, -1);

IRDSQRCharacter.pushState(6, "character/atpriest/quickstanding/quickstanding.nut", "QuickStanding", 18, -1);

IRDSQRCharacter.pushState(6, "character/atpriest/risingslash/risingslash.nut", "RisingSlash", STATE_RISINGSLASH, SKILL_RISINGSLASH);
IRDSQRCharacter.pushState(6, "character/atpriest/holysmash/holysmash.nut", "HolySmash", STATE_HOLYSMASH, SKILL_HOLYSMASH);
IRDSQRCharacter.pushState(6, "character/atpriest/prayerofheal/prayerofheal.nut", "PrayerOfHeal", STATE_PRAYEROFHEAL, SKILL_PRAYEROFHEAL);
IRDSQRCharacter.pushState(6, "character/atpriest/violentassault/violentassault.nut", "ViolentAssault", STATE_VIOLENTASSAULT, SKILL_VIOLENTASSAULT);
IRDSQRCharacter.pushState(6, "character/atpriest/neckupscythe/neckupscythe.nut", "NeckUpScythe", STATE_NECKUPSCYTHE, SKILL_NECKUPSCYTHE);
IRDSQRCharacter.pushState(6, "character/atpriest/heavysin/heavysin.nut", "HeavySin", STATE_HEAVYSIN, SKILL_HEAVYSIN);
IRDSQRCharacter.pushState(6, "character/atpriest/cutindash/cutindash.nut", "CutInDash", STATE_CUTINDASH, SKILL_CUTINDASH);
IRDSQRCharacter.pushState(6, "character/atpriest/weaponguard/weaponguard.nut", "WeaponGuard", STATE_WEAPONGUARD, SKILL_WEAPONGUARD);
IRDSQRCharacter.pushState(6, "character/atpriest/atpriestcure/cure.nut", "ATCure", STATE_ATCURE, SKILL_ATCURE);
IRDSQRCharacter.pushState(6, "character/atpriest/talismanoflightning/talismanoflightning.nut", "TalismanOfLightning", STATE_TALISMANOFLIGHTNING, SKILL_TALISMANOFLIGHTNING);


IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/blessofprotection/blessofprotection.nut", "BlessOfProtection", STATE_BLESSOFPROTECTION, SKILL_BLESSOFPROTECTION);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/holyflash/holyflash.nut", "HolyFlash", STATE_HOLYFLASH, SKILL_HOLYFLASH);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/spearofvictory/spearofvictory.nut", "SpearOfVictory", STATE_SPEAROFVICTORY, SKILL_SPEAROFVICTORY);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/lightofhaptism/lightofhaptism.nut", "LightOfHaptism", STATE_LIGHTOFHAPTISM, SKILL_LIGHTOFHAPTISM);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/blessofcourage/blessofcourage.nut", "BlessOfCourage", STATE_BLESSOFCOURAGE, SKILL_BLESSOFCOURAGE);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/holylight/holylight.nut", "HolyLight", STATE_HOLYLIGHT, SKILL_HOLYLIGHT);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/saintflash/saintflash.nut", "SaintFlash", STATE_SAINTFLASH, SKILL_SAINTFLASH);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/ariaofcourage/ariaofcourage.nut", "AriaOfCourage", STATE_ARIAOFCOURAGE, SKILL_ARIAOFCOURAGE);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/edification/edification.nut", "Edification", STATE_EDIFICATION, SKILL_EDIFICATION);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/shinecross/shinecross.nut", "ShineCross", STATE_SHINECROSS, SKILL_SHINECROSS);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/holycirclet/holycirclet.nut", "HolyCirclet", STATE_HOLYCIRCLET, SKILL_HOLYCIRCLET);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/revive/revive.nut", "Revive", STATE_REVIVE, SKILL_REVIVE);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/thunderofcleans/thunderofcleans.nut", "ThunderOfCleans", STATE_THUNDEROFCLEANS, SKILL_THUNDEROFCLEANS);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/ariaofregeneration/ariaofregeneration.nut", "AriaOfRegeneration", STATE_ARIAOFREGENERATION, SKILL_ARIAOFREGENERATION);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/grandcrosscrash/grandcrosscrash.nut", "GrandCrossCrash", STATE_GRANDCROSSCRASH, SKILL_GRANDCROSSCRASH);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/cruxofvictoria/cruxofvictoria.nut", "CruxOfVictoria", STATE_CRUXOFVICTORIA, SKILL_CRUXOFVICTORIA);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/repentencesmash/repentencesmash.nut", "RepentenceSmash", STATE_REPENTENCESMASH, SKILL_REPENTENCESMASH);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/blessofangel/blessofangel.nut", "BlessOfAngel", STATE_BLESSOFANGEL, SKILL_BLESSOFANGEL);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/protectionofuriel/protectionofuriel.nut", "ProtectionOfUriel", STATE_PROTECTIONOFURIEL, SKILL_PROTECTIONOFURIEL);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/miraclechine/miraclechine.nut", "MiracleChine", STATE_MIRACLECHINE, SKILL_MIRACLECHINE);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/brionac/brionac.nut", "Brionac", STATE_BRIONAC, SKILL_BRIONAC);



IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/crossofpunishment/crossofpunishment.nut", "CrossOfPunishment", STATE_CROSSOFPUNISHMENT, SKILL_CROSSOFPUNISHMENT);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/patrolbomb/patrolbomb.nut", "PatrolBomb", STATE_PATROLBOMB, SKILL_PATROLBOMB);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/punishmentblow/punishmentblow.nut", "PunishmentBlow", STATE_PUNISHMENTBLOW, SKILL_PUNISHMENTBLOW);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/essenceofphlege/essenceofphlege.nut", "EssenceOfPhlege", STATE_ESSENCEOFPHLEGE, SKILL_ESSENCEOFPHLEGE);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/fanaticism/fanaticism.nut", "Fanaticism", STATE_FANATICISM, SKILL_FANATICISM);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/holyflame/holyflame.nut", "HolyFlame", STATE_HOLYFLAME, SKILL_HOLYFLAME);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/judgmentblow/judgmentblow.nut", "JudgmentBlow", STATE_JUDGMENTBLOW, SKILL_JUDGMENTBLOW);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/summarytiral/summarytiral.nut", "SummaryTiral", STATE_SUMMARYTIRAL, SKILL_SUMMARYTIRAL);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/flameofbaptism/flameofbaptism.nut", "FlameOfBaptism", STATE_FLAMEOFBAPTISM, SKILL_FLAMEOFBAPTISM);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/virtuousfury/virtuousfury.nut", "VirtuousFury", STATE_VIRTUOUSFURY, SKILL_VIRTUOUSFURY);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/decollation/decollation.nut", "Decollation", STATE_DECOLLATION, SKILL_DECOLLATION);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/burnatthestake/burnatthestake.nut", "BurnAtTheStake", STATE_BURNATTHESTAKE, SKILL_BURNATTHESTAKE);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/vortexofhellfire/vortexofhellfire.nut", "VortexOfHellFire", STATE_VORTEXOFHELLFIRE, SKILL_VORTEXOFHELLFIRE);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/purification/purification.nut", "Purification", STATE_PURIFICATION, SKILL_PURIFICATION);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/dismember/dismember.nut", "Dismember", STATE_DISMEMBER, SKILL_DISMEMBER);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/wheelofpunishment/wheelofpunishment.nut", "WheelOfPunishment", STATE_WHEELOFPUNISHMENT, SKILL_WHEELOFPUNISHMENT);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/inferno/inferno.nut", "Inferno", STATE_INFERNO, SKILL_INFERNO);



IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/rosaryshooting/rosaryshooting.nut", "RosaryShooting", STATE_ROSARYSHOOTING, SKILL_ROSARYSHOOTING);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/rosarystrike/rosarystrike.nut", "RosaryStrike", STATE_ROSARYSTRIKE, SKILL_ROSARYSTRIKE);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/contractspacebymagic/contractspacebymagic.nut", "ContractSpaceByMagic", STATE_CONTRACTSPACEBYMAGIC, SKILL_CONTRACTSPACEBYMAGIC);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/prayfororacle/prayfororacle.nut", "PrayForOracle", STATE_PRAYFORORACLE, SKILL_PRAYFORORACLE);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/talismanofoppression/talismanofoppression.nut", "TalismanOfOppression", STATE_TALISMANOFOPPRESSION, SKILL_TALISMANOFOPPRESSION);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/exorcismus/exorcismus.nut", "Exorcismus", STATE_EXORCISMUS, SKILL_EXORCISMUS);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/effortsphere/effortsphere.nut", "EffortSphere", STATE_EFFORTSPHERE, SKILL_EFFORTSPHERE);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/talismanofsoulsteal/talismanofsoulsteal.nut", "TalismanOfSoulSteal", STATE_TALISMANOFSOULSTEAL, SKILL_TALISMANOFSOULSTEAL);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/dragonwrath/dragonwrath.nut", "DragonWrath", STATE_DRAGONWRATH, SKILL_DRAGONWRATH);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/rosaryof108beads/rosaryof108beads.nut", "RosaryOf108Beads", STATE_ROSARYOF108BEADS, SKILL_ROSARYOF108BEADS);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/immobilitymagicline/immobilitymagicline.nut", "ImmobilityMagicLine", STATE_IMMOBILITYMAGICLINE, SKILL_IMMOBILITYMAGICLINE);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/ritualfordragon/ritualfordragon.nut", "RitualForDragon", STATE_RITUALFORDRAGON, SKILL_RITUALFORDRAGON);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/talismanoftimebomb/talismanoftimebomb.nut", "TalismanOfTimeBomb", STATE_TALISMANOFTIMEBOMB, SKILL_TALISMANOFTIMEBOMB);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/lifedeprivedisposition/lifedeprivedisposition.nut", "LifeDepriveDisposition", STATE_LIFEDEPRIVEDISPOSITION, SKILL_LIFEDEPRIVEDISPOSITION);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/rosarywildshot/rosarywildshot.nut", "RosaryWildShot", STATE_ROSARYWILDSHOT, SKILL_ROSARYWILDSHOT);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/bigrosary/bigrosary.nut", "BigRosary", STATE_BIGROSARY, SKILL_BIGROSARY);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/wrathofgoddragon/wrathofgoddragon.nut", "WrathOfGodDragon", STATE_WRATHOFGODDRAGON, SKILL_WRATHOFGODDRAGON);



IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/dualslash/dualslash.nut", "DualSlash", STATE_DUALSLASH, SKILL_DUALSLASH);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/guillotine/guillotine.nut", "ATGuillotine", STATE_GUILLOTINE, SKILL_GUILLOTINE);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/thesevendeadlysins/thesevendeadlysins.nut", "TheSevenDeadlySins", STATE_THESEVENDEADLYSINS, SKILL_THESEVENDEADLYSINS);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/lusthand/lusthand.nut", "LustHand", STATE_LUSTHAND, SKILL_LUSTHAND);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/prideaccel/prideaccel.nut", "PrideAccel", STATE_PRIDEACCEL, SKILL_PRIDEACCEL);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/slothbody/slothbody.nut", "SlothBody", STATE_SLOTHBODY, SKILL_SLOTHBODY);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/rollingrush/rollingrush.nut", "RollingRush", STATE_ROLLINGRUSH, SKILL_ROLLINGRUSH);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/greedthelurker/greedthelurker.nut", "GreedTheLurker", STATE_GREEDTHELURKER, SKILL_GREEDTHELURKER);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/scythemssacre/scythemssacre.nut", "ScytheMssacre", STATE_SCYTHEMSSACRE, SKILL_SCYTHEMSSACRE);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/scudthewrath/scudthewrath.nut", "ScudTheWrath", STATE_SCUDTHEWRATH, SKILL_SCUDTHEWRATH);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/depravitysevensins/depravitysevensins.nut", "DepravitySevenSins", STATE_DEPRAVITYSEVENSINS, SKILL_DEPRAVITYSEVENSINS);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/handawakentosin/handawakentosin.nut", "HandAwakenToSin", STATE_HANDAWAKENTOSIN, SKILL_HANDAWAKENTOSIN);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/flowerofpurification/flowerofpurification.nut", "FlowerOfPurification", STATE_FLOWEROFPURIFICATION, SKILL_FLOWEROFPURIFICATION);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/enviouskiss/enviouskiss.nut", "EnviousKiss", STATE_ENVIOUSKISS, SKILL_ENVIOUSKISS);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/secondsoul/secondsoul.nut", "SecondSoul", STATE_SECONDSOUL, SKILL_SECONDSOUL);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/gluttonyvomit/gluttonyvomit.nut", "GluttonyVomit", STATE_GLUTTONYVOMIT, SKILL_GLUTTONYVOMIT);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/thirdrib/thirdrib.nut", "ThirdRib", STATE_THIRDRIB, SKILL_THIRDRIB);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/lastgenesis/lastgenesis.nut", "LastGenesis", STATE_LASTGENESIS, SKILL_LASTGENESIS);

IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/cruxofshapiel/cruxofshapiel.nut", "CruxOfShapiel", STATE_CRUXOFSHAPIEL, SKILL_CRUXOFSHAPIEL);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/lausdeangelus/lausdeangelus.nut", "LausDeAngelus", STATE_LAUSDEANGELUS, SKILL_LAUSDEANGELUS);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/eradicatecross/eradicatecross.nut", "EradicateCross", STATE_ERADICATECROSS, SKILL_ERADICATECROSS);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/dreadfulflame/dreadfulflame.nut", "DreadfulFlame", STATE_DREADFULFLAME, SKILL_DREADFULFLAME);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/swallowskydrgon/swallowskydrgon.nut", "SwallowSkyDrgon", STATE_SWALLOWSKYDRGON, SKILL_SWALLOWSKYDRGON);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/skysorceressunite/skysorceressunite.nut", "SkySorceressUnite", STATE_SKYSORCERESSUNITE, SKILL_SKYSORCERESSUNITE);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/cardinalexecution/cardinalexecution.nut", "CardinalExecution", STATE_CARDINALEXECUTION, SKILL_CARDINALEXECUTION);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/wingsofrest/wingsofrest.nut", "WingsOfRest", STATE_WINGSOFREST, SKILL_WINGSOFREST);


IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/cruxofshapiel/cruxofshapiel.nut", "CruxOfShapiel", STATE_CRUXOFSHAPIEL, SKILL_CRUXOFSHAPIEL);
IRDSQRCharacter.pushState(6, "character/atpriest/_1crusader/lausdeangelus/lausdeangelus.nut", "LausDeAngelus", STATE_LAUSDEANGELUS, SKILL_LAUSDEANGELUS);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/eradicatecross/eradicatecross.nut", "EradicateCross", STATE_ERADICATECROSS, SKILL_ERADICATECROSS);
IRDSQRCharacter.pushState(6, "character/atpriest/_2inquisitor/dreadfulflame/dreadfulflame.nut", "DreadfulFlame", STATE_DREADFULFLAME, SKILL_DREADFULFLAME);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/swallowskydrgon/swallowskydrgon.nut", "SwallowSkyDrgon", STATE_SWALLOWSKYDRGON, SKILL_SWALLOWSKYDRGON);
IRDSQRCharacter.pushState(6, "character/atpriest/_3miko/skysorceressunite/skysorceressunite.nut", "SkySorceressUnite", STATE_SKYSORCERESSUNITE, SKILL_SKYSORCERESSUNITE);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/cardinalexecution/cardinalexecution.nut", "CardinalExecution", STATE_CARDINALEXECUTION, SKILL_CARDINALEXECUTION);
IRDSQRCharacter.pushState(6, "character/atpriest/_4temptress/wingsofrest/wingsofrest.nut", "WingsOfRest", STATE_WINGSOFREST, SKILL_WINGSOFREST);

IRDSQRCharacter.pushScriptFiles("character/atpriest/atpriest_final.nut");


















