
function appendage_onStart_ScytheMssacre(CQSvMtN73ih)
{
	
}

function checkExecutableSkill_ScytheMssacre(CQfguDPO)
{
	if (!CQfguDPO) return false;
	local CQu3f2zwXv = CQfguDPO.sq_IsUseSkill(SKILL_SCYTHEMSSACRE);
	
	if (CQu3f2zwXv)
	{
		CQfguDPO.sq_IntVectClear();
		CQfguDPO.sq_IntVectPush(0);
		CQfguDPO.sq_AddSetStatePacket(STATE_SCYTHEMSSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ScytheMssacre(CQMLST4TkAXI)
{
	if (!CQMLST4TkAXI) return false;
	return true;
}

function onEndCurrentAni_ScytheMssacre(CQnOceGLD)
{
	if(!CQnOceGLD) return;
	if(!CQnOceGLD.isMyControlObject()) return;
	local CQGtCAya8c2 = CQnOceGLD.getSkillSubState();
	local CQ3bcMckQO = CQnOceGLD.getVar("ScytheMssacreInfo").getInt(0);
	switch(CQGtCAya8c2)
	{
	case 2:
		CQnOceGLD.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 1:
		CQnOceGLD.sq_IntVectClear();
		CQnOceGLD.sq_IntVectPush(CQ3bcMckQO > 0 ? 1:2);
		CQnOceGLD.sq_AddSetStatePacket(STATE_SCYTHEMSSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQnOceGLD.sq_IntVectClear();
		CQnOceGLD.sq_IntVectPush(CQGtCAya8c2 + 1);
		CQnOceGLD.sq_AddSetStatePacket(STATE_SCYTHEMSSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_ScytheMssacre(CQqhCh63MXd8, CQK4rQaHc, CQTX6IUUssT)
{
	if(!CQqhCh63MXd8) return;
	if(CQK4rQaHc != SKILL_SCYTHEMSSACRE) return;
	local CQaAsVfg = CQTX6IUUssT.readDword();
	if(CQaAsVfg < 200)
		CQqhCh63MXd8.getVar("ScytheMssacreInfo").setInt(1, CQaAsVfg);
}

function onKeyFrameFlag_ScytheMssacre(CQ5uTRCMW, CQwUKUsuLpB)
{
	if (!CQ5uTRCMW) return false;
	local CQZkkamv = sq_GetSkillLevel(CQ5uTRCMW, SKILL_SCYTHEMSSACRE);
	switch(CQwUKUsuLpB)
	{
	case 409:
	case 414:
	case 408:
	case 413:
		CQ5uTRCMW.resetHitObjectList();
		return true;
	case 416:
		CQ5uTRCMW.sq_PlaySound("PW_SCYTHEMSSACRE_02_1");
		return true;
	case 417:	
		CQ5uTRCMW.sq_SetCurrentAttackInfo(ATK_SCYTHEMSSACRE_LASTATTACK);
		local CQz6JX1dAn = CQ5uTRCMW.sq_GetBonusRateWithPassive(SKILL_SCYTHEMSSACRE, STATE_SCYTHEMSSACRE, 0,1.0);
		CQ5uTRCMW.sq_SetCurrentAttackBonusRate(CQz6JX1dAn);
		return true;
	case 420:
		if(!CQ5uTRCMW.isMyControlObject()) return true;
		sq_flashScreen(CQ5uTRCMW,1, 40, 50, 76, sq_RGB(255, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQ5uTRCMW, 3, 100);
		return true;
	}
	return true;
}

function onProcCon_ScytheMssacre(CQOCm9SATipd)
{
	if(!CQOCm9SATipd) return;
	local CQ8V2bWWo = CQOCm9SATipd.getSkillSubState();
	if(CQ8V2bWWo == 1)
	{
		sq_SetKeyxEnable(CQOCm9SATipd, E_JUMP_COMMAND, true);
		if(sq_IsEnterCommand(CQOCm9SATipd, E_JUMP_COMMAND))
		{
			CQOCm9SATipd.sq_IntVectClear();
			CQOCm9SATipd.sq_IntVectPush(2);
			CQOCm9SATipd.sq_AddSetStatePacket(STATE_SCYTHEMSSACRE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		
		local CQWDoolxBvS = CQOCm9SATipd.getVar("ScytheMssacreInfo").getInt(1);	
		CQOCm9SATipd.setSkillCommandEnable(SKILL_SCYTHEMSSACRE, true);
		local CQVoRK3C = CQOCm9SATipd.sq_IsEnterSkill(SKILL_SCYTHEMSSACRE);
		sq_SetKeyxEnable(CQOCm9SATipd, E_ATTACK_COMMAND, true);
		if(CQVoRK3C != -1 || sq_IsEnterCommand(CQOCm9SATipd, E_ATTACK_COMMAND))
		{
			if(IsIntervalEx(CQOCm9SATipd, "ScytheMssacreInter",50))
			{
				sq_BinaryStartWrite();
				sq_BinaryWriteDword(CQWDoolxBvS + 10);
				sq_SendChangeSkillEffectPacket(CQOCm9SATipd, SKILL_SCYTHEMSSACRE);
			}
		}
	}
	
}
