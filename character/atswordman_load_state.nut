ENUM_CHARACTERJOB_ATSWORDMAN <- 10

IRDSQRCharacter.pushScriptFiles("character/atswordman/atswordman_header.nut");
IRDSQRCharacter.pushScriptFiles("character/atswordman/atswordman_common.nut");
IRDSQRCharacter.pushScriptFiles("character/atswordman/passive_skill_atswordman.nut");

IRDSQRCharacter.pushPassiveObj("character/atswordman/po_skill_atswordman.nut", 24381);

/////////////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanStand", 0, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanDash", 14, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanAttack", 38, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanDashAttack", 115, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanJump", 6, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanJumpAttack", 7, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/attack/attack.nut", "ATSwordmanQuickStand", 18, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/atswordman_throw.nut", "ATSwordmanThrow", 13, -1);

////////////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/chainslashs/chainslash.nut", "AtChainSlash", STATE_CHAINSLASH, SKILL_CHAINSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/darkslash/darkslash.nut", "DarkSlash", STATE_DARKSLASH, SKILL_DARKSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/siryun/siryun.nut", "Siryun", STATE_SIRYUN, SKILL_SIRYUN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/atguard/atguard.nut", "AtGuard", STATE_ATGUARD, SKILL_ATGUARD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/spinslash/spinslash.nut", "SpinSlash", STATE_SPINSLASH, SKILL_SPINSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/mountaincrash/mountaincrash.nut", "MountainCrash", STATE_MOUNTAINCRASH, SKILL_MOUNTAINCRASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/liftslash/liftslash.nut", "LiftSlash", STATE_LIFTSLASH, SKILL_LIFTSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/atgorecross/atgorecross.nut", "AtGoreCross", STATE_ATGORECROSS, SKILL_ATGORECROSS);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/snakeshadow/snakeshadow.nut", "SnakeShadow", STATE_SNAKESHADOW, SKILL_SNAKESHADOW);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/atexecution/atexecution.nut", "AtExecution", STATE_ATEXECUTION, SKILL_ATEXECUTION);


////////////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/atupperslash/atupperslash.nut", "AtUpperSlash", STATE_ATUPPERSLASH, SKILL_ATUPPERSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/overdrive/overdrive.nut", "ATOverdrive", STATE_ATOVERDRIVE, SKILL_ATOVERDRIVE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/weaponcombo/weaponcombo.nut", "WeaponCombo", STATE_WEAPONCOMBO, SKILL_WEAPONCOMBO);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/changesword/changesword.nut", "ChangeSword", STATE_CHANGESWORD, SKILL_CHANGESWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/counterslash/counterslash.nut", "CounterSlash", STATE_COUNTERSLASH, SKILL_COUNTERSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/atspeedslash/atspeedslash.nut", "AtSpeedSlash", STATE_ATSPEEDSLASH, SKILL_ATSPEEDSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/atautoguard/atautoguard.nut", "AtAutoGuard", STATE_ATAUTOGUARD, SKILL_ATAUTOGUARD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/illusionblade/illusionblade.nut", "IllusionBlade", STATE_ILLUSIONBLADE, SKILL_ILLUSIONBLADE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/thunderslash/thunderslash.nut", "ThunderSlash", STATE_THUNDERSLASH, SKILL_THUNDERSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/halfmoon/halfmoon.nut", "HalfMoon", STATE_HALFMOON, SKILL_HALFMOON);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/atflash/atflash.nut", "AtFlash", STATE_ATFLASH, SKILL_ATFLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/excalibur/excalibur.nut", "Excalibur", STATE_EXCALIBUR, SKILL_EXCALIBUR);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/devilslash/devilslash.nut", "DevilSlash", STATE_DEVILSLASH, SKILL_DEVILSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/timeslash/timeslash.nut", "TimeSlash", STATE_TIMESLASH, SKILL_TIMESLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/dragonupex/dragonupex.nut", "DragonUpEx", STATE_DRAGONUPEX, SKILL_DRAGONUPEX);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/magicswordshoot/magicswordshoot.nut", "MagicSwordShoot", STATE_MAGICSWORDSHOOT, SKILL_MAGICSWORDSHOOT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/jackcatch/jackcatch.nut", "JackCatch", STATE_JACKCATCH, SKILL_JACKCATCH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/breaksworddance/breaksworddance.nut", "BreakSwordDance", STATE_BREAKSWORDDANCE, SKILL_BREAKSWORDDANCE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/1_swordmaster/laevateinn/laevateinn.nut", "Laevateinn", STATE_LAEVATEINN, SKILL_LAEVATEINN);

