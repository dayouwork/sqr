
function checkExecutableSkill_AriaOfRegeneration(CQn5uDLbkXH)
{
	if (!CQn5uDLbkXH) return false;
	local CQGCd1pM = CQn5uDLbkXH.sq_IsUseSkill(SKILL_ARIAOFREGENERATION);
	
	if (CQGCd1pM)
	{
		CQn5uDLbkXH.sq_IntVectClear();
		CQn5uDLbkXH.sq_IntVectPush(0);
		CQn5uDLbkXH.sq_AddSetStatePacket(STATE_ARIAOFREGENERATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AriaOfRegeneration(CQhSykbD7s)
{
	if (!CQhSykbD7s) return false;
	return true;
}

function onTimeEvent_AriaOfRegeneration(CQpideNtqLrZ, CQ3mAPPdN, CQqTcNwVxpp)
{
	if(!CQpideNtqLrZ) return false;
	switch(CQ3mAPPdN)
	{
	case 0:
		if(!CQpideNtqLrZ.isMyControlObject()) break;
		CQpideNtqLrZ.sq_IntVectClear();
		CQpideNtqLrZ.sq_IntVectPush(2);
		CQpideNtqLrZ.sq_AddSetStatePacket(STATE_ARIAOFREGENERATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 1:
		if(!CQpideNtqLrZ.isMyControlObject()) break;
		CQpideNtqLrZ.sq_IntVectClear();
		CQpideNtqLrZ.sq_IntVectPush(1);
		CQpideNtqLrZ.sq_AddSetStatePacket(STATE_ARIAOFREGENERATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
	return false;
}

function onEndCurrentAni_AriaOfRegeneration(CQK7XgjO)
{
	if(!CQK7XgjO) return;
	if(!CQK7XgjO.isMyControlObject()) return;
	local CQTVeqMxRh = CQK7XgjO.getSkillSubState();
	switch(CQTVeqMxRh)
	{
	case 2:
		CQK7XgjO.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQK7XgjO.sq_IntVectClear();
		CQK7XgjO.sq_IntVectPush(1);
		CQK7XgjO.sq_AddSetStatePacket(STATE_ARIAOFREGENERATION, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_AriaOfRegeneration(CQsD6IA7Wixf, CQ6osCxZ4, CQeq5f5wnvm)
{
	if(!CQsD6IA7Wixf) return;
	if(CQ6osCxZ4 != SKILL_ARIAOFREGENERATION) return;
	local CQXlaUHT = CQeq5f5wnvm.readDword();
	
}

function onKeyFrameFlag_AriaOfRegeneration(CQx8kEuLTV, CQPBJZYEix8E)
{
	if (!CQx8kEuLTV) return false;
	local CQ9Fm97m8 = sq_GetSkillLevel(CQx8kEuLTV, SKILL_ARIAOFREGENERATION);
	switch(CQPBJZYEix8E)
	{
	case 403:
        CQx8kEuLTV.sq_PlaySound("R_PW_ARIAREGENERATION");
		return true;
	case 409:
		return true;
	}
	return true;
}

function onProcCon_AriaOfRegeneration(CQtE1vs3QXj)	
{
	if(!CQtE1vs3QXj) return;
	local CQBwiomG = CQtE1vs3QXj.getSkillSubState();
	if(CQBwiomG == 1)
	{
		sq_SetKeyxEnable(CQtE1vs3QXj, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQtE1vs3QXj, E_JUMP_COMMAND))
		{
			
			CQtE1vs3QXj.sq_IntVectClear();
			CQtE1vs3QXj.sq_IntVectPush(2);
			CQtE1vs3QXj.sq_AddSetStatePacket(STATE_ARIAOFREGENERATION, STATE_PRIORITY_IGNORE_FORCE, true);
		}
	}
	
	if(CQtE1vs3QXj.getSkillSubState() != 1) return;
	
	if(onProcUse_ATPriest(CQtE1vs3QXj, SKILL_HOLYLIGHT))	
	{
		local CQReRJRica = 0;
		for(local CQici6Vgs = 0; CQici6Vgs < CQtE1vs3QXj.getMyPassiveObjectCount(24382); CQici6Vgs++)
		{
			local CQoQBDpmRd = CQtE1vs3QXj.getMyPassiveObject(24382, CQici6Vgs);
			if(!CQoQBDpmRd) continue;
			if(CQoQBDpmRd.getVar("skill").get_vector(0) == SKILL_HOLYLIGHT && CQoQBDpmRd.getState() < 12)
			{
				CQoQBDpmRd.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
				CQReRJRica++;
			}
		}
		if(CQReRJRica < 1 && CQtE1vs3QXj.sq_IsUseSkill(SKILL_HOLYLIGHT))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQtE1vs3QXj, SKILL_HOLYLIGHT);
		}
	}
	if(onProcUse_ATPriest(CQtE1vs3QXj, SKILL_EDIFICATION))	
	{
		if(CQtE1vs3QXj.sq_IsUseSkill(SKILL_EDIFICATION))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQtE1vs3QXj, SKILL_EDIFICATION);
		}
	}
	if(onProcUse_ATPriest(CQtE1vs3QXj, SKILL_PROTECTIONOFURIEL))	
	{
		if(CQtE1vs3QXj.sq_IsUseSkill(SKILL_PROTECTIONOFURIEL))
		{
			sq_BinaryStartWrite();
			sq_SendChangeSkillEffectPacket(CQtE1vs3QXj, SKILL_PROTECTIONOFURIEL);
		}
	}
	if(onProcUse_ATPriest(CQtE1vs3QXj, SKILL_BLESSOFANGEL))	
	{
		local CQJgsvyDj = CQtE1vs3QXj.sq_GetSkillLoad(SKILL_BLESSOFANGEL);
		if(CQJgsvyDj)
		{
			local CQ794S6fa6sE = CQJgsvyDj.getRemainLoadNumber();
			local CQbh6wwd = 100 + CQtE1vs3QXj.sq_GetIntData(SKILL_BLESSOFANGEL, 0)*CQ794S6fa6sE;		
			for(local CQici6Vgs = 0; CQici6Vgs < CQtE1vs3QXj.getMyPassiveObjectCount(24382); CQici6Vgs++)
			{
				local CQoQBDpmRd = CQtE1vs3QXj.getMyPassiveObject(24382, CQici6Vgs);
				if(!CQoQBDpmRd) continue;
				if(CQoQBDpmRd.getVar("skill").get_vector(0) == SKILL_BLESSOFANGEL && CQoQBDpmRd.getState() < 12)
				{
					local CQSTGE6rKfu1 = sq_GetGlobalIntVector();
					sq_IntVectorClear(CQSTGE6rKfu1);
					sq_IntVectorPush(CQSTGE6rKfu1, CQbh6wwd);
					CQoQBDpmRd.addSetStatePacket(12, CQSTGE6rKfu1, STATE_PRIORITY_AUTO, false, "");
				}
			}
			CQtE1vs3QXj.sq_RemoveSkillLoad(SKILL_BLESSOFANGEL);
		}
		else
		{
			if(CQtE1vs3QXj.sq_IsUseSkill(SKILL_BLESSOFANGEL))
			{
				sq_BinaryStartWrite();
				sq_SendChangeSkillEffectPacket(CQtE1vs3QXj, SKILL_BLESSOFANGEL);
			}
		}
	}
	if(onProcUse_ATPriest(CQtE1vs3QXj, SKILL_CRUXOFSHAPIEL))	
		onKeyFrameFlag_CruxOfShapiel(CQtE1vs3QXj, 410);
}

function onAttack_AriaOfRegeneration(CQf7nZJ8g, CQuVM8iZPAI, CQMDuvYe, CQnofo7lUr)
{
	CQuVM8iZPAI = sq_GetCNRDObjectToActiveObject(CQuVM8iZPAI);
    if(!CQf7nZJ8g || CQnofo7lUr || !CQuVM8iZPAI)	return false;
    if(!CQuVM8iZPAI.isObjectType(273)) 	return false;
	
    local CQGQyJK4VObw = CQf7nZJ8g.sq_GetIntData(SKILL_ARIAOFREGENERATION, 8);		
	local CQgzd6maT = sq_GetSkillLevel(CQf7nZJ8g, SKILL_ARIAOFREGENERATION);
    local CQo9AcRqow = CQf7nZJ8g.sq_GetLevelData(SKILL_ARIAOFREGENERATION, 0, CQgzd6maT)*0.0001;		

    local CQ2NcyVh9K44 = "character/atpriest/_1crusader/ariaofregeneration/ap_ariaofregeneration.nut";
    local CQmGCGOHw = CQuVM8iZPAI.getHpMax();
    local CQJHe3Qo1mR = (CQmGCGOHw * CQo9AcRqow).tointeger();
    local CQka6lhn = CNSquirrelAppendage.sq_AppendAppendage(CQuVM8iZPAI, CQf7nZJ8g, SKILL_ARIAOFREGENERATION, false, CQ2NcyVh9K44, false);
    CQka6lhn.sq_SetValidTime(1000);
    CNSquirrelAppendage.sq_Append(CQka6lhn, CQuVM8iZPAI, CQf7nZJ8g, true);
    local CQaesWFMIg = CQka6lhn.sq_GetCNChangeHp("AriaOfRegenerationHP");
    if(!CQaesWFMIg)
        CQaesWFMIg = CQka6lhn.sq_AddCNChangeHp("AriaOfRegenerationHP", CQuVM8iZPAI, CQf7nZJ8g, 0, CQJHe3Qo1mR.tofloat(), 1000);
    RealseActiveStatusEx(CQuVM8iZPAI, CQGQyJK4VObw);		
    return true;
}

function RealseActiveStatusEx(CQZc6StDh,CQzfa1zyyDm)
{
	local CQO1kk4d = 0;
	local CQ8JJwGVmt = sq_GetCNRDObjectToSQRCharacter(CQZc6StDh);
	if(!CQ8JJwGVmt)
		return;
	for(local CQWsmPytSA7S=1;CQWsmPytSA7S<18;CQWsmPytSA7S++)
	{
		if(CQO1kk4d >= CQzfa1zyyDm)
			return;
		if(sq_IsValidActiveStatus(CQ8JJwGVmt, CQWsmPytSA7S))
		{
			sq_ReleaseActiveStatus(CQ8JJwGVmt, CQWsmPytSA7S);
			CQO1kk4d++;
		}
	}
}


















