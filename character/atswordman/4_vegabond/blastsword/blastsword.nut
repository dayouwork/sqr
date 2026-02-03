
function checkExecutableSkill_BlastSword(CQdMWlyqagSuQ)
{
	if (!CQdMWlyqagSuQ) return false;
	local CQyJCrxj1u = CQdMWlyqagSuQ.sq_IsUseSkill(SKILL_BLASTSWORD);
	
	if (CQyJCrxj1u)
	{
		CQdMWlyqagSuQ.sq_IntVectClear();
		CQdMWlyqagSuQ.sq_IntVectPush(0);
		CQdMWlyqagSuQ.sq_AddSetStatePacket(STATE_BLASTSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BlastSword(CQNsrS5HcBLz)
{
	if (!CQNsrS5HcBLz) return false;
	return true;
}

function onSetState_BlastSword(CQbr71EoKYqdno, CQFYIjnngt1, CQgRlwdMtCyLU, CQo2KPCD5z)
{
	if(!CQbr71EoKYqdno) return;
	local CQJKqBsyUrIumZ = CQbr71EoKYqdno.sq_GetVectorData(CQgRlwdMtCyLU, 0);
	CQbr71EoKYqdno.setSkillSubState(CQJKqBsyUrIumZ);
	local CQkIKgmfVZk = sq_GetSkillLevel(CQbr71EoKYqdno, SKILL_BLASTSWORD);

	CQbr71EoKYqdno.sq_StopMove();
	switch(CQJKqBsyUrIumZ)
	{
	case 0:
		CQbr71EoKYqdno.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLASTSWORDSELECTSWORD);	
		CQbr71EoKYqdno.getVar("BlastSword").clear_vector();	
		CQbr71EoKYqdno.getVar("BlastSword").push_vector(1);											
		CQbr71EoKYqdno.getVar("BlastSword").push_vector(CQbr71EoKYqdno.sq_GetIntData(SKILL_BLASTSWORD, 4));		
		break;
	case 1:
		CQbr71EoKYqdno.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLASTSWORDTWOHANDSTART);
		break;
	case 2:
		CQbr71EoKYqdno.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLASTSWORDTWOHANDLOOP);
		CQbr71EoKYqdno.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLASTSWORDTWOHAND);
		CQbr71EoKYqdno.sq_SetCurrentAttackBonusRate(CQbr71EoKYqdno.sq_GetBonusRateWithPassive(SKILL_BLASTSWORD, STATE_BLASTSWORD, 2,1.0));
		sq_AddDrawOnlyAniFromParent(CQbr71EoKYqdno, "character/swordman/effect/animation/atblastsword/dust_03.ani", 30, 0, 0);
		local CQaWqm1VlTGzl = (CQbr71EoKYqdno.sq_GetInputDirection(0) == CQbr71EoKYqdno.getDirection() || CQbr71EoKYqdno.sq_GetInputDirection(1) == 2) ? 800:500;
		CQbr71EoKYqdno.sq_SetStaticMoveInfo(0, CQaWqm1VlTGzl, CQaWqm1VlTGzl, false);	
		CQbr71EoKYqdno.sq_SetMoveDirection(CQbr71EoKYqdno.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 3:
		CQbr71EoKYqdno.sq_PlaySound("BLAST_SWORD_EXP");
		CQbr71EoKYqdno.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLASTSWORDTWOHANDEND);
		break;
	case 10:
		CQbr71EoKYqdno.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BLASTSWORDONEHAND);		
		CQbr71EoKYqdno.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_BLASTSWORDONEHAND);
		CQbr71EoKYqdno.sq_SetCurrentAttackBonusRate(CQbr71EoKYqdno.sq_GetBonusRateWithPassive(SKILL_BLASTSWORD, STATE_BLASTSWORD, 0,1.0));
		break;
	}
	CQbr71EoKYqdno.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.3, 1.3);
}

