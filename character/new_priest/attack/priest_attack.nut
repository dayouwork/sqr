function onAfterSetState_priest_attack(wuwWndgc5uQvq, NOZoRDxEi6Ru4YgXAs, NqlchM1GTjOK, q3oXejoUPjM5Ni) {
    if (!wuwWndgc5uQvq) return;
    local substate = wuwWndgc5uQvq.sq_GetVectorData(NqlchM1GTjOK, 0);
    wuwWndgc5uQvq.setSkillSubState(substate);
    wuwWndgc5uQvq.getVar("priest_attack").setBool(0, false);
}

function onEnterFrame_priest_attack(CQvek7OikwE7N2, CQCLMFMbZfaekzA2Y) {
    if (!CQvek7OikwE7N2) return;
    if (CQCLMFMbZfaekzA2Y == 2 && CQvek7OikwE7N2.isMyControlObject() && CQvek7OikwE7N2.isCurrentCutomAniIndex(48) && sq_GetSkillLevel(CQvek7OikwE7N2, 226) > 0 && !CQvek7OikwE7N2.getVar("priest_attack").getBool(0)) {
        local CQcOu2AfjthYfH = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
        local CQAtMTeDuVDgTWZ5 = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
        if (CNSquirrelAppendage.sq_IsAppendAppendage(CQvek7OikwE7N2, CQcOu2AfjthYfH)) {
            local CQ6k5cMJPbhsXgcqm = "character/priest/effect/animation/chakraofgod/light/repeatedsmash_swingrepeat.ani";
            createAnimationPooledObject(CQvek7OikwE7N2, CQ6k5cMJPbhsXgcqm, true, CQvek7OikwE7N2.getXPos(), CQvek7OikwE7N2.getYPos(), CQvek7OikwE7N2.getZPos());

        } else if (CNSquirrelAppendage.sq_IsAppendAppendage(CQvek7OikwE7N2, CQAtMTeDuVDgTWZ5)) {
            local CQ6k5cMJPbhsXgcqm = "character/priest/effect/animation/chakraofgod/fire/repeatedsmash_swingrepeat.ani";
            createAnimationPooledObject(CQvek7OikwE7N2, CQ6k5cMJPbhsXgcqm, true, CQvek7OikwE7N2.getXPos(), CQvek7OikwE7N2.getYPos(), CQvek7OikwE7N2.getZPos());
        }
    }
	if(CQCLMFMbZfaekzA2Y == 4 && CQvek7OikwE7N2.isMyControlObject() && CQvek7OikwE7N2.isCurrentCutomAniIndex(258))
	{
		sq_SetMyShake(CQvek7OikwE7N2,5,80);
		CQvek7OikwE7N2.sq_StartWrite();
		CQvek7OikwE7N2.sq_WriteDword(250);
		CQvek7OikwE7N2.sq_WriteDword(6);
		CQvek7OikwE7N2.sq_WriteDword(CQvek7OikwE7N2.sq_GetPowerWithPassive(253, -1, 2, -1, 1.0));
		CQvek7OikwE7N2.sq_SendCreatePassiveObjectPacket(24374, 0, 190, 0, 0);
		CQvek7OikwE7N2.sq_StartWrite();
		CQvek7OikwE7N2.sq_WriteDword(250);
		CQvek7OikwE7N2.sq_WriteDword(5);
		CQvek7OikwE7N2.sq_WriteDword(CQvek7OikwE7N2.sq_GetPowerWithPassive(253, -1, 2, -1, 1.0));
		CQvek7OikwE7N2.sq_SendCreatePassiveObjectPacket(24374, 0, 190, 0, 0);
		
	}
}

function onKeyFrameFlag_priest_attack(DkEHbbjx_24vxFBkGP, ChaLUV1_4iGNDnbLOh93py) {
    if (!DkEHbbjx_24vxFBkGP) return false;
    if (DkEHbbjx_24vxFBkGP.isCurrentCutomAniIndex(191) &&
        CNSquirrelAppendage.sq_IsAppendAppendage(DkEHbbjx_24vxFBkGP, "character/new_priest/jupiter/ap_jupiter.nut") == true &&
        DkEHbbjx_24vxFBkGP.sq_IsMyControlObject()) {
        if (ChaLUV1_4iGNDnbLOh93py == 0) {
            sq_SetMyShake(DkEHbbjx_24vxFBkGP, 5, 80);
            DkEHbbjx_24vxFBkGP.sq_StartWrite();
            DkEHbbjx_24vxFBkGP.sq_WriteDword(250);
            DkEHbbjx_24vxFBkGP.sq_WriteDword(1);
            DkEHbbjx_24vxFBkGP.sq_WriteDword(DkEHbbjx_24vxFBkGP.sq_GetBonusRateWithPassive(250, 8, 1, 1.0));
            DkEHbbjx_24vxFBkGP.sq_SendCreatePassiveObjectPacket(24374, 0, 190, 0, 0);
            DkEHbbjx_24vxFBkGP.sq_StartWrite();
            DkEHbbjx_24vxFBkGP.sq_WriteDword(250);
            DkEHbbjx_24vxFBkGP.sq_WriteDword(2);
            DkEHbbjx_24vxFBkGP.sq_WriteDword(DkEHbbjx_24vxFBkGP.sq_GetBonusRateWithPassive(250, 8, 2, 1.0));
            DkEHbbjx_24vxFBkGP.sq_SendCreatePassiveObjectPacket(24374, 0, 190, 0, 0);
        }
    }
    return true;
}