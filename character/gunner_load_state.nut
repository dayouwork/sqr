
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????ï¿½ï¿½?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?ï¿½ï¿½{???????A???|?i?H???{?C


 
IRDSQRCharacter.pushPassiveObj("js60_qq506807329/share_obj/share_po_gunner_24371.nut", 24371);
sq_RunScript("js60_qq506807329/share_obj/gunner/setcustomdata.nut");
sq_RunScript("js60_qq506807329/share_obj/gunner/setstate.nut");
sq_RunScript("js60_qq506807329/share_obj/gunner/procappend.nut");
sq_RunScript("js60_qq506807329/share_obj/gunner/onendcurrentani.nut");
sq_RunScript("js60_qq506807329/share_obj/gunner/else.nut");

 
 
 
IRDSQRCharacter.pushScriptFiles("character/gunner/gunner_header.nut");  
IRDSQRCharacter.pushScriptFiles("character/gunner/gunner_common.nut");  
IRDSQRCharacter.pushScriptFiles("Character/gunner/passive_skill_gunner.nut"); 

 
 
 
 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/msc7/msc7.nut", "gunner_msc7", 232, 232);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/seismicwave/seismicwave.nut", "gunner_seismicwave", 233, 233);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/plasmaboost/plasmaboost.nut", "gunner_plasmaboost", 234, 234);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/bursterbeamnew/bursterbeamnew.nut", "gunner_bursterbeamnew", 235, 235);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/deadlyapproach/deadlyapproach.nut", "gunner_deadlyapproach", 236, 236);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/wipeout/wipeout.nut", "gunner_wipeout", 237, 237);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/suppressingfire/suppressingfire.nut", "gunner_suppressingfire", 238, 238);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/fastdraw/fastdraw.nut", "gunner_fastdraw", 239, 239);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/seventhflow/seventhflow.nut", "gunner_seventhflow", 240, 240);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/pistolcarbine/pistolcarbine.nut", "gunner_pistolcarbine", 241, 241);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gravitygrenade/gravitygrenade.nut", "gunner_gravitygrenade", 242, 242);


IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/dangerclose_old/dangerclose_old.nut", "gunner_dangerclose_old", 243, 243);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/g38arg/g38arg.nut", "gunner_g38arg", 244, 244);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/supernova/supernova.nut", "gunner_supernova", 245, 245);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/dimensionrunner/dimensionrunner.nut", "gunner_dimensionrunner", 246, 246);

 
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hellmarch/hellmarch.nut", "gunner_hellmarch", 247, 247);


 
 


 
//IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/windmill/windmill.nut", "gunner_windmill", 19, -1);
//IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/punisher/punisher1.nut", "gunner_punisher1", 21, -1); 
//IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/punisher/punisher2.nut", "gunner_punisher2", 22, -1); 
//IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/aerialknee/aerialknee.nut", "gunner_aerialknee", 20, -1);

//õ±Ý¶ùÃ
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "Character/gunner/overcharge/overcharge.nut", "overcharge", 252, 252);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/overcharge/overcharge.nut", "gunner_charge", 32, -1);

//îÃÌª
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/lockonsupport/lockonsupport.nut", "LockOnSupport", STATE_LockOnSupport, SKILL_LockOnSupport);
IRDSQRCharacter.pushPassiveObj("character/gunner/lockonsupport/po_lockonsupport.nut", 24335);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/crossshoot.nut", "crossshoot", 152, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/napalmbomb.nut", "napalmbomb", 153, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/m18claymore.nut", "m18claymore", 154, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/m18claymoreex.nut", "m18claymoreex", 155, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/chargebuster.nut", "chargebuster", 156, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_spitfire/maxwell.nut", "maxwell", 127, 127);

//Ñ¦Ìþì£ÊÆù¬ÔÑ
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_throw.nut", "gunner_throw", 13, -1);
IRDSQRCharacter.pushPassiveObj("character/gunner/hs_1/po_gunner_hs1.nut", 24240);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "ateam", -1, 123);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotRX78", 130, 27);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotEz8", 129, 28);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotExs", 128, 29);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotTempester", 163, 63);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotEz8Ex", 29, 105);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/hs_1/changqing_751675335_hs1.nut", "RobotExsEx", 106, 106);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/virtualrush/virtualrush.nut", "virtualrush", 124, 124);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/holdandgo/holdandgo.nut", "holdandgo", 125, 125);

//ÓÞóæì£ÊÆù¬ÔÑ
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/alphasupport/alphasupport.nut", "houzuoli", 30, -1);
IRDSQRCharacter.pushPassiveObj("character/gunner/passiveobject_new/po_gunner_skill.nut", 24334);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/skill_new/skill_new.nut", "Gatling", 26, 12);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/skill_new/skill_new.nut", "gunner_skill_new", 120, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_launcher/msc7new.nut", "msc7new", 150, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/gunner_launcher/extruder.nut", "extruder", 151, -1);

//êÛàøÞÒàÊ
IRDSQRCharacter.pushPassiveObj("character/gunner/satelaser/po_satelaser.nut", 24322);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/satelaser/satelaser.nut", "satelaser", 126, 54);

//Ø¼êýÒýñìøï
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/MultiHeadShot/MultiHeadShot.nut", "MultiHeadShot", 37, 72);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/MultiHeadShot/MultiHeadShot.nut", "NewMultiHeadShot", 101, 72);
IRDSQRCharacter.pushScriptFiles("character/gunner/doublegunhawk/doublegunhawk.nut");
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/headshot/headshot.nut", "headshot", 157, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/turningshoot/turningshoot.nut", "turningshoot", 158, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/randomshoot/randomshoot.nut", "randomshoot", 159, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/walkshoot/walkshoot.nut", "WalkShoot", 27, 15);

//ß²Ö§Û¡
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/TripleTap/TripleTap.nut", "TripleTap", STATE_TRIPLETAB, SKILL_TRIPLETAB);