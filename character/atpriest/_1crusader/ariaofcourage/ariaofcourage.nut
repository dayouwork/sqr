
function checkExecutableSkill_AriaOfCourage(CQoDNyOCo3N)
{
	if (!CQoDNyOCo3N) return false;
	local CQ2oyFQI = CQoDNyOCo3N.sq_IsUseSkill(SKILL_ARIAOFCOURAGE);
	
	if (CQ2oyFQI)
	{
		CQoDNyOCo3N.sq_IntVectClear();
		CQoDNyOCo3N.sq_IntVectPush(0);
		CQoDNyOCo3N.sq_AddSetStatePacket(STATE_ARIAOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AriaOfCourage(CQmqd3hzwp)
{
	if (!CQmqd3hzwp) return false;
	return true;
}

function onTimeEvent_AriaOfCourage(CQalylN6H, CQ589rPIYbh, CQwBPSzQ)
{
	if(!CQalylN6H) return false;
	switch(CQ589rPIYbh)
	{
	case 0:
	case 1:
		local CQZFx14k3N = CQalylN6H.sq_GetIntData(SKILL_ARIAOFCOURAGE, 5);	
		local CQzpXjGKyYXz = CQalylN6H.getVar("AriaOfCourageFre").getInt(0);		
		local CQOQewupX = CQalylN6H.getVar("AriaOfCourageCount").getInt(0);		
		CQalylN6H.getVar("AriaOfCourageCount").setInt(0, CQOQewupX - 1);
		if(CQOQewupX > 2)
			CQalylN6H.setTimeEvent(CQ589rPIYbh == 0 ? 1:0, CQzpXjGKyYXz, 1, false);
		else
		{
			if(CQalylN6H.isMyControlObject())
			{
				CQalylN6H.sq_IntVectClear();
				CQalylN6H.sq_IntVectPush(2);
				CQalylN6H.sq_AddSetStatePacket(STATE_ARIAOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
			}
		}
		if(sq_GetSkillLevel(CQalylN6H, SKILL_ARIA) > 0)
		{
			local CQ8z5OcUj72 = sq_GetSkill(CQalylN6H, SKILL_ARIA);
			if(CQ8z5OcUj72 && CQ8z5OcUj72.isSealFunction())
				CQalylN6H.setEnableAttackBox(false);
			else
				CQalylN6H.setEnableAttackBox(true);
		}
		CQalylN6H.resetHitObjectList();
		break;
	}
	return false;
}

function onEndCurrentAni_AriaOfCourage(CQW9aB62)
{
	if(!CQW9aB62) return;
	if(!CQW9aB62.isMyControlObject()) return;
	local CQVd5gaF7I = CQW9aB62.getSkillSubState();
	switch(CQVd5gaF7I)
	{
	case 2:
		CQW9aB62.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQW9aB62.sq_IntVectClear();
		CQW9aB62.sq_IntVectPush(1);
		CQW9aB62.sq_AddSetStatePacket(STATE_ARIAOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_AriaOfCourage(CQYMamUup5Ou)	
{
    if(!CQYMamUup5Ou) return;

    if(CQYMamUup5Ou.getSkillSubState() < 2)
    {
        CQYMamUup5Ou.setSkillCommandEnable(SKILL_ARIAOFCOURAGE, true);
        local CQSJjsfRN = CQYMamUup5Ou.sq_IsEnterSkill(SKILL_ARIAOFCOURAGE);
        sq_SetKeyxEnable(CQYMamUup5Ou, E_ATTACK_COMMAND, true);

        if(CQSJjsfRN != -1 || sq_IsEnterCommand(CQYMamUup5Ou, E_ATTACK_COMMAND))
        {
            if(IsInterval(CQYMamUup5Ou, 50))
            {
				local CQfsHCCNxaH = CQYMamUup5Ou.getVar("AriaOfCourageFre").getInt(0);		
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(CQfsHCCNxaH > 80 ? CQfsHCCNxaH - 20 : CQfsHCCNxaH);
				sq_SendChangeSkillEffectPacket(CQYMamUup5Ou, SKILL_ARIAOFCOURAGE);
            }
        }
    }
	
	if(CQYMamUup5Ou.getSkillSubState() == 1)
	{
    	local CQurUdsA = CQYMamUup5Ou.getVar("AriaOfCourageCount").getInt(0);		
    	
        
        sq_SetKeyxEnable(CQYMamUup5Ou, E_JUMP_COMMAND, true);
        if(sq_IsEnterCommand(CQYMamUup5Ou, E_JUMP_COMMAND) || CQurUdsA < 1 || CQYMamUup5Ou.sq_GetIntData(SKILL_ARIAOFCOURAGE, 13) != 0)
		{
			
			CQYMamUup5Ou.sq_IntVectClear();
			CQYMamUup5Ou.sq_IntVectPush(2);
			CQYMamUup5Ou.sq_AddSetStatePacket(STATE_ARIAOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	
	}
	if(CQYMamUup5Ou.getSkillSubState() != 1) return;
	
	if(onProcUse_ATPriest(CQYMamUup5Ou, SKILL_HOLYLIGHT))	
	{
		local CQMY1nmYRU = 0;
		for(local CQnRiE19Wor4 = 0; CQnRiE19Wor4 < CQYMamUup5Ou.getMyPassiveObjectCount(24382); CQnRiE19Wor4++)
		{
			local CQG2fLDP4 = CQYMamUup5Ou.getMyPassiveObject(24382, CQnRiE19Wor4);
			if(!CQG2fLDP4) continue;
			if(CQG2fLDP4.getVar("skill").get_vector(0) == SKILL_HOLYLIGHT && CQG2fLDP4.getState() < 12)
			{
				CQG2fLDP4.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
				CQMY1nmYRU++;
			}
		}
		if(CQMY1nmYRU < 1 && CQYMamUup5Ou.sq_IsUseSkill(SKILL_HOLYLIGHT))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQYMamUup5Ou, SKILL_HOLYLIGHT);
		}
	}
	if(onProcUse_ATPriest(CQYMamUup5Ou, SKILL_EDIFICATION))	
	{
		if(CQYMamUup5Ou.sq_IsUseSkill(SKILL_EDIFICATION))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQYMamUup5Ou, SKILL_EDIFICATION);
		}
	}
	if(onProcUse_ATPriest(CQYMamUup5Ou, SKILL_PROTECTIONOFURIEL))	
	{
		if(CQYMamUup5Ou.sq_IsUseSkill(SKILL_PROTECTIONOFURIEL))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQYMamUup5Ou, SKILL_PROTECTIONOFURIEL);
		}
	}
	if(onProcUse_ATPriest(CQYMamUup5Ou, SKILL_BLESSOFANGEL))	
	{
		if(removeSkill_BlessOfAngel(CQYMamUup5Ou))
		{
			if(CQYMamUup5Ou.sq_IsUseSkill(SKILL_BLESSOFANGEL))
			{
				sq_BinaryStartWrite();
				sq_SendChangeSkillEffectPacket(CQYMamUup5Ou, SKILL_BLESSOFANGEL);
			}
		}
	}
	if(onProcUse_ATPriest(CQYMamUup5Ou, SKILL_CRUXOFSHAPIEL))	
		onKeyFrameFlag_CruxOfShapiel(CQYMamUup5Ou, 410);
}

function onChangeSkillEffect_AriaOfCourage(CQhKu8Wrnbp, CQpIfYlz, CQ3WSi3ZkB)
{
	if(!CQhKu8Wrnbp) return;
	if(CQpIfYlz != SKILL_ARIAOFCOURAGE) return;
	local CQqvYJFsiYxY = CQ3WSi3ZkB.readDword();
	CQhKu8Wrnbp.getVar("AriaOfCourageFre").setInt(0, CQqvYJFsiYxY);		
}

function onKeyFrameFlag_AriaOfCourage(CQsgC5vQ8PL, CQ63rx84)
{
	if (!CQsgC5vQ8PL) return false;
	local CQeL7yLJGz = sq_GetSkillLevel(CQsgC5vQ8PL, SKILL_ARIAOFCOURAGE);
	switch(CQ63rx84)
	{
	case 403:	
		sq_AddDrawOnlyAniFromParent(CQsgC5vQ8PL, "character/priest/effect/animation/atariaofcourage/ora/orastartfront_1.ani", 0 , 1,0);
		sq_AddDrawOnlyAniFromParent(CQsgC5vQ8PL, "character/priest/effect/animation/atariaofcourage/ora/orastartback_1.ani", 0 , -1,0);
		CQsgC5vQ8PL.sq_PlaySound("ARIACOURAGE");
		return true;
	case 401:
		
		return true;
	}
	return true;
}

function onAttack_AriaOfCourage(CQXOIFppcIyD, CQxt63bjs, CQPnsld12qs, CQ8UTrPF)
{
	if(!CQXOIFppcIyD || CQ8UTrPF) return;
	local CQWkKSwnZ = sq_GetCenterXPos(CQPnsld12qs);
	local CQV6qMjfUUv = CQxt63bjs.getYPos();
	local CQYC2jMB = sq_GetCenterZPos(CQPnsld12qs);
	createPaticleMap(CQXOIFppcIyD, "character/priest/effect/animation/atariaofcourage/buffexplosion/ariaofcourage.ptl", CQWkKSwnZ, CQV6qMjfUUv, CQYC2jMB);
	
	if(sq_getJob(CQXOIFppcIyD) == 9)
	{
		local CQSSowAy61 = sq_GetCurrentAttackInfo(CQXOIFppcIyD);
		sq_SetAttackInfoHitDelayRateDamager(CQSSowAy61, 1.0)
	}
}



function po_setCustomData_AriaOfCourage(CQfigOecob4G, CQumoB5VB)
{
	local CQMTggHPz9f = sq_GetCustomAttackInfo(CQfigOecob4G, 122);
	sq_SetCurrentAttackPower(CQMTggHPz9f, CQumoB5VB.readDword());
	sq_SetCurrentAttackInfo(CQfigOecob4G, CQMTggHPz9f);
	
	CQfigOecob4G.getVar().push_vector(CQumoB5VB.readDword());	
	CQfigOecob4G.getVar().push_vector(CQumoB5VB.readDword());	
	CQfigOecob4G.getVar().push_vector(CQumoB5VB.readDword());	
	CQfigOecob4G.getVar().push_vector(CQumoB5VB.readDword());	
	CQfigOecob4G.getVar().push_vector(CQumoB5VB.readDword());	
	sq_ChangeDrawLayer(CQfigOecob4G, 2);
	if(CQfigOecob4G.isMyControlObject())
		CQfigOecob4G.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ARIAOFCOURAGE, po_setCustomData_AriaOfCourage);


function po_onEndCurrentAni_AriaOfCourage(CQn7Dmue)
{
	if(CQn7Dmue.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQn7Dmue);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ARIAOFCOURAGE,po_onEndCurrentAni_AriaOfCourage);


function po_onTimeEvent_AriaOfCourage(CQWEsXQe, CQ5jGwnLnon, CQpotdKs3)
{
	if(!CQWEsXQe) return false;
	switch(CQ5jGwnLnon)
	{
	case 0:
		if(CQpotdKs3 >= CQWEsXQe.getVar().get_vector(4))	
		{
			if(CQWEsXQe.isMyControlObject())
				CQWEsXQe.addSetStatePacket(CQWEsXQe.getState() + 1, null, STATE_PRIORITY_AUTO, false, "");
			return true;
		}
		CQWEsXQe.resetHitObjectList();
		break;
	}
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ARIAOFCOURAGE,po_onTimeEvent_AriaOfCourage);


function po_onAttack_AriaOfCourage(CQ3q9nmTbIN, CQTzOpR4, CQs98LVJkq7W, CQ6NO8Imu)
{
	local CQeGzYqh73h = CQ3q9nmTbIN.getState();
	local CQXELig1 = sq_GetCenterXPos(CQs98LVJkq7W);
	local CQxaQJDiFF = CQTzOpR4.getYPos();
	local CQPe45tbxMX1 = sq_GetCenterZPos(CQs98LVJkq7W);
	createPaticleMap(CQ3q9nmTbIN, "character/priest/effect/animation/atariaofcourage/buffexplosion/ariaofcourage.ptl", CQXELig1, CQxaQJDiFF, CQPe45tbxMX1);
	
	return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_ARIAOFCOURAGE,po_onAttack_AriaOfCourage);
