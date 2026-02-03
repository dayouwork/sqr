
function checkExecutableSkill_ThunderOfCleans(CQtWioQVuA3q)
{
	if (!CQtWioQVuA3q) return false;
	local CQBtRK3tC = CQtWioQVuA3q.sq_IsUseSkill(SKILL_THUNDEROFCLEANS);
	
	if (CQBtRK3tC)
	{
		CQtWioQVuA3q.sq_IntVectClear();
		CQtWioQVuA3q.sq_IntVectPush(0);
		CQtWioQVuA3q.sq_AddSetStatePacket(STATE_THUNDEROFCLEANS, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ThunderOfCleans(CQYbD6Fcqx)
{
	if (!CQYbD6Fcqx) return false;
	return true;
}

function onSetState_ThunderOfCleans(CQShvctCFIP2, CQf4BuzO9, CQuZYG4ealJ, CQMPV4G7)
{
	if(!CQShvctCFIP2) return;
	local CQnyWzbLY3 = CQShvctCFIP2.sq_GetVectorData(CQuZYG4ealJ, 0);
	CQShvctCFIP2.setSkillSubState(CQnyWzbLY3);
	local CQGn8W9aLmWz = sq_GetSkillLevel(CQShvctCFIP2, SKILL_THUNDEROFCLEANS);

	switch(CQnyWzbLY3)
	{
	case 0:
		CQShvctCFIP2.getVar("BlessOfAngelSkill").setBool(SKILL_THUNDEROFCLEANS , false);	
		CQShvctCFIP2.getVar("ZealOfFaithSkills").setBool(SKILL_THUNDEROFCLEANS , false);	
		CQShvctCFIP2.sq_StopMove();
		CQShvctCFIP2.sq_SetCurrentAnimation(ANI_6_ATTHUNDEROFCLEANS_CASTING_BODY);
		
        local CQhjIDZTh  = sq_GetCastTime(CQShvctCFIP2, SKILL_THUNDEROFCLEANS, CQGn8W9aLmWz);
        local CQp5l2a3P1a = sq_GetCurrentAnimation(CQShvctCFIP2);
        local CQ3XLkUH = CQp5l2a3P1a.getDelaySum(false);
        local CQqAQefmUD = CQ3XLkUH.tofloat() / CQhjIDZTh.tofloat();
        sq_StartDrawCastGauge(CQShvctCFIP2, CQ3XLkUH, true);
        CQShvctCFIP2.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQqAQefmUD, CQqAQefmUD);
		
		break;
	case 1:
		CQShvctCFIP2.sq_SetCurrentAnimation(ANI_6_ATTHUNDEROFCLEANS_START_BODY);
		CQShvctCFIP2.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		
		if(CQShvctCFIP2.isMyControlObject())
		{
			local CQKuLPAgVNcD = CQShvctCFIP2.sq_GetPowerWithPassive(SKILL_THUNDEROFCLEANS, STATE_SPEAROFVICTORY, 3,-1, 1.0);
			local CQTmqNeMl = CQShvctCFIP2.sq_GetPowerWithPassive(SKILL_THUNDEROFCLEANS, STATE_SPEAROFVICTORY, 0,-1, 1.0);
			local CQsT3hkipPQ = CQShvctCFIP2.sq_GetIntData(SKILL_THUNDEROFCLEANS, 15);				
			local CQ67pp1b = sq_GetLevelData(CQShvctCFIP2,SKILL_THUNDEROFCLEANS, 1, CQGn8W9aLmWz);	
			local CQeVhLSdex = sq_GetLevelData(CQShvctCFIP2,SKILL_THUNDEROFCLEANS, 2, CQGn8W9aLmWz);	
			local CQPBG8rSJ = CQShvctCFIP2.sq_GetIntData(SKILL_THUNDEROFCLEANS, 2);					
			local CQ9FbY6tv6O = CQShvctCFIP2.sq_GetIntData(SKILL_THUNDEROFCLEANS, 8);					
			
			CQShvctCFIP2.sq_StartWrite();
			CQShvctCFIP2.sq_WriteDword(SKILL_THUNDEROFCLEANS);
			CQShvctCFIP2.sq_WriteDword(0);
			CQShvctCFIP2.sq_WriteDword(CQKuLPAgVNcD);
			CQShvctCFIP2.sq_WriteDword(CQTmqNeMl);
			CQShvctCFIP2.sq_WriteDword(CQsT3hkipPQ);
			CQShvctCFIP2.sq_WriteDword(CQ67pp1b);
			CQShvctCFIP2.sq_WriteDword(CQeVhLSdex);
			CQShvctCFIP2.sq_WriteDword(CQPBG8rSJ);
			CQShvctCFIP2.sq_WriteDword(CQ9FbY6tv6O);
			CQShvctCFIP2.sq_WriteDword(CQShvctCFIP2.sq_GetIntData(SKILL_THUNDEROFCLEANS, 17));		
			CQShvctCFIP2.sq_WriteDword(CQShvctCFIP2.sq_GetIntData(SKILL_THUNDEROFCLEANS, 3));		
			CQShvctCFIP2.sq_SendCreatePassiveObjectPacket(24382, 0, 300, 0, 0);
		}
		break;
	}
	
}

function onEndState_ThunderOfCleans(CQtpNiK9, CQBQbHoCja)
{
	if(!CQtpNiK9) return;
	sq_EndDrawCastGauge(CQtpNiK9);
}

function onEndCurrentAni_ThunderOfCleans(CQvzN5vOy3be)
{
	if(!CQvzN5vOy3be) return;
	if(!CQvzN5vOy3be.isMyControlObject()) return;
	local CQD9yx8zX = CQvzN5vOy3be.getSkillSubState();
	switch(CQD9yx8zX)
	{
	case 1:
		CQvzN5vOy3be.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQvzN5vOy3be.sq_IntVectClear();
		CQvzN5vOy3be.sq_IntVectPush(CQD9yx8zX + 1);
		CQvzN5vOy3be.sq_AddSetStatePacket(STATE_THUNDEROFCLEANS, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function po_onTimeEvent_ThunderOfCleans(CQRN9tL6mGr, CQiGPFqL, CQ1Ex3gQ8b)
{
    switch(CQiGPFqL)
    {
    case 0:
		local CQUwXTBkEDRD = CQRN9tL6mGr.getVar().get_vector(6);
		local CQHxwrO3M = 80;
        if(CQRN9tL6mGr.isMyControlObject())
        {
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(SKILL_THUNDEROFCLEANS);
            sq_BinaryWriteDword(1);
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(0));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(7));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(3));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(4));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(5));	
            sq_SendCreatePassiveObjectPacketPos(CQRN9tL6mGr, 24382, 0, CQRN9tL6mGr.getXPos() + (CQ1Ex3gQ8b%2 == 0 ? CQHxwrO3M:-CQHxwrO3M), CQRN9tL6mGr.getYPos(), 0);
        }
		if(CQUwXTBkEDRD == CQ1Ex3gQ8b && CQRN9tL6mGr.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQRN9tL6mGr);
        break;
    case 1:
        if(CQRN9tL6mGr.isMyControlObject())
        {
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(SKILL_THUNDEROFCLEANS);
            sq_BinaryWriteDword(2);
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(1));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(2));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(3));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(4));	
            sq_BinaryWriteDword(CQRN9tL6mGr.getVar().get_vector(5));	
            sq_SendCreatePassiveObjectPacketPos(CQRN9tL6mGr, 24382, 0, CQRN9tL6mGr.getXPos(), CQRN9tL6mGr.getYPos(), 0);
			if(CQRN9tL6mGr.isMyControlObject())
				sq_SendDestroyPacketPassiveObject(CQRN9tL6mGr);
        }
        break;
    case 2:
        if(CQRN9tL6mGr.isMyControlObject())
        {
            local CQjfZSQEcYx = CQRN9tL6mGr.getTopCharacter();
			if(CQjfZSQEcYx && CQjfZSQEcYx.getState() == STATE_THUNDEROFCLEANS)
				CQjfZSQEcYx.addSetStatePacket(0, null, STATE_PRIORITY_AUTO, false, "");
        }
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_THUNDEROFCLEANS, po_onTimeEvent_ThunderOfCleans);


function po_onEndCurrentAni_ThunderOfCleans(CQE1wMjU)
{
    if(CQE1wMjU.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQE1wMjU);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_THUNDEROFCLEANS, po_onEndCurrentAni_ThunderOfCleans);