/////////////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/shadowlancer/shadowlancer.nut", "ShadowLancer", STATE_SHADOWLANCER, SKILL_SHADOWLANCER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/shadowbinding/shadowbinding.nut", "ShadowBinding", STATE_SHADOWBINDING, SKILL_SHADOWBINDING);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/shadowharvest/shadowharvest.nut", "ShadowHarvest", STATE_SHADOWHARVEST, SKILL_SHADOWHARVEST);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/shadowhiding/shadowhiding.nut", "ShadowHiding", STATE_SHADOWHIDING, SKILL_SHADOWHIDING);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/scaffold/scaffold.nut", "Scaffold", STATE_SCAFFOLD, SKILL_SCAFFOLD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/souldrain/souldrain.nut", "SoulDrain", STATE_SOULDRAIN, SKILL_SOULDRAIN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/buckshot/buckshot.nut", "BuckShot", STATE_BUCKSHOT, SKILL_BUCKSHOT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/shadowpuppet/shadowpuppet.nut", "ShadowPuppet", STATE_SHADOWPUPPET, SKILL_SHADOWPUPPET);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/blackmirror/blackmirror.nut", "BlackMirror", STATE_BLACKMIRROR, SKILL_BLACKMIRROR);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/madness/madness.nut", "Madness", STATE_MADNESS, SKILL_MADNESS);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/congest/congest.nut", "Congest", STATE_CONGEST, SKILL_CONGEST);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/deadlycape/deadlycape.nut", "DeadlyCape", STATE_DEADLYCAPE, SKILL_DEADLYCAPE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/destroyer/destroyer.nut", "Destroyer", STATE_DESTROYER, SKILL_DESTROYER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/doomsday/doomsday.nut", "Doomsday", STATE_DOOMSDAY, SKILL_DOOMSDAY);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/starfall/starfall.nut", "StarFall", STATE_STARFALL, SKILL_STARFALL);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/immolation/immolation.nut", "Immolation", STATE_IMMOLATION, SKILL_IMMOLATION);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/deusexray/deusexray.nut", "DeusExray", STATE_DEUSEXRAY, SKILL_DEUSEXRAY);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/jihad/jihad.nut", "Jihad", STATE_JIHAD, SKILL_JIHAD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/2_darktempler/punishment/punishment.nut", "Punishment", STATE_PUNISHMENT, SKILL_PUNISHMENT);

///////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/whipswordbal/whipswordbal.nut", "WhipSwordBal", STATE_WHIPSWORDBAL, SKILL_WHIPSWORDBAL);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/snakedance/snakedance.nut", "SnakeDance", STATE_SNAKEDANCE, SKILL_SNAKEDANCE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/atfrenzy/atfrenzy.nut", "AtFrenzy", STATE_ATFRENZY, SKILL_ATFRENZY);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/pikesword/pikesword.nut", "PikeSword", STATE_PIKESWORD, SKILL_PIKESWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/clawblade/clawblade.nut", "ClawBlade", STATE_CLAWBLADE, SKILL_CLAWBLADE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/wildwhip/wildwhip.nut", "WildWhip", STATE_WILDWHIP, SKILL_WILDWHIP);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/blooddance/blooddance.nut", "BloodDance", STATE_BLOODDANCE, SKILL_BLOODDANCE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/darkstrike/darkstrike.nut", "DarkStrike", STATE_DARKSTRIKE, SKILL_DARKSTRIKE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/gigablade/gigablade.nut", "GigaBlade", STATE_GIGABLADE, SKILL_GIGABLADE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/phnom/phnom.nut", "Phnom", STATE_PHNOM, SKILL_PHNOM);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/blooddemonsword/blooddemonsword.nut", "BloodDemonSword", STATE_BLOODDEMONSWORD, SKILL_BLOODDEMONSWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/gigaslash/gigaslash.nut", "GigaSlash", STATE_GIGASLASH, SKILL_GIGASLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/ultimateblade/ultimateblade.nut", "UltimateBlade", STATE_ULTIMATEBLADE, SKILL_ULTIMATEBLADE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/ragnarok/ragnarok.nut", "Ragnarok", STATE_RAGNAROK, SKILL_RAGNAROK);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/splitdemonsword/splitdemonsword.nut", "SplitDemonSword", STATE_SPLITDEMONSWORD, SKILL_SPLITDEMONSWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/3_demonslayer/groupdance/groupdance.nut", "GroupDance", STATE_GROUPDANCE, SKILL_GROUPDANCE);

