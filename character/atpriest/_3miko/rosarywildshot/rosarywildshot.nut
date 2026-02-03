
function checkExecutableSkill_RosaryWildShot(CQcu3oSP)
{
	if (!CQcu3oSP) return false;
	local CQAUpKre75 = CQcu3oSP.sq_IsUseSkill(SKILL_ROSARYWILDSHOT);
	
	if (CQAUpKre75)
	{
		CQcu3oSP.sq_IntVectClear();
		CQcu3oSP.sq_IntVectPush(CQcu3oSP.sq_GetIntData(SKILL_ROSARYWILDSHOT, 12) == 0 ? 0:10);
		CQcu3oSP.sq_AddSetStatePacket(STATE_ROSARYWILDSHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_RosaryWildShot(CQdk36T7qqpB)
{
	if (!CQdk36T7qqpB) return false;
	return true;
}

function onEndCurrentAni_RosaryWildShot(CQy7oc2ZN)
{
	if(!CQy7oc2ZN) return;
	if(!CQy7oc2ZN.isMyControlObject()) return;
	local CQNVguDsx3A = CQy7oc2ZN.getSkillSubState();
	switch(CQNVguDsx3A)
	{
	case 1:
	case 10:
		CQy7oc2ZN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQy7oc2ZN.sq_IntVectClear();
		CQy7oc2ZN.sq_IntVectPush(CQNVguDsx3A + 1);
		CQy7oc2ZN.sq_AddSetStatePacket(STATE_ROSARYWILDSHOT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setState_RosaryWildShot(CQgDFGYTaU, CQoob474RFLn, CQ2qNzKJW)
{
    switch(CQoob474RFLn)
    {
    case 10:
        setCurrentAnimationFromCutomIndex(CQgDFGYTaU, 8);
        CQgDFGYTaU.sq_SetMoveParticle( "particle/atspearofvictory.ptl", 0.0, -20.0);
        break;
    case 11:
        setCurrentAnimationFromCutomIndex(CQgDFGYTaU, 7);
        CQgDFGYTaU.setTimeEvent(0, CQgDFGYTaU.getVar().get_vector(3), 1, false);
        break;
    case 12:
		CQgDFGYTaU.stopTimeEvent(0);
		CQgDFGYTaU.sq_RemoveMoveParticle();
        local CQmltWpm4bM = CQgDFGYTaU.getCustomAnimation(5);
        local CQJ89Dbh = CQgDFGYTaU.getVar().get_vector(2) / 100.0;
        CQmltWpm4bM.setImageRateFromOriginal(CQJ89Dbh, CQJ89Dbh);
        CQmltWpm4bM.setAutoLayerWorkAnimationAddSizeRate(CQJ89Dbh);
        sq_SetAttackBoundingBoxSizeRate(CQmltWpm4bM, CQJ89Dbh, CQJ89Dbh, CQJ89Dbh);
        CQgDFGYTaU.setCurrentAnimation(CQmltWpm4bM);

        local CQkBt19HA9 = sq_GetCustomAttackInfo(CQgDFGYTaU, 4);
        sq_SetCurrentAttackBonusRate(CQkBt19HA9, CQgDFGYTaU.getVar().get_vector(1));
        sq_SetCurrentAttackInfo(CQgDFGYTaU, CQkBt19HA9);
		
		/* 
        for(local CQaF9kOikcsK = 0; CQaF9kOikcsK < CQgDFGYTaU.getVar("damager").get_obj_vector_size(); CQaF9kOikcsK++)
        {
            local CQ5GPeQbi = CQgDFGYTaU.getVar("damager").get_obj_vector(CQaF9kOikcsK);
            CQ5GPeQbi = sq_GetCNRDObjectToActiveObject(CQ5GPeQbi);
			if(!CQ5GPeQbi) continue;
            CNSquirrelAppendage.sq_RemoveAppendage(CQ5GPeQbi, "character/atpriest/_1crusader/spearofvictory/ap_spearofvictory.nut");
        } */
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYWILDSHOT, po_setState_RosaryWildShot);


function po_onTimeEvent_RosaryWildShot(CQwEzPhMV7F, CQZwZNNS, CQzxwhPtGs)
{
    switch(CQZwZNNS)
    {
    case 0:
		if(CQwEzPhMV7F.isMyControlObject())
			sq_SetMyShake(CQwEzPhMV7F, 2, 100);
		CQwEzPhMV7F.resetHitObjectList();
		if(CQzxwhPtGs == CQwEzPhMV7F.getVar().get_vector(1) - 1)
		{
			local CQOd5qwdc5wd = CQwEzPhMV7F.getVar().get_vector(3);
			sq_SetCurrentAttackInfoFromCustomIndex(CQwEzPhMV7F, CQOd5qwdc5wd == 0 ? 95:128);
			local CQ8MQI4Vs = CQwEzPhMV7F.getVar().get_vector(2)*0.01;
			local CQWJ4VHO2Hi = CQOd5qwdc5wd == 0 ? "passiveobject/changqing_751675335_new/atpriest/animation/atrosarywildshot/hiteffect03_01.ani"
									:"passiveobject/changqing_751675335_new/atpriest/animation/atrosarywildshot/fastcastingver/domeexplosiontalisman_11.ani";
			changeObjectAnimationSize(sq_AddDrawOnlyAniFromParent(CQwEzPhMV7F, CQWJ4VHO2Hi, 0, 0,0), CQ8MQI4Vs);
		}
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYWILDSHOT, po_onTimeEvent_RosaryWildShot);


function po_onEndCurrentAni_RosaryWildShot(CQCsEfux)
{
    if(CQCsEfux.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQCsEfux);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYWILDSHOT, po_onEndCurrentAni_RosaryWildShot);


function po_onAttack_RosaryWildShot(CQcrjUc7Z, CQAYHE6LjFl, CQdRnZJw, CQy2M9UT6b)
{
	onAttack_TalismanChange(CQcrjUc7Z, CQAYHE6LjFl, CQdRnZJw, CQy2M9UT6b);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ROSARYWILDSHOT, po_onAttack_RosaryWildShot);