function onEndCurrentAni_BlastSword(CQ5v2sSPpE)
{
	if(!CQ5v2sSPpE) return;
	if(!CQ5v2sSPpE.isMyControlObject()) return;
	local CQwgoCrcdKCR = CQ5v2sSPpE.getSkillSubState();
	switch(CQwgoCrcdKCR)
	{
	case 0:
		CQ5v2sSPpE.sq_IntVectClear();
		CQ5v2sSPpE.sq_IntVectPush(CQ5v2sSPpE.getVar("BlastSword").get_vector(0));
		CQ5v2sSPpE.sq_AddSetStatePacket(STATE_BLASTSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 10:
	case 3:
		CQ5v2sSPpE.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ5v2sSPpE.sq_IntVectClear();
		CQ5v2sSPpE.sq_IntVectPush(CQwgoCrcdKCR + 1);
		CQ5v2sSPpE.sq_AddSetStatePacket(STATE_BLASTSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_BlastSword(CQZ3gdT7eje4hK, CQzLFn2ZJo4)
{
	if (!CQZ3gdT7eje4hK) return false;
	local CQOObEDeYMoSj = sq_GetSkillLevel(CQZ3gdT7eje4hK, SKILL_BLASTSWORD);
	local CQ8yBLvTIg = CQZ3gdT7eje4hK.getSkillSubState();
	switch(CQ8yBLvTIg)
	{
	case 2:
		CQZ3gdT7eje4hK.resetHitObjectList();
		local CQWnv8843uAw = CQZ3gdT7eje4hK.getVar("BlastSword").get_vector(1);
		if(CQWnv8843uAw <= 0 && CQZ3gdT7eje4hK.isMyControlObject())
		{
			CQZ3gdT7eje4hK.sq_IntVectClear();
			CQZ3gdT7eje4hK.sq_IntVectPush(3);
			CQZ3gdT7eje4hK.sq_AddSetStatePacket(STATE_BLASTSWORD, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		CQZ3gdT7eje4hK.getVar("BlastSword").set_vector(1, CQWnv8843uAw - 1);
		break;
	case 3:
		if(CQzLFn2ZJo4 == 400 && CQZ3gdT7eje4hK.isMyControlObject())
		{
			CQZ3gdT7eje4hK.sq_StartWrite();
			CQZ3gdT7eje4hK.sq_WriteDword(SKILL_BLASTSWORD);
			CQZ3gdT7eje4hK.sq_WriteDword(CQZ3gdT7eje4hK.sq_GetBonusRateWithPassive(SKILL_BLASTSWORD, STATE_BLASTSWORD, 1,1.0));	
			CQZ3gdT7eje4hK.sq_WriteDword(CQZ3gdT7eje4hK.sq_GetIntData(SKILL_BLASTSWORD, 6));							
			CQZ3gdT7eje4hK.sq_SendCreatePassiveObjectPacket(24381, 0, 206, 0, 0);
		}
		break;
	case 10:
		if(CQzLFn2ZJo4 == 402)
		{
			CQZ3gdT7eje4hK.sq_PlaySound("SW_BLAST_SWORD");
			if(CQZ3gdT7eje4hK.isMyControlObject())
			{
				CQZ3gdT7eje4hK.sq_StartWrite();
				CQZ3gdT7eje4hK.sq_WriteDword(SKILL_BLASTSWORD);
				CQZ3gdT7eje4hK.sq_WriteDword(CQZ3gdT7eje4hK.sq_GetBonusRateWithPassive(SKILL_BLASTSWORD, STATE_BLASTSWORD, 1,1.0));	
				CQZ3gdT7eje4hK.sq_WriteDword(CQZ3gdT7eje4hK.sq_GetIntData(SKILL_BLASTSWORD, 6));							
				CQZ3gdT7eje4hK.sq_SendCreatePassiveObjectPacket(24381, 0, 206, 0, 0);
			}
		}
		break;
	}
	return true;
}

function onProcCon_BlastSword(CQCUBYLayBzcf)
{
	if(!CQCUBYLayBzcf) return;
	local CQcktipmXc = CQCUBYLayBzcf.getSkillSubState();
	if(CQcktipmXc == 0)
	{
		sq_SetKeyxEnable(CQCUBYLayBzcf, E_SKILL_COMMAND, true);
		CQCUBYLayBzcf.setSkillCommandEnable(SKILL_BLASTSWORD, true);		
		local CQA69Jb3mtU4 = CQCUBYLayBzcf.sq_IsEnterSkill(SKILL_BLASTSWORD);
		if(CQCUBYLayBzcf.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQCUBYLayBzcf.getDirection()) || CQA69Jb3mtU4 != -1 || sq_IsEnterCommand(CQCUBYLayBzcf, E_SKILL_COMMAND))
			CQCUBYLayBzcf.getVar("BlastSword").set_vector(0, 10);
	}
	
}



function ChangQingATSwordmanFun1BlastSword(CQdCO59HDCNX7n, CQySzxOo8zt)
{
	local CQNiZyQgEs7pV = sq_GetCustomAttackInfo(CQdCO59HDCNX7n, 174);
	sq_SetCurrentAttackBonusRate(CQNiZyQgEs7pV, CQySzxOo8zt.readDword());
	sq_SetCurrentAttackInfo(CQdCO59HDCNX7n, CQNiZyQgEs7pV);
	
	setCurrentAnimationFromCutomIndex(CQdCO59HDCNX7n, 342);
	local CQbmwFhMMZ = CQySzxOo8zt.readDword()*0.01;
	changQingATSwordmanMyAnimationS(CQdCO59HDCNX7n, CQbmwFhMMZ);
	changQingATSwordmanMyAnimationS(sq_CreateDrawOnlyObject(CQdCO59HDCNX7n, "passiveobject/changqing_751675335_new/atswordman/animation/atblastsword/boombottom_18.ani", 2, true), CQbmwFhMMZ);
}


function ChangQingATSwordmanFun3BlastSword(CQFTL3NDcThY)
{
	if(CQFTL3NDcThY.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQFTL3NDcThY);
}


function ChangQingATSwordmanFun5BlastSword(CQg7QlAvJEFgLv, CQoV4redR2Y)
{
	if(!CQg7QlAvJEFgLv.isMyControlObject()) return true;
	switch(CQoV4redR2Y)
	{
	case 401:
		sq_flashScreen(CQg7QlAvJEFgLv,0, 100, 0, 102, sq_RGB(211, 211, 211), GRAPHICEFFECT_LINEARDODGE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQg7QlAvJEFgLv, 5, 300);
		break;
	case 402:
		sq_flashScreen(CQg7QlAvJEFgLv,0, 200, 100, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}
