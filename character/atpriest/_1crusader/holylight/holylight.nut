
function checkExecutableSkill_HolyLight(CQfgmhiDadMs)
{
    if (!CQfgmhiDadMs) return false;
	local CQONAFOf = 0;
    for(local CQTYwQMBzMf = 0; CQTYwQMBzMf < CQfgmhiDadMs.getMyPassiveObjectCount(24382); CQTYwQMBzMf++)
    {
        local CQsR5OAy = CQfgmhiDadMs.getMyPassiveObject(24382, CQTYwQMBzMf);
        if(!CQsR5OAy) continue;
        if(CQsR5OAy.getVar("skill").get_vector(0) == SKILL_HOLYLIGHT && CQsR5OAy.getState() < 12)
		{
            CQsR5OAy.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			CQONAFOf++;
		}
    }
	if(CQONAFOf > 0) return false;

    local CQ62wBeYfu = CQfgmhiDadMs.sq_IsUseSkill(SKILL_HOLYLIGHT);
    if (CQ62wBeYfu)
    {
        CQfgmhiDadMs.sq_IntVectClear();
        CQfgmhiDadMs.sq_IntVectPush(0);
        CQfgmhiDadMs.sq_AddSetStatePacket(STATE_HOLYLIGHT, STATE_PRIORITY_IGNORE_FORCE, true);
        return true;
    }
    return false;
}

function checkCommandEnable_HolyLight(CQeK4Rk9rBKl)
{
	if (!CQeK4Rk9rBKl) return false;
	return true;
}

function onSetState_HolyLight(CQXIEmHP3, CQxWjsurbPN, CQPvHXcz, CQ9gUd7Zkz)
{
    if(!CQXIEmHP3) return;
    local CQthMbKsusay = CQXIEmHP3.sq_GetVectorData(CQPvHXcz, 0);
    CQXIEmHP3.setSkillSubState(CQthMbKsusay);
    local CQB4upoQC = sq_GetSkillLevel(CQXIEmHP3, SKILL_HOLYLIGHT);

    switch(CQthMbKsusay)
    {
    case 0:
	CQXIEmHP3.getVar("BlessOfAngelSkill").setBool(SKILL_HOLYLIGHT , false);	
	CQXIEmHP3.getVar("ZealOfFaithSkills").setBool(SKILL_HOLYLIGHT , false);	
        CQXIEmHP3.sq_StopMove();
        CQXIEmHP3.sq_PlaySound("PW_HOLYLIGHT");

        CQXIEmHP3.sq_SetCurrentAnimation(ANI_6_HOLYLIGHT_CAST_BODY);
        local CQvZMLv4qTF  = sq_GetCastTime(CQXIEmHP3, SKILL_BLESSOFPROTECTION, CQB4upoQC);
        local CQDPu7VJ = sq_GetCurrentAnimation(CQXIEmHP3);
        local CQRudYIp92 = CQDPu7VJ.getDelaySum(false);
        local CQiUAiqjaUEK = CQRudYIp92.tofloat() / CQvZMLv4qTF.tofloat();
        CQXIEmHP3.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQiUAiqjaUEK, CQiUAiqjaUEK);
        sq_StartDrawCastGauge(CQXIEmHP3, CQRudYIp92, true);
        break;
    case 1:
        CQXIEmHP3.sq_SetCurrentAnimation(ANI_6_HOLYLIGHT_START_BODY);

        UseSkill_HolyLight(CQXIEmHP3);
        CQXIEmHP3.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, 1.0, 1.0);
        break;
    }
}

function onEndState_HolyLight(CQ1kcHg11, CQU6C5BoWMD)
{
	if(!CQ1kcHg11) return;
	sq_EndDrawCastGauge(CQ1kcHg11);
}

