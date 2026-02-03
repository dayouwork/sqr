IRDSQRCharacter.pushScriptFiles("character/gunner_3rd/gunner_header.nut");

IRDSQRCharacter.pushState(2, "character/gunner_3rd/virtualrush/virtualrush.nut", "VirtualRush", STATE_VIRTUAL_RUSH, SKILL_VIRTUAL_RUSH);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/gw16/gw16.nut", "GW16", STATE_GW16, SKILL_GW16);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/wildrnessstorm/wildrnessstorm.nut", "WildrnessStorm", STATE_WILDRNESS_STORM, SKILL_WILDRNESS_STORM);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/eternalbuster/eternalbuster.nut", "EternalBuster", STATE_ETERNAL_BUSTER, SKILL_ETERNAL_BUSTER);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/orbitaldisaster/orbitaldisaster.nut", "OrbitalDisaster", STATE_ORBITAL_DISASTER, SKILL_ORBITAL_DISASTER);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/mldrs95/mldrs95.nut", "MLDRS95", STATE_MLDRS95, SKILL_MLDRS95);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/deathcrisis/deathcrisis.nut", "DeathCrisis", STATE_DEATHCRISIS, SKILL_DEATHCRISIS);
IRDSQRCharacter.pushState(2, "character/gunner_3rd/accelationtrigger/accelationtrigger.nut", "AccelationTrigger", STATE_ACCELATIONTRIGGER, SKILL_ACCELATIONTRIGGER);

//ãæîÃÌª
IRDSQRCharacter.pushPassiveObj("character/gunner_3rd/po_gunner.nut", 24328);
IRDSQRCharacter.pushPassiveObj("character/gunner/returnedsniper/po_returnedsniper.nut", 24343); 
//IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/returnedsniper/returnedsniper.nut", "NielSniper", 13, -1);
IRDSQRCharacter.pushState(ENUM_CHARACTERJOB_GUNNER, "character/gunner/returnedsniper/returnedsniper.nut", "ReturnedSniper", 119, -1);