//////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/dualweapon/dualweapon.nut", "DualWeapon", STATE_DUALWEAPON, SKILL_DUALWEAPON);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/revolvingsword/revolvingsword.nut", "RevolvingSword", STATE_REVOLVINGSWORD, SKILL_REVOLVINGSWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/threeside/threeside.nut", "ThreeSide", STATE_THREESIDE, SKILL_THREESIDE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/inhalation/inhalation.nut", "Inhalation", STATE_INHALATION, SKILL_INHALATION);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/fivecircle/fivecircle.nut", "FiveCircle", STATE_FIVECIRCLE, SKILL_FIVECIRCLE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/rapidstep/rapidstep.nut", "RapidStep", STATE_RAPIDSTEP, SKILL_RAPIDSTEP);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/soarcut/soarcut.nut", "SoarCut", STATE_SOARCUT, SKILL_SOARCUT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/nearblow/nearblow.nut", "NearBlow", STATE_NEARBLOW, SKILL_NEARBLOW);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/earthpressure/earthpressure.nut", "EarthPressure", STATE_EARTHPRESSURE, SKILL_EARTHPRESSURE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/coalban/coalban.nut", "CoalBan", STATE_COALBAN, SKILL_COALBAN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/overblowslash/overblowslash.nut", "OverBlowSlash", STATE_OVERBLOWSLASH, SKILL_OVERBLOWSLASH);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/blastsword/blastsword.nut", "BlastSword", STATE_BLASTSWORD, SKILL_BLASTSWORD);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/fistofexplosion/fistofexplosion.nut", "FistOfExplosion", STATE_FISTOFEXPLOSION, SKILL_FISTOFEXPLOSION);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/cometblade/cometblade.nut", "CometBlade", STATE_COMETBLADE, SKILL_COMETBLADE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/fatalflower/fatalflower.nut", "FatalFlower", STATE_FATALFLOWER, SKILL_FATALFLOWER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/zweivoltageex/zweivoltageex.nut", "ZweiVoltageEx", STATE_ZWEIVOLTAGEEX, SKILL_ZWEIVOLTAGEEX);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/bigjang/bigjang.nut", "BigJang", STATE_BIGJANG, SKILL_BIGJANG);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/flowerbladedance/flowerbladedance.nut", "FlowerBladeDance", STATE_FLOWERBLADEDANCE, SKILL_FLOWERBLADEDANCE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/hermittriplestep/hermittriplestep.nut", "HermitTripleStep", STATE_HERMITTRIPLESTEP, SKILL_HERMITTRIPLESTEP);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/4_vegabond/moonlightslash/moonlightslash.nut", "ATMoonLightSlash", STATE_MOONLIGHTSLASH, SKILL_MOONLIGHTSLASH);

/////////////////////////
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/doubleshot/doubleshot.nut", "DoubleShot", STATE_DOUBLESHOT, SKILL_DOUBLESHOT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/rustynail/rustynail.nut", "RustyNail", STATE_RUSTYNAIL, SKILL_RUSTYNAIL);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/sliceimpact/sliceimpact.nut", "SliceImpact", STATE_SLICEIMPACT, SKILL_SLICEIMPACT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/dangeroushook/dangeroushook.nut", "DangerousHook", STATE_DANGEROUSHOOK, SKILL_DANGEROUSHOOK);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/blackout/blackout.nut", "BlackOut", STATE_BLACKOUT, SKILL_BLACKOUT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/blendingpain/blendingpain.nut", "BlendingPain", STATE_BLENDINGPAIN, SKILL_BLENDINGPAIN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/trace/trace.nut", "Trace", STATE_TRACE, SKILL_TRACE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/hangover/hangover.nut", "HangOver", STATE_HANGOVER, SKILL_HANGOVER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/shatteredglass/shatteredglass.nut", "ShatteredGlass", STATE_SHATTEREDGLASS, SKILL_SHATTEREDGLASS);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/deepdusk/deepdusk.nut", "DeepDusk", STATE_DEEPDUSK, SKILL_DEEPDUSK);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/wildflower/wildflower.nut", "WildFlower", STATE_WILDFLOWER, SKILL_WILDFLOWER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/shakerblast/shakerblast.nut", "ShakerBlast", STATE_SHAKERBLAST, SKILL_SHAKERBLAST);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/nightfall/nightfall.nut", "Nightfall", STATE_NIGHTFALL, SKILL_NIGHTFALL);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/lastorder/lastorder.nut", "LastOrder", STATE_LASTORDER, SKILL_LASTORDER);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/showdown/showdown.nut", "ShowDown", STATE_SHOWDOWN, SKILL_SHOWDOWN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/overpace/overpace.nut", "Overpace", STATE_OVERPACE, SKILL_OVERPACE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/bullseye/bullseye.nut", "BullsEye", STATE_BULLSEYE, SKILL_BULLSEYE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/straightshot/straightshot.nut", "StraightShot", STATE_STRAIGHTSHOT, SKILL_STRAIGHTSHOT);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/catharsis/catharsis.nut", "Catharsis", STATE_CATHARSIS, SKILL_CATHARSIS);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_ATSWORDMAN, "character/atswordman/5_blade/daybreak/daybreak.nut", "DayBreak", STATE_DAYBREAK, SKILL_DAYBREAK);

IRDSQRCharacter.pushScriptFiles("character/atswordman/atswordman_finall.nut");
