
ENUM_CHARACTERJOB_DEMONICLANCER <- 9

IRDSQRCharacter.pushScriptFiles("character/DemonicLancer/Header_DemonicLancer.nut");
IRDSQRCharacter.pushScriptFiles("character/DemonicLancer/DemonicLancer_common.nut");
IRDSQRCharacter.pushScriptFiles("character/DemonicLancer/passive_skill_DemonicLancer.nut");

IRDSQRCharacter.pushPassiveObj("character/demoniclancer/po_changqing_demoniclancer.nut", 24384);


IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DemonicLancerBackJump", STATE_DELANCERBACKJUMP, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DemonicLancerDashAttack", 15, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DemonicLancerJump", 6, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DemonicLancerJumpAttack", 7, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DemonicLancerAttack", 8, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/attack/attack.nut", "DarkLancerJumpAttack", STATE_DARKLANCERBACKATTACK, -1);

IRDSQRCharacter.pushState(9, "character/demoniclancer/quickpunto/quickpunto.nut", "QuickPunto", STATE_QUICKPUNTO, SKILL_QUICKPUNTO);
IRDSQRCharacter.pushState(9, "character/demoniclancer/helmshot/helmshot.nut", "HelmShot", STATE_HELMSHOT, SKILL_HELMSHOT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/hookandthrow/hookandthrow.nut", "HookAndThrow", STATE_HOOKANDTHROW, SKILL_HOOKANDTHROW);
IRDSQRCharacter.pushState(9, "character/demoniclancer/sideslash/sideslash.nut", "SideSlash", STATE_SIDESLASH, SKILL_SIDESLASH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/indure/indure.nut", "Indure", 19, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/indure/indure.nut", "Indure_Ex", STATE_INDUREATTACK, -1);
IRDSQRCharacter.pushState(9, "character/demoniclancer/paratrooper/paratrooper.nut", "Paratrooper", STATE_PARATROOPER, SKILL_PARATROOPER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/partisanshoot/partisanshoot.nut", "PartisanShoot", STATE_PARTISANSHOOT, SKILL_PARTISANSHOOT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/demonicanklecut/demonicanklecut.nut", "DemonicAnkleCut", STATE_DEMONICANKLECUT, SKILL_DEMONICANKLECUT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/surroundbreak/surroundbreak.nut", "SurroundBreak", STATE_SURROUNDBREAK, SKILL_SURROUNDBREAK);


IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/demoniclancersmash/demoniclancersmash.nut", "DemonicLancerSmash", STATE_DEMONICLANCERSMASH, SKILL_DEMONICLANCERSMASH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/demoniclancerelease/demoniclancerelease.nut", "DemonicLanceRelease", STATE_DEMONICLANCERELEASE, SKILL_DEMONICLANCERELEASE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/brandish/brandish.nut", "Brandish", STATE_BRANDISH, SKILL_BRANDISH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/headoncharge/headoncharge.nut", "HeadOnCharge", STATE_HEADONCHARGE, SKILL_HEADONCHARGE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/crescentslash/crescentslash.nut", "CrescentSlash", STATE_CRESCENTSLASH, SKILL_CRESCENTSLASH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/behead/behead.nut", "BeHead", STATE_BEHEAD, SKILL_BEHEAD);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/dreadbore/dreadbore.nut", "DreadBore", STATE_DREADBORE, SKILL_DREADBORE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/bladestorm/bladestorm.nut", "BladeStorm", STATE_BLADESTORM, SKILL_BLADESTORM);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/devastate/devastate.nut", "Devastate", STATE_DEVASTATE, SKILL_DEVASTATE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/youdied/youdied.nut", "YouDied", STATE_YOUDIED, SKILL_YOUDIED);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/lungestrike/lungestrike.nut", "LungeStrike", STATE_LUNGESTRIKE, SKILL_LUNGESTRIKE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/doomglaive/doomglaive.nut", "DoomGlaive", STATE_DOOMGLAIVE, SKILL_DOOMGLAIVE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/deadlymassacre/deadlymassacre.nut", "DeadlyMassacre", STATE_DEADLYMASSACRE, SKILL_DEADLYMASSACRE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/burstslash/burstslash.nut", "BurstSlash", STATE_BURSTSLASH, SKILL_BURSTSLASH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/1_duelist/demonicinferno/demonicinferno.nut", "DemonicInferno", STATE_DEMONICINFERNO, SKILL_DEMONICINFERNO);


IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/mirage/mirage.nut", "Mirage", STATE_MIRAGE, SKILL_MIRAGE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/swirlingspear/swirlingspear.nut", "SwirlingSpear", STATE_SWIRLINGSPEAR, SKILL_SWIRLINGSPEAR);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/mesocyclone/mesocyclone.nut", "MesoCyclone", STATE_MESOCYCLONE, SKILL_MESOCYCLONE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/risinglancer/risinglancer.nut", "RisingLancer", STATE_RISINGLANCER, SKILL_RISINGLANCER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/auralance/auralance.nut", "AuraLance", STATE_AURALANCE, SKILL_AURALANCE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/sturm/sturm.nut", "Sturm", STATE_STURM, SKILL_STURM);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/chainlance/chainlance.nut", "ChainLance", STATE_CHAINLANCE, SKILL_CHAINLANCE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/skytooth/skytooth.nut", "SkyTooth", STATE_SKYTOOTH, SKILL_SKYTOOTH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/pinpointslash/pinpointslash.nut", "PinPointSlash", STATE_PINPOINTSLASH, SKILL_PINPOINTSLASH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/rollingvulkan/rollingvulkan.nut", "RollingVulkan", STATE_ROLLINGVULKAN, SKILL_ROLLINGVULKAN);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/crescent/crescent.nut", "Crescent", STATE_CRESCENT, SKILL_CRESCENT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/auraforcejavelin/auraforcejavelin.nut", "AuraForceJavelin", STATE_AURAFORCEJAVELIN, SKILL_AURAFORCEJAVELIN);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/groundseeker/groundseeker.nut", "GroundSeeker", STATE_GROUNDSEEKER, SKILL_GROUNDSEEKER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/taserdrive/taserdrive.nut", "TaserDrive", STATE_TASERDRIVE, SKILL_TASERDRIVE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/mystflare/mystflare.nut", "MystFlare", STATE_MYSTFLARE, SKILL_MYSTFLARE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/extremeskillarts/extremeskillarts.nut", "ExtremeSkillArts", STATE_EXTREMESKILLARTS, SKILL_EXTREMESKILLARTS);
IRDSQRCharacter.pushState(9, "character/demoniclancer/2_vanguard/twinpunto/twinpunto.nut", "TwinPunto", STATE_TWINPUNTO, SKILL_TWINPUNTO);


IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/molehunt/molehunt.nut", "MoleHunt", STATE_MOLEHUNT, SKILL_MOLEHUNT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/serverntlance/serverntlance.nut", "ServerntLance", STATE_SERVERNTLANCE, SKILL_SERVERNTLANCE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/needler/needler.nut", "Needler", STATE_NEEDLER, SKILL_NEEDLER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/buffalofall/buffalofall.nut", "Buffalofall", STATE_BUFFALOFALL, SKILL_BUFFALOFALL);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/manaextract/manaextract.nut", "ManaExtract", STATE_MANAEXTRACT, SKILL_MANAEXTRACT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/serverntlanceassult/serverntlanceassult.nut", "ServerntLanceAssult", STATE_SERVERNTLANCEASSULT, SKILL_SERVERNTLANCEASSULT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/stringwing/stringwing.nut", "StringWing", STATE_STRINGWING, SKILL_STRINGWING);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/drillingneck/drillingneck.nut", "DrillingNeck", STATE_DRILLINGNECK, SKILL_DRILLINGNECK);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/burnlocust/burnlocust.nut", "BurnLocust", STATE_BURNLOCUST, SKILL_BURNLOCUST);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/lambfence/lambfence.nut", "LambFence", STATE_LAMBFENCE, SKILL_LAMBFENCE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/penetratehead/penetratehead.nut", "PenetrateHead", STATE_PENETRATEHEAD, SKILL_PENETRATEHEAD);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/scalegrinder/scalegrinder.nut", "ScaleGrinder", STATE_SCALEGRINDER, SKILL_SCALEGRINDER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/dragonslayer/dragonslayer.nut", "DragonSlayer", STATE_DRAGONSLAYER, SKILL_DRAGONSLAYER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/partisanskewer/partisanskewer.nut", "PartisanSkewer", STATE_PARTISANSKEWER, SKILL_PARTISANSKEWER);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/earthwormhunt/earthwormhunt.nut", "EarthwormHunt", STATE_EARTHWORMHUNT, SKILL_EARTHWORMHUNT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/lightningstriketrap/lightningstriketrap.nut", "LightningStrikeTrap", STATE_LIGHTNINGSTRIKETRAP, SKILL_LIGHTNINGSTRIKETRAP);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/grinderjet/grinderjet.nut", "GrinderJet", STATE_GRINDERJET, SKILL_GRINDERJET);
IRDSQRCharacter.pushState(9, "character/demoniclancer/3_dragonianlancer/deathcharge/deathcharge.nut", "DeathCharge", STATE_DEATHCHARGE, SKILL_DEATHCHARGE);


IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkambition/darkambition.nut", "DarkAmbition", STATE_DARKAMBITION, SKILL_DARKAMBITION);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/demoniclancerdoublethrow/demoniclancerdoublethrow.nut", "DemoniclancerDoubleThrow", STATE_DEMONICLANCERDOUBLETHROW, SKILL_DEMONICLANCERDOUBLETHROW);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/helixspear/helixspear.nut", "HelixSpear", STATE_HELIXSPEAR, SKILL_HELIXSPEAR);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/despair/despair.nut", "Despair", STATE_DESPAIR, SKILL_DESPAIR);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/piercingdrive/piercingdrive.nut", "PiercingDrive", STATE_PIERCINGDRIVE, SKILL_PIERCINGDRIVE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkness/darkness.nut", "Darkness", STATE_DARKNESS, SKILL_DARKNESS);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkburial/darkburial.nut", "DarkBurial", STATE_DARKBURIAL, SKILL_DARKBURIAL);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/spiralrush/spiralrush.nut", "SpiralRush", STATE_SPIRALRUSH, SKILL_SPIRALRUSH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/diffusion/diffusion.nut", "Diffusion", STATE_DIFFUSION, SKILL_DIFFUSION);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkstar/darkstar.nut", "DarkStar", STATE_DARKSTAR, SKILL_DARKSTAR);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkexplosionofmeat/darkexplosionofmeat.nut", "DarkExplosionOfMeat", STATE_DARKEXPLOSIONOFMEAT, SKILL_DARKEXPLOSIONOFMEAT);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkspearsuccessivethrowing/darkspearsuccessivethrowing.nut", "DarkSpearSuccessivethrowing", STATE_DARKSPEARSUCCESSIVETHROWING, SKILL_DARKSPEARSUCCESSIVETHROWING);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkdivision/darkdivision.nut", "DarkDivision", STATE_DARKDIVISION, SKILL_DARKDIVISION);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/violentpierce/violentpierce.nut", "ViolentPierce", STATE_VIOLENTPIERCE, SKILL_VIOLENTPIERCE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/fallingdeath/fallingdeath.nut", "FallingDeath", STATE_FALLINGDEATH, SKILL_FALLINGDEATH);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/darkimpulse/darkimpulse.nut", "DarkImpulse", STATE_DARKIMPULSE, SKILL_DARKIMPULSE);
IRDSQRCharacter.pushState(9, "character/demoniclancer/4_darklancer/destroylight/destroylight.nut", "DestroyLight", STATE_DESTROYLIGHT, SKILL_DESTROYLIGHT);
