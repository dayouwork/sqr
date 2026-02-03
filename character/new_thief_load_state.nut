
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????¬à?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?¬Ö{???????A???|?i?H???{?C


 
 

 
 


 
IRDSQRCharacter.pushPassiveObj("js60_qq506807329/share_obj/share_po_new_thief_24378.nut", 24378);
sq_RunScript("js60_qq506807329/share_obj/new_thief/setcustomdata.nut");
sq_RunScript("js60_qq506807329/share_obj/new_thief/setstate.nut");
sq_RunScript("js60_qq506807329/share_obj/new_thief/procappend.nut");
sq_RunScript("js60_qq506807329/share_obj/new_thief/onendcurrentani.nut");
sq_RunScript("js60_qq506807329/share_obj/new_thief/else.nut");

 
 
IRDSQRCharacter.pushScriptFiles("character/new_thief/new_thief_header.nut");  
IRDSQRCharacter.pushScriptFiles("character/new_thief/new_thief_common.nut");  
IRDSQRCharacter.pushScriptFiles("character/new_thief/passive_skill_new_thief.nut");  


 
 
 
 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/exoticrampant/exoticrampant.nut", "thief_exoticrampant", 220, 220);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/distribution/distribution.nut", "thief_distribution", 221, 221);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/novaremnant/novaremnant.nut", "thief_novaremnant", 222, 222);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/executionerslash/executionerslash.nut", "thief_executionerslash", 223, 223);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/nicolasblackarachnia/nicolasblackarachnia.nut", "thief_nicolasblackarachnia", 224, 224);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/new_thief/ballacreadvent/ballacreadvent.nut", "thief_ballacreadvent", 225, 225);

//Ì¤ÕÓ
IRDSQRCharacter.pushPassiveObj("unclebang_shared_passive_object/po_thief_shared_rogue.nut", 24346);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/chainsaw/chainsaw.nut", "thief_chainsaw", STATE_THIEF_CHAINSAW, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hurricane/hurricane.nut", "thief_hurricane", STATE_THIEF_HURRICANE, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/shakedown/shakedown.nut", "shakedown", STATE_SHAKEDOWN, SKILL_SHAKEDOWN);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/sworddance/sworddance.nut", "sworddance", STATE_SWORDDANCE, SKILL_SWORDDANCE);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/vanishingillusion/vanishingillusion.nut","vanishingillusion",STATE_THIEF_VANISHINGILLUSION,SKILL_THIEF_VANISHINGILLUSION);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/risingcut/risingcut.nut", "thief_risingcut", 20, 1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/shiningcut/shiningcut.nut", "thief_shiningcut", 22, 3);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/vanditcut/vanditcut.nut", "thief_vanditcut", 31, 16);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/excelstrike/excelstrike.nut", "thief_excelstrike", 38, 47);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/lightningarrow/lightningarrow.nut", "thief_lightningarrow", 37, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/verticalspiral/verticalspiral.nut", "thief_verticalspiral", 56, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/sonicassault/sonicassault.nut", "thief_sonicassault", 57, 34);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/chainsawex/chainsawex.nut", "thief_chainsawex", 66, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/verticalspiralex/verticalspiralex.nut", "thief_verticalspiralex", 65, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/doublepierce/doublepierce.nut", "thief_doublepierce", 52, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/silverstream/silverstream.nut", "silverstream", 45, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_risingcut_hitend", 30, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_vanditcut_hitend", 32, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_shiningcut_hitend", STATE_SHININGCUTHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_excelstrike_hitend", STATE_EXCELSTRIKEHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_doublepierce_hitend", STATE_DOUBLEPIERCEHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_lightningarrow_hitend", STATE_LIGHTNINGARROWHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_verticalspiral_hitend", STATE_VERTICALSPIRALHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_sonicassault_hitend", STATE_SONICASSAULTHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_chainsawex_hitend", STATE_CHAINSAWEXHITEND, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/1_rogue/hitend/hitend.nut", "thief_verticalspiralex_hitend", STATE_VERTICALSPIRALEXHITEND, -1);


//ô¶ûëð®÷­â¢
IRDSQRCharacter.pushPassiveObj("character/thief/po_thief.nut", 24341);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/phantomstrom/phantomstrom.nut","NewPhantomstrom",STATE_PHANTOMSTROM,SKILL_PHANTOMSTROM);
IRDSQRCharacter.pushScriptFiles("character/thief/ballac/creat.nut");


IRDSQRCharacter.pushPassiveObj("character/thief/passiveobject/po_thief_skill.nut", 24344);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/ballacreattack/ballacreattack.nut", "BallacreAttack", STATE_BallacreAttack, SKILL_BallacreAttack);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/necromancer/blameofdead/blameofdead.nut", "blameofdead", 150, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/necromancer/darklure/darklure.nut", "darklure", 151, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_THIEF, "character/thief/necromancer/livingdead/livingdead.nut", "livingdead", 233, 233);