function onEndCurrentAni_HolyLight(CQHCrxOn)
{
	if(!CQHCrxOn) return;
	if(!CQHCrxOn.isMyControlObject()) return;
	local CQjS6tzfhS = CQHCrxOn.getSkillSubState();
	switch(CQjS6tzfhS)
	{
	case 1:
		CQHCrxOn.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQHCrxOn.sq_IntVectClear();
		CQHCrxOn.sq_IntVectPush(CQjS6tzfhS + 1);
		CQHCrxOn.sq_AddSetStatePacket(STATE_HOLYLIGHT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_HolyLight(CQQieF4DA, CQLm62Gy6c2, CQlTsTyc)
{
	if(!CQQieF4DA) return;
	if(CQLm62Gy6c2 != SKILL_HOLYLIGHT) return;
	
}




function po_setCustomData_HolyLight(CQI7TrxVVC, CQ7VJA5PlzIS)
{
    local CQrDmMEeG = sq_GetCustomAttackInfo(CQI7TrxVVC, 5);
    sq_SetCurrentAttackPower(CQrDmMEeG, CQ7VJA5PlzIS.readDword());
    sq_SetCurrentAttackInfo(CQI7TrxVVC, CQrDmMEeG);
	
    CQI7TrxVVC.getVar().push_vector(CQ7VJA5PlzIS.readDword());	
	local CQCo2jn7d4H = CQ7VJA5PlzIS.readDword();				
	local CQcqmQdZ = CQ7VJA5PlzIS.readDword();				
	CQI7TrxVVC.getVar().push_vector(CQcqmQdZ);		
	CQI7TrxVVC.getVar().push_vector(CQCo2jn7d4H);		
	local CQAQ1OXs2E = sq_GetObject(CQI7TrxVVC, 273, CQcqmQdZ);
	CQAQ1OXs2E = sq_GetCNRDObjectToSQRCharacter(CQAQ1OXs2E);		
	local CQdxiBsTv2e3 = "character/atpriest/_1crusader/holylight/ap_holylight.nut";
	
    if(CQAQ1OXs2E)
	{
		CQI7TrxVVC.setMapFollowParent(CQAQ1OXs2E);
		CQI7TrxVVC.setMapFollowType(1);
		if(CNSquirrelAppendage.sq_IsAppendAppendage(CQAQ1OXs2E, CQdxiBsTv2e3))
		{
			local CQtdRRm4O = CNSquirrelAppendage.sq_GetAppendage(CQAQ1OXs2E, CQdxiBsTv2e3);
			CQtdRRm4O.getVar("passiveobject").setInt(0, sq_GetUniqueId(CQI7TrxVVC));
		}
	}
	
    if(CQI7TrxVVC.isMyControlObject())
        CQI7TrxVVC.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYLIGHT, po_setCustomData_HolyLight);


function po_setState_HolyLight(CQBMDm1ajo, CQvHvJSmuMRo, CQDaV6rhX)
{
    switch(CQvHvJSmuMRo)
    {
    case 10:	
        local CQReWcTHmSx = "character/priest/effect/animation/atholylight/barrier/barrierstart.ani";
		local CQicVy2i = CQBMDm1ajo.getVar().GetAnimationMap("10", CQReWcTHmSx);
		CQBMDm1ajo.setCurrentAnimation(CQicVy2i);
        break;
    case 11:	
        local CQReWcTHmSx = "character/priest/effect/animation/atholylight/barrier/barrierloop.ani";
		local CQicVy2i = CQBMDm1ajo.getVar().GetAnimationMap("11", CQReWcTHmSx);
		CQBMDm1ajo.setCurrentAnimation(CQicVy2i);
        break;
    case 12:	
		destroyObjectByVar(CQBMDm1ajo, "HolyLight");
		CQBMDm1ajo.removeAllTimeEvent();
        local CQicVy2i = CQBMDm1ajo.getCustomAnimation(11);
        local CQjslWLtrz8 = CQBMDm1ajo.getVar().get_vector(0) / 100.0;
        CQicVy2i.setImageRateFromOriginal(CQjslWLtrz8, CQjslWLtrz8);
        CQicVy2i.setAutoLayerWorkAnimationAddSizeRate(CQjslWLtrz8);
        sq_SetAttackBoundingBoxSizeRate(CQicVy2i, CQjslWLtrz8, CQjslWLtrz8, CQjslWLtrz8);
        CQBMDm1ajo.setCurrentAnimation(CQicVy2i);
		
		local CQReWcTHmSx = "character/atpriest/_1crusader/holylight/ap_holylight.nut";
		local CQLYQ1bVg4jr = CQBMDm1ajo.getVar().get_vector(1);
		local CQlR4k9OP = sq_GetObject(CQBMDm1ajo, 273, CQLYQ1bVg4jr);
		CQlR4k9OP = sq_GetCNRDObjectToSQRCharacter(CQlR4k9OP);
		if(!CQlR4k9OP)  break;
		CNSquirrelAppendage.sq_RemoveAppendage(CQlR4k9OP, CQReWcTHmSx);
        break;
    }
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYLIGHT, po_setState_HolyLight);


function po_onEndCurrentAni_HolyLight(CQI3qwOx5Ev)
{
    local CQ7L3PQ7 = CQI3qwOx5Ev.getState();
    switch(CQ7L3PQ7)
    {
    case 10:
        if(CQI3qwOx5Ev.isMyControlObject())
            CQI3qwOx5Ev.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 12:
        if(CQI3qwOx5Ev.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQI3qwOx5Ev);
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYLIGHT, po_onEndCurrentAni_HolyLight);


function po_procAppend_HolyLight(CQrOpNhICn)
{
    local CQCPhgNwTo3G = CQrOpNhICn.getState();
    switch(CQCPhgNwTo3G)
    {
    case 10:
    case 11:
		local CQcyFqPTF = CQrOpNhICn.getVar().get_vector(1);
		local CQAnbIwK9vf = sq_GetObject(CQrOpNhICn, 273, CQcyFqPTF);
		CQAnbIwK9vf = sq_GetCNRDObjectToSQRCharacter(CQAnbIwK9vf);
		if(!CQAnbIwK9vf)
		{
			if(CQrOpNhICn.isMyControlObject())
				sq_SendDestroyPacketPassiveObject(CQrOpNhICn);
			return;
		}
		sq_SetCurrentPos(CQrOpNhICn, CQAnbIwK9vf.getXPos(), CQAnbIwK9vf.getYPos(), CQAnbIwK9vf.getZPos() + 60);
		
        break;
    }
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_HOLYLIGHT, po_procAppend_HolyLight);
