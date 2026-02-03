function onAfterSetState_priest_antiairupper(Viu4cE1FwJvz, yatWdrs8QfRgx, cTD5yy7KKbrnYP_9ws5BAt35, zm1sCTU0TE9j) {
    if (!Viu4cE1FwJvz) return;
    Viu4cE1FwJvz.setSkillSubState(Viu4cE1FwJvz.sq_GetVectorData(cTD5yy7KKbrnYP_9ws5BAt35, 0));
    Viu4cE1FwJvz.getVar("priest_antiairupper").setBool(0, false);
    Viu4cE1FwJvz.getVar("priest_antiairupper").setBool(1, false);
    if (CNSquirrelAppendage.sq_IsAppendAppendage(Viu4cE1FwJvz, "character/new_priest/jupiter/ap_jupiter.nut") == true) {
        Viu4cE1FwJvz.sq_SetCurrentAnimation(194);
        local gt7yzIfGnE9kwopnywQUV = sq_GetCurrentAnimation(Viu4cE1FwJvz);
        sq_Rewind(gt7yzIfGnE9kwopnywQUV);
    } else if (CNSquirrelAppendage.sq_IsAppendAppendage(Viu4cE1FwJvz, "appendage/character/ap_holymace.nut")) {
        Viu4cE1FwJvz.sq_SetCurrentAnimation(260);
        local gt7yzIfGnE9kwopnywQUV = sq_GetCurrentAnimation(Viu4cE1FwJvz);
        sq_Rewind(gt7yzIfGnE9kwopnywQUV);
        ChangQing_751675335_BodyHolyMace(Viu4cE1FwJvz, "AntiairUpper");
    }
}

function onKeyFrameFlag_priest_antiairupper(kDzKEanTPZ, H2WObZD1aH7E6) {
    if (!kDzKEanTPZ) return false;
    if (CNSquirrelAppendage.sq_IsAppendAppendage(kDzKEanTPZ, "character/new_priest/jupiter/ap_jupiter.nut") == true && kDzKEanTPZ.sq_IsMyControlObject()) {
        switch (H2WObZD1aH7E6) {
            case 0:
                kDzKEanTPZ.sq_StartWrite();
                kDzKEanTPZ.sq_WriteDword(250);
                kDzKEanTPZ.sq_WriteDword(1);
                kDzKEanTPZ.sq_WriteDword(kDzKEanTPZ.sq_GetBonusRateWithPassive(250, 20, 1, 1.0));
                kDzKEanTPZ.sq_SendCreatePassiveObjectPacket(24374, 0, 120, 0, 0);
                break;
            case 1:
                kDzKEanTPZ.sq_StartWrite();
                kDzKEanTPZ.sq_WriteDword(250);
                kDzKEanTPZ.sq_WriteDword(1);
                kDzKEanTPZ.sq_WriteDword(kDzKEanTPZ.sq_GetBonusRateWithPassive(250, 20, 1, 1.0));
                kDzKEanTPZ.sq_SendCreatePassiveObjectPacket(24374, 0, -180, 0, 0);
                kDzKEanTPZ.sq_StartWrite();
                kDzKEanTPZ.sq_WriteDword(250);
                kDzKEanTPZ.sq_WriteDword(2);
                kDzKEanTPZ.sq_WriteDword(kDzKEanTPZ.sq_GetBonusRateWithPassive(250, 20, 2, 1.0));
                kDzKEanTPZ.sq_SendCreatePassiveObjectPacket(24374, 0, -180, 0, 0);
                break;
        }
    }
    return true;
}

function onEnterFrame_priest_antiairupper(CQ9ynuGC6zpwJb3, CQtnMHyOosRcS6) {
    if (!CQ9ynuGC6zpwJb3 || !CQ9ynuGC6zpwJb3.isMyControlObject() || CQ9ynuGC6zpwJb3.getVar("priest_antiairupper").getBool(0)) return;
    if (CQtnMHyOosRcS6 == 5 && CNSquirrelAppendage.sq_IsAppendAppendage(CQ9ynuGC6zpwJb3, "appendage/character/ap_holymace.nut")) {
        CQ9ynuGC6zpwJb3.getVar("priest_antiairupper").setBool(0, true);
        sq_SetMyShake(CQ9ynuGC6zpwJb3, 5, 80);
        CQ9ynuGC6zpwJb3.sq_StartWrite();
        CQ9ynuGC6zpwJb3.sq_WriteDword(250);
        CQ9ynuGC6zpwJb3.sq_WriteDword(6);
        CQ9ynuGC6zpwJb3.sq_WriteDword(CQ9ynuGC6zpwJb3.sq_GetBonusRateWithPassive(253, -1, 2, 1.0));
        CQ9ynuGC6zpwJb3.sq_SendCreatePassiveObjectPacket(24374, 0, -180, 0, 0);
        CQ9ynuGC6zpwJb3.sq_StartWrite();
        CQ9ynuGC6zpwJb3.sq_WriteDword(250);
        CQ9ynuGC6zpwJb3.sq_WriteDword(5);
        CQ9ynuGC6zpwJb3.sq_WriteDword(CQ9ynuGC6zpwJb3.sq_GetBonusRateWithPassive(253, -1, 2, 1.0));
        CQ9ynuGC6zpwJb3.sq_SendCreatePassiveObjectPacket(24374, 0, -180, 0, 0);
    }
}