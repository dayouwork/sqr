
function checkExecutableSkill_GluttonyVomit(CQYwv3Obu4SV)
{
	if (!CQYwv3Obu4SV) return false;
	local CQSxBllMC = CQYwv3Obu4SV.sq_IsUseSkill(SKILL_GLUTTONYVOMIT);
	
	if (CQSxBllMC)
	{
		CQYwv3Obu4SV.sq_IsEnterSkillLastKeyUnits(SKILL_GLUTTONYVOMIT);
		CQYwv3Obu4SV.sq_IntVectClear();
		CQYwv3Obu4SV.sq_IntVectPush(IsOnDepravitySevenSins(CQYwv3Obu4SV) ? 1:0);
		CQYwv3Obu4SV.sq_AddSetStatePacket(STATE_GLUTTONYVOMIT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_GluttonyVomit(CQMdvW3SqEZ)
{
	if (!CQMdvW3SqEZ) return false;
	return true;
}

function onTimeEvent_GluttonyVomit(CQnMBSFtF2, CQGJW1td9n1b, CQhs8kzVa)
{
	if(!CQnMBSFtF2) return false;
	switch(CQGJW1td9n1b)
	{
	case 0:
		CQnMBSFtF2.resetHitObjectList();
		break;
	}
	return false;
}

function onEndCurrentAni_GluttonyVomit(CQprOw4W1M8)
{
	if(!CQprOw4W1M8) return;
	if(!CQprOw4W1M8.isMyControlObject()) return;
	local CQ3YzPpx = CQprOw4W1M8.getSkillSubState();
	switch(CQ3YzPpx)
	{
	case 2:
		if(!IsOnDepravitySevenSins(CQprOw4W1M8))
		{
			CQprOw4W1M8.sq_IntVectClear();
			CQprOw4W1M8.sq_IntVectPush(3);
			CQprOw4W1M8.sq_AddSetStatePacket(STATE_GLUTTONYVOMIT, STATE_PRIORITY_IGNORE_FORCE, true);
			break;
		}
		CQprOw4W1M8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 3:
		CQprOw4W1M8.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQprOw4W1M8.sq_IntVectClear();
		CQprOw4W1M8.sq_IntVectPush(CQ3YzPpx + 1);
		CQprOw4W1M8.sq_AddSetStatePacket(STATE_GLUTTONYVOMIT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onAttack_GluttonyVomit(CQqRZNb7LA, CQK2QgdIhBGa, CQT3LqXwA, CQsLQsaT6OV)
{
	if(!CQqRZNb7LA || CQsLQsaT6OV)	return false;
	if(!CQK2QgdIhBGa.isObjectType(17)) 	return false;
	if(CQqRZNb7LA.getSkillSubState() != 1) return false;
	
	local CQ6O4CUK = CQqRZNb7LA.sq_GetIntData(SKILL_GLUTTONYVOMIT, 2)*0.001*CQqRZNb7LA.getHpMax();		
	local CQetEfMEVz = "character/atpriest/_4temptress/gluttonyvomit/ap_gluttonyvomit.nut";
	local CQXbhnAmlso9 = CNSquirrelAppendage.sq_AppendAppendage(CQqRZNb7LA, CQqRZNb7LA, SKILL_GLUTTONYVOMIT, false, CQetEfMEVz, true);
	CQXbhnAmlso9.getAppendageInfo().setValidTime(100);
	local CQxhGEe2p = CQXbhnAmlso9.sq_GetCNChangeHp("GlutTonyVomitHp");
	if (!CQxhGEe2p)
		CQxhGEe2p = CQXbhnAmlso9.sq_AddCNChangeHp("GlutTonyVomitHp", CQqRZNb7LA, CQqRZNb7LA, 0, CQ6O4CUK.tofloat(), 100);
	
	return true;
}

function onProcCon_GluttonyVomit(CQP4nZkGdmA)
{
	if(!CQP4nZkGdmA) return;
	local CQ9ZM81i = CQP4nZkGdmA.getSkillSubState();
	
	local CQtPbvSgJ2 = sq_GetSkillLevel(CQP4nZkGdmA, SKILL_GLUTTONYVOMIT);
	switch(CQ9ZM81i)
	{
	case 1:
		local CQBuNoYNvnUU = CQP4nZkGdmA.isDownSkillLastKey();
		local CQYUyJ7uO = CQP4nZkGdmA.getVar("GluttonyVomitInfo").get_vector(0);	
		local CQSkd6KvjM = CQP4nZkGdmA.getVar("GluttonyVomitInfo").get_vector(1);	
		local CQM6Axo9u = CQP4nZkGdmA.sq_GetStateTimer() - 80;
		if((CQM6Axo9u > CQSkd6KvjM && !CQBuNoYNvnUU) || CQM6Axo9u > CQYUyJ7uO)
		{
			CQP4nZkGdmA.sq_IntVectClear();
			CQP4nZkGdmA.sq_IntVectPush(2);
			CQP4nZkGdmA.sq_AddSetStatePacket(STATE_GLUTTONYVOMIT, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		return true;
	}
}


function po_setCustomData_GluttonyVomit(CQnCxyvAXAa, CQGSXG8W)
{
    local CQhie3IzDc = sq_GetCustomAttackInfo(CQnCxyvAXAa, 104);
    sq_SetCurrentAttackBonusRate(CQhie3IzDc, CQGSXG8W.readDword());
    sq_SetCurrentAttackInfo(CQnCxyvAXAa, CQhie3IzDc);

	local CQpmXlqX8OYm = CQnCxyvAXAa.getCustomAnimation(154);
	local CQ3TeWgIE = CQGSXG8W.readDword() / 100.0;
	CQpmXlqX8OYm.setImageRateFromOriginal(CQ3TeWgIE, CQ3TeWgIE);
	CQpmXlqX8OYm.setAutoLayerWorkAnimationAddSizeRate(CQ3TeWgIE);
	sq_SetAttackBoundingBoxSizeRate(CQpmXlqX8OYm, CQ3TeWgIE, CQ3TeWgIE, CQ3TeWgIE);
	CQnCxyvAXAa.setCurrentAnimation(CQpmXlqX8OYm);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GLUTTONYVOMIT, po_setCustomData_GluttonyVomit);


function po_onEndCurrentAni_GluttonyVomit(CQql5SBQMwQ)
{
    if(CQql5SBQMwQ.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQql5SBQMwQ);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_GLUTTONYVOMIT, po_onEndCurrentAni_GluttonyVomit);
