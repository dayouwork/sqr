
function checkExecutableSkill_PrayForOracle(CQyb9R7YQ)
{
	if (!CQyb9R7YQ) return false;
	local CQNntUKBGIH = CQyb9R7YQ.sq_IsUseSkill(SKILL_PRAYFORORACLE);
	
	if (CQNntUKBGIH)
	{
		CreateBuffCutin_ATPriest(CQyb9R7YQ,"etc/ultimateskillani/atpriest_miko_buff_neo.ani");
		CQyb9R7YQ.sq_IntVectClear();
		CQyb9R7YQ.sq_IntVectPush(0);
		CQyb9R7YQ.sq_AddSetStatePacket(STATE_PRAYFORORACLE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PrayForOracle(CQbj9aoA)
{
	if (!CQbj9aoA) return false;
	return true;
}

function onSetState_PrayForOracle(CQF5PXbraQ, CQgCz9981arV, CQoSZbOXW, CQ2iwoQsLUp)
{
	if(!CQF5PXbraQ) return;
	local CQmm5Khl = CQF5PXbraQ.sq_GetVectorData(CQoSZbOXW, 0);
	CQF5PXbraQ.setSkillSubState(CQmm5Khl);
	local CQJTa7N5A1 = sq_GetSkillLevel(CQF5PXbraQ, SKILL_PRAYFORORACLE);

	switch(CQmm5Khl)
	{
	case 0:
		CQF5PXbraQ.sq_StopMove();
		CQF5PXbraQ.sq_SetCurrentAnimation(ANI_6_PRAYFORORACLE_CAST);
		break;
	case 1:
		CQF5PXbraQ.sq_SetCurrentAnimation(ANI_6_PRAYFORORACLE_SHOOT);
		
		if(CQF5PXbraQ.isMyControlObject())
		{
			local CQk74cPK6bxj = CQF5PXbraQ.sq_GetLevelData(SKILL_PRAYFORORACLE, 0, CQJTa7N5A1);	
			local CQaVEuwqo = CQF5PXbraQ.sq_GetLevelData(SKILL_PRAYFORORACLE, 1, CQJTa7N5A1);		
			local CQ5DjH4jBdm = CQF5PXbraQ.sq_GetLevelData(SKILL_PRAYFORORACLE, 4, CQJTa7N5A1);		
			local CQzoH4GJzY = CQF5PXbraQ.sq_GetLevelData(SKILL_PRAYFORORACLE, 0, CQJTa7N5A1);	
			local CQOqUzuoHPyJ = CQF5PXbraQ.sq_GetIntData(SKILL_PRAYFORORACLE, 0);						
			
			CQF5PXbraQ.sq_StartWrite();
			CQF5PXbraQ.sq_WriteDword(SKILL_PRAYFORORACLE);
			CQF5PXbraQ.sq_WriteDword(CQk74cPK6bxj);
			CQF5PXbraQ.sq_WriteDword(CQaVEuwqo);
			CQF5PXbraQ.sq_WriteDword(CQ5DjH4jBdm);
			CQF5PXbraQ.sq_WriteDword(CQzoH4GJzY);
			CQF5PXbraQ.sq_WriteDword(CQOqUzuoHPyJ);
			CQF5PXbraQ.sq_SendCreatePassiveObjectPacket(24382, 0, 110, 0, 0);
		}
		break;
	case 2:
		CQF5PXbraQ.sq_SetCurrentAnimation(13);
		break;
	}
	CQF5PXbraQ.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PrayForOracle(CQ8lMWcnd)
{
	if(!CQ8lMWcnd) return;
	if(!CQ8lMWcnd.isMyControlObject()) return;
	local CQW8uD61ees = CQ8lMWcnd.getSkillSubState();
	switch(CQW8uD61ees)
	{
	case 1:
		CQ8lMWcnd.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ8lMWcnd.sq_IntVectClear();
		CQ8lMWcnd.sq_IntVectPush(CQW8uD61ees + 1);
		CQ8lMWcnd.sq_AddSetStatePacket(STATE_PRAYFORORACLE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setCustomData_PrayForOracle(CQVBf2JD, CQYFukUyv5)
{
    CQVBf2JD.getVar().push_vector(CQYFukUyv5.readDword());	
    CQVBf2JD.getVar().push_vector(CQYFukUyv5.readDword());	
    CQVBf2JD.getVar().push_vector(CQYFukUyv5.readDword());	
    CQVBf2JD.getVar().push_vector(CQYFukUyv5.readDword());	
    CQVBf2JD.getVar().push_vector(CQYFukUyv5.readDword());	
	
    if(CQVBf2JD.isMyControlObject())
		CQVBf2JD.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRAYFORORACLE, po_setCustomData_PrayForOracle);


function po_procAppend_PrayForOracle(CQSEdeffOqv9)
{
	local CQfaAACBj = CQSEdeffOqv9.getVar("bottom").get_obj_vector(0);
	if(!CQfaAACBj) return;
	local CQuecNsPu3w = CQfaAACBj.getCurrentAnimation();
	if(!CQuecNsPu3w.isLoop() && sq_IsEnd(CQuecNsPu3w))
	{
		local CQfaAACBj = sq_CreateDrawOnlyObject(CQSEdeffOqv9, "passiveobject/changqing_751675335_new/atpriest/animation/atprayfororacle/prayfororacle_loopcircle_1.ani", 2, true);
        sq_moveWithParent(CQSEdeffOqv9, CQfaAACBj);
		destroyObjectByVar(CQSEdeffOqv9, "bottom");
		CQSEdeffOqv9.getVar("bottom").push_obj_vector(CQfaAACBj);
	}
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRAYFORORACLE,po_procAppend_PrayForOracle);


function po_onTimeEvent_PrayForOracle(CQnfrQR8qF, CQG16IDZFRfU, CQhJsVWex)
{
    switch(CQG16IDZFRfU)
    {
    case 0:
        if(CQnfrQR8qF.isMyControlObject())
            CQnfrQR8qF.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRAYFORORACLE, po_onTimeEvent_PrayForOracle);


function po_onEndCurrentAni_PrayForOracle(CQps6fllaSz)
{
    local CQ3rsU3L = CQps6fllaSz.getState();
    switch(CQ3rsU3L)
    {
    case 12:
        if(CQps6fllaSz.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQps6fllaSz);
        break;
    default:
        if(CQps6fllaSz.isMyControlObject())
            CQps6fllaSz.addSetStatePacket(CQ3rsU3L + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRAYFORORACLE, po_onEndCurrentAni_PrayForOracle);
