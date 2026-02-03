
function appendage_onStart_DragonWrath(CQBBkVnb)
{
	
}

function checkExecutableSkill_DragonWrath(CQvFaRdf9S)
{
	if (!CQvFaRdf9S) return false;
	local CQDpjUXSwd1g = CQvFaRdf9S.sq_IsUseSkill(SKILL_DRAGONWRATH);
	
	if (CQDpjUXSwd1g)
	{
		CQvFaRdf9S.sq_IntVectClear();
		CQvFaRdf9S.sq_IntVectPush(0);
		CQvFaRdf9S.sq_AddSetStatePacket(STATE_DRAGONWRATH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DragonWrath(CQ1QHastHWu)
{
	if (!CQ1QHastHWu) return false;
	return true;
}

function onSetState_DragonWrath(CQUzUZkd, CQH9191VI7, CQjNibSO3ekE, CQE1forxy)
{
	if(!CQUzUZkd) return;
	local CQ4JuKT7X5b = CQUzUZkd.sq_GetVectorData(CQjNibSO3ekE, 0);
	CQUzUZkd.setSkillSubState(CQ4JuKT7X5b);
	local CQQsf72L = sq_GetSkillLevel(CQUzUZkd, SKILL_DRAGONWRATH);

	switch(CQ4JuKT7X5b)
	{
	case 0:
		CQUzUZkd.sq_StopMove();
		CQUzUZkd.sq_PlaySound("R_PW_DRAGON_WRATH");
		CQUzUZkd.sq_SetCurrentAnimation(ANI_6_ATDRAGONWRATH_CASTING_BODY);
		CQUzUZkd.getVar("extraRate").setFloat(0, (CQUzUZkd.sq_GetIntData(SKILL_DRAGONWRATH, 2) - 100)*0.01);
		break;
	case 1:
		CQUzUZkd.sq_SetCurrentAnimation(ANI_6_ATDRAGONWRATH_MAKE_BODY);
		CQUzUZkd.sq_SetCurrentAttackInfo(ATK_DRAGONWRATH_PUSH);
		local CQLrSciwSJ = CQUzUZkd.sq_GetBonusRateWithPassive(SKILL_DRAGONWRATH, STATE_DRAGONWRATH, 0,1.0);
		CQUzUZkd.sq_SetCurrentAttackBonusRate(CQLrSciwSJ);
		break;
	case 2:
		CQUzUZkd.sq_SetCurrentAnimation(ANI_6_ATDRAGONWRATH_SHOOT_BODY);
		break;
	}
	characterSetStaticSpeed(CQUzUZkd, "extraRate");
	local CQlYcuYT7h57 = CQUzUZkd.getVar("aniSpeedRate").getFloat(0);

	local CQLrSciwSJ = CQUzUZkd.sq_GetBonusRateWithPassive(SKILL_DRAGONWRATH, STATE_DRAGONWRATH, 0,1.0);
	if(CQUzUZkd.isMyControlObject() && CQ4JuKT7X5b == 1)
	{
		local CQ72r4LENFR = CQUzUZkd.sq_GetIntData(SKILL_DRAGONWRATH, 0);		
		local CQrK7zpm = CQUzUZkd.sq_GetIntData(SKILL_DRAGONWRATH, 1);		
		
		CQUzUZkd.sq_StartWrite();
		CQUzUZkd.sq_WriteDword(SKILL_DRAGONWRATH);
		CQUzUZkd.sq_WriteDword(0);
		CQUzUZkd.sq_WriteDword(CQLrSciwSJ);
		CQUzUZkd.sq_WriteDword(CQrK7zpm);
		CQUzUZkd.sq_WriteFloat(CQlYcuYT7h57);
		CQUzUZkd.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
	}
}

function onEndCurrentAni_DragonWrath(CQCIIWbhJy)
{
	if(!CQCIIWbhJy) return;
	if(!CQCIIWbhJy.isMyControlObject()) return;
	local CQcW6DBGRSLn = CQCIIWbhJy.getSkillSubState();
	switch(CQcW6DBGRSLn)
	{
	case 2:
		CQCIIWbhJy.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQCIIWbhJy.sq_IntVectClear();
		CQCIIWbhJy.sq_IntVectPush(CQcW6DBGRSLn + 1);
		CQCIIWbhJy.sq_AddSetStatePacket(STATE_DRAGONWRATH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_DragonWrath(CQAvs2OiO, CQdgTkQg4WM, CQy3KehN)
{
	if(!CQAvs2OiO) return;
	if(CQdgTkQg4WM != SKILL_DRAGONWRATH) return;
	local CQNLqANSX7 = CQy3KehN.readDword();
	
}

function onKeyFrameFlag_DragonWrath(CQbP2NPvkwss, CQFyohx9i)
{
	if (!CQbP2NPvkwss) return false;
	local CQ2ngQ5C = CQbP2NPvkwss.getSkillSubState();
	local CQmUoIHWQq = sq_GetSkillLevel(CQbP2NPvkwss, SKILL_DRAGONWRATH);
	switch(CQ2ngQ5C)
	{
	case 2:
		if(CQbP2NPvkwss.isMyControlObject())
		{
			local CQJkgVuzGHC8 = CQbP2NPvkwss.getVar("aniSpeedRate").getFloat(0);
			local CQk6Dfc6c = CQbP2NPvkwss.sq_GetBonusRateWithPassive(SKILL_DRAGONWRATH, STATE_DRAGONWRATH, 0,1.0);
			local CQaCvU6IsU3 = CQbP2NPvkwss.sq_GetIntData(SKILL_DRAGONWRATH, 0);		
			local CQ5SBaaw = CQbP2NPvkwss.sq_GetIntData(SKILL_DRAGONWRATH, 1);		
			
			CQbP2NPvkwss.sq_StartWrite();
			CQbP2NPvkwss.sq_WriteDword(SKILL_DRAGONWRATH);
			CQbP2NPvkwss.sq_WriteDword(1);
			CQbP2NPvkwss.sq_WriteDword(CQk6Dfc6c);
			CQbP2NPvkwss.sq_WriteDword(CQ5SBaaw);
			CQbP2NPvkwss.sq_WriteFloat(CQJkgVuzGHC8);
			CQbP2NPvkwss.sq_SendCreatePassiveObjectPacket(24382, 0, CQaCvU6IsU3, 0, 0);
		}
		return true;
	}
	return true;
}



function po_onEndCurrentAni_DragonWrath(CQR8a8tQS76i)
{
	if(CQR8a8tQS76i.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQR8a8tQS76i);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DRAGONWRATH, po_onEndCurrentAni_DragonWrath);


function po_onAttack_DragonWrath(CQAZNIaJS5T, CQzTObCEU, CQO78oIUA9J, CQ8VOKq2)
{
	onAttack_TalismanChange(CQAZNIaJS5T, CQzTObCEU, CQO78oIUA9J, CQ8VOKq2);
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DRAGONWRATH, po_onAttack_DragonWrath);


