
function checkExecutableSkill_DeusExray(CQrKESGwtrD)
{
	if (!CQrKESGwtrD) return false;
	local CQCIjMykLZcfD = CQrKESGwtrD.sq_IsUseSkill(SKILL_DEUSEXRAY);
	
	if (CQCIjMykLZcfD)
	{
		CQrKESGwtrD.getVar("DeusExraySoul").setInt(0, 0);	
		CQrKESGwtrD.sq_IsEnterSkillLastKeyUnits(SKILL_DEUSEXRAY);
		CQrKESGwtrD.sq_IntVectClear();
		CQrKESGwtrD.sq_IntVectPush(0);
		CQrKESGwtrD.sq_AddSetStatePacket(STATE_DEUSEXRAY, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DeusExray(CQcWHjx3nl)
{
	if (!CQcWHjx3nl) return false;
	return true;
}

function onSetState_DeusExray(CQAvjwZEAwQ5, CQdbGOEU6K2COX, CQyhnBngoju, CQN4MgdGBp9Ey)
{
	if(!CQAvjwZEAwQ5) return;
	local CQbZumXiwH = CQAvjwZEAwQ5.sq_GetVectorData(CQyhnBngoju, 0);
	CQAvjwZEAwQ5.setSkillSubState(CQbZumXiwH);
	local CQFPfssvHgTY = sq_GetSkillLevel(CQAvjwZEAwQ5, SKILL_DEUSEXRAY);

	CQAvjwZEAwQ5.sq_StopMove();
	switch(CQbZumXiwH)
	{
	case 0:
		CQAvjwZEAwQ5.sq_PlaySound("SW_EXRAY_01");
		CQAvjwZEAwQ5.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEUSEXRAY_BODY1);
		CQAvjwZEAwQ5.getVar("extraRate").setFloat(0, 0.0);
		break;
	case 1:
		CQAvjwZEAwQ5.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEUSEXRAY_BODY2);
		break;
	case 2:
		CQAvjwZEAwQ5.sq_PlaySound("SW_EXRAY_02");
		CQAvjwZEAwQ5.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEUSEXRAY_BODY3);
		break;
	}
	changQingSetAnimationATSwordman(CQAvjwZEAwQ5, "extraRate");
}

function onEndCurrentAni_DeusExray(CQguAXkNfuHheI)
{
	if(!CQguAXkNfuHheI) return;
	if(!CQguAXkNfuHheI.isMyControlObject()) return;
	local CQoUcd1SINb = CQguAXkNfuHheI.getSkillSubState();
	switch(CQoUcd1SINb)
	{
	case 2:
		CQguAXkNfuHheI.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 0:
		CQguAXkNfuHheI.sq_IntVectClear();
		CQguAXkNfuHheI.sq_IntVectPush(CQguAXkNfuHheI.sq_GetIntData(SKILL_DEUSEXRAY, 5) != 0 ? 2:1);
		CQguAXkNfuHheI.sq_AddSetStatePacket(STATE_DEUSEXRAY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQguAXkNfuHheI.sq_IntVectClear();
		CQguAXkNfuHheI.sq_IntVectPush(CQoUcd1SINb + 1);
		CQguAXkNfuHheI.sq_AddSetStatePacket(STATE_DEUSEXRAY, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_DeusExray(CQ2kAnSY3fVCr, CQm6cpr9bt)
{
	if (!CQ2kAnSY3fVCr) return false;
	local CQJCXLTCZC5E = sq_GetSkillLevel(CQ2kAnSY3fVCr, SKILL_DEUSEXRAY);
	local CQkSe82rjxpeqa = CQ2kAnSY3fVCr.getSkillSubState();
	local CQai6YizurR = CQ2kAnSY3fVCr.getVar("aniSpeedRate").getFloat(0);
	if(CQai6YizurR == 0.0) CQai6YizurR = 100.0;
	switch(CQkSe82rjxpeqa)
	{
	case 0:
		if(CQ2kAnSY3fVCr.isMyControlObject())
		{
			local CQF9FHwlcG = CQ2kAnSY3fVCr.getVar("DeusExraySoul").getInt(0)*CQ2kAnSY3fVCr.sq_GetLevelData(SKILL_DEUSEXRAY, 3, CQJCXLTCZC5E)*0.001;
			
			CQ2kAnSY3fVCr.sq_StartWrite();
			CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
			CQ2kAnSY3fVCr.sq_WriteDword(0);
			CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, 1.0 + CQF9FHwlcG));	
			CQ2kAnSY3fVCr.sq_WriteFloat(CQai6YizurR);																					
			CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, 220, 0, 80);
		}
		break;
	case 2:
		if(CQ2kAnSY3fVCr.isMyControlObject())
		{
			if(CQm6cpr9bt == 404)
			{
				sq_flashScreen(CQ2kAnSY3fVCr,0, 0, 160, 255, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_COVER);
				sq_flashScreen(CQ2kAnSY3fVCr,0, 80, 0, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CLOSEBACK);
			}
			else if(CQm6cpr9bt == 3000)
			{
				if(CQ2kAnSY3fVCr.sq_GetIntData(SKILL_DEUSEXRAY, 5) != 0)	
				{
					local CQcP8niscD3t2J = CQ2kAnSY3fVCr.sq_GetSkillLoad(SKILL_EVOLVE);
					if(CQcP8niscD3t2J)
					{
						local CQZ7J5LQNaLV = CQcP8niscD3t2J.getRemainLoadNumber() > 10 ? 10:CQcP8niscD3t2J.getRemainLoadNumber();
						local CQ8VkxpkxKmNhE = CQcP8niscD3t2J.getRemainLoadNumber();
						if(CQ8VkxpkxKmNhE > 0)
						{
							CQcP8niscD3t2J.decreaseLoadCount(CQZ7J5LQNaLV);	
							CQ2kAnSY3fVCr.getVar("DeusExraySoul").setInt(0, CQZ7J5LQNaLV);
						}
					}
				}
				local CQF9FHwlcG = CQ2kAnSY3fVCr.getVar("DeusExraySoul").getInt(0)*CQ2kAnSY3fVCr.sq_GetLevelData(SKILL_DEUSEXRAY, 3, CQJCXLTCZC5E)*0.001;
				local CQVomFBpRo = getObjectATSwordmanChangQing(CQ2kAnSY3fVCr, 24381, "skill", SKILL_DEUSEXRAY, false);
				if(CQVomFBpRo)
					CQVomFBpRo.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
				CQ2kAnSY3fVCr.sq_StartWrite();
				CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
				CQ2kAnSY3fVCr.sq_WriteDword(1);
				CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, 1.0 + CQF9FHwlcG));	
				CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetIntData(SKILL_DEUSEXRAY, 4));					
				CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, 220, 0, 80);
				
				if(CQ2kAnSY3fVCr.sq_GetIntData(SKILL_DEUSEXRAY, 5) != 0)	
				{
					CQ2kAnSY3fVCr.sq_StartWrite();
					CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
					CQ2kAnSY3fVCr.sq_WriteDword(2);
					CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, (1.0 + CQF9FHwlcG)*0.99));	
					CQ2kAnSY3fVCr.sq_WriteDword(40);					
					CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, -80, 40, 20);
					
					CQ2kAnSY3fVCr.sq_StartWrite();
					CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
					CQ2kAnSY3fVCr.sq_WriteDword(2);
					CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, (1.0 + CQF9FHwlcG)*0.99));	
					CQ2kAnSY3fVCr.sq_WriteDword(40);					
					CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, -80, -40, 20);
					
					CQ2kAnSY3fVCr.sq_StartWrite();
					CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
					CQ2kAnSY3fVCr.sq_WriteDword(2);
					CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, (1.0 + CQF9FHwlcG)*0.99));	
					CQ2kAnSY3fVCr.sq_WriteDword(40);					
					CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, -80, 40, 80);
					
					CQ2kAnSY3fVCr.sq_StartWrite();
					CQ2kAnSY3fVCr.sq_WriteDword(SKILL_DEUSEXRAY);
					CQ2kAnSY3fVCr.sq_WriteDword(2);
					CQ2kAnSY3fVCr.sq_WriteDword(CQ2kAnSY3fVCr.sq_GetBonusRateWithPassive(SKILL_DEUSEXRAY, STATE_DEUSEXRAY, 0, (1.0 + CQF9FHwlcG)*0.3));	
					CQ2kAnSY3fVCr.sq_WriteDword(40);					
					CQ2kAnSY3fVCr.sq_SendCreatePassiveObjectPacket(24381, 0, -80, -40, 80);
				}
			}
		}
		break;
	}
	return true;
}

function onProcCon_DeusExray(CQYp23OUW18t)
{
	if(!CQYp23OUW18t) return;
	local CQSwiTQ2LgsnkX = sq_GetSkillLevel(CQYp23OUW18t, SKILL_DEUSEXRAY);
	local CQfxRrhFbuj = CQYp23OUW18t.getSkillSubState();
	if(CQfxRrhFbuj == 1)
	{
		local CQudDSNnPNG86 = CQYp23OUW18t.sq_GetSkillLoad(SKILL_EVOLVE);
		local CQMMRMPR5f = CQYp23OUW18t.getVar("DeusExraySoul").getInt(0);
		local CQnHDjzBitCJ = CQYp23OUW18t.isDownSkillLastKey();
		local CQGaYw5yVCwI2O = CQYp23OUW18t.sq_GetStateTimer();
		local CQheVOHYQx4 = CQYp23OUW18t.sq_GetLevelData(SKILL_DEUSEXRAY, 1, CQSwiTQ2LgsnkX);
		local CQpcWBu9GroU4 = CQheVOHYQx4 + CQYp23OUW18t.sq_GetLevelData(SKILL_DEUSEXRAY, 2, CQSwiTQ2LgsnkX);
		
		if(CQGaYw5yVCwI2O > CQpcWBu9GroU4 || (CQGaYw5yVCwI2O > CQheVOHYQx4 && !CQnHDjzBitCJ))
		{
			CQYp23OUW18t.sq_IntVectClear();
			CQYp23OUW18t.sq_IntVectPush(2);
			CQYp23OUW18t.sq_IntVectPush(CQMMRMPR5f);
			CQYp23OUW18t.sq_AddSetStatePacket(STATE_DEUSEXRAY, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		
		if(CQMMRMPR5f >= CQYp23OUW18t.sq_GetIntData(SKILL_DEUSEXRAY, 1)) return;	
		if(IsIntervalATSwordman(CQYp23OUW18t, CQYp23OUW18t.sq_GetIntData(SKILL_DEUSEXRAY, 0), "DeusExrayInter"))
		{
			if(!CQudDSNnPNG86) return;
			local CQ3f8RcPdZ = CQudDSNnPNG86.getRemainLoadNumber();
			if(CQ3f8RcPdZ > 0)
			{
				CQudDSNnPNG86.decreaseLoadCount(1);	
				CQYp23OUW18t.getVar("DeusExraySoul").setInt(0, CQMMRMPR5f + 1);
			}
		}
	}
	
}


function ChangQingATSwordmanFun1DeusExray(CQq1Im6rsTP8, CQKJlsaz2alNMs)
{
	switch(CQKJlsaz2alNMs.readDword())
	{
	case 0:
		CQq1Im6rsTP8.getVar().push_vector(CQKJlsaz2alNMs.readDword());	
		CQq1Im6rsTP8.getVar("speedRate").setFloat(0, CQKJlsaz2alNMs.readFloat(0));
		
		if(CQq1Im6rsTP8.isMyControlObject())
			CQq1Im6rsTP8.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 1:
		local CQTsIXUZvK3 = sq_GetCustomAttackInfo(CQq1Im6rsTP8, 125);
		sq_SetCurrentAttackBonusRate(CQTsIXUZvK3, CQKJlsaz2alNMs.readDword());
		sq_SetCurrentAttackInfo(CQq1Im6rsTP8, CQTsIXUZvK3);
		
		local CQsrldfsZjiLH = CQKJlsaz2alNMs.readDword()*0.01;
		setCurrentAnimationFromCutomIndex(CQq1Im6rsTP8, 251);
		changQingATSwordmanMyAnimationS(CQq1Im6rsTP8, CQsrldfsZjiLH);
		changQingATSwordmanMyAnimationS(sq_AddDrawOnlyAniFromParent(CQq1Im6rsTP8, "passiveobject/changqing_751675335_new/atswordman/animation/atdeusexray/finishback_03.ani", 0, -1, 0), CQsrldfsZjiLH);
		
		if(!CQq1Im6rsTP8.isMyControlObject()) break;
		sq_flashScreen(CQq1Im6rsTP8,0, 0, 80, 255, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQq1Im6rsTP8, 11, 720);
		break;
	case 2:
		local CQTsIXUZvK3 = sq_GetCustomAttackInfo(CQq1Im6rsTP8, 125);
		sq_SetCurrentAttackBonusRate(CQTsIXUZvK3, CQKJlsaz2alNMs.readDword());
		sq_SetCurrentAttackInfo(CQq1Im6rsTP8, CQTsIXUZvK3);
		
		local CQsrldfsZjiLH = CQKJlsaz2alNMs.readDword()*0.01;
		setCurrentAnimationFromCutomIndex(CQq1Im6rsTP8, 251);
		changQingATSwordmanMyAnimationSiEx(CQq1Im6rsTP8, CQsrldfsZjiLH);
		changQingATSwordmanMyAnimationSiEx(sq_AddDrawOnlyAniFromParent(CQq1Im6rsTP8, "passiveobject/changqing_751675335_new/atswordman/animation/atdeusexray/finishback_03.ani", 0, -1, 0), CQsrldfsZjiLH);
		break;
	}
}


function ChangQingATSwordmanFun3DeusExray(CQX33LqJ6glqSw)
{
	local CQ84p72pmuJz = CQX33LqJ6glqSw.getState();
	switch(CQ84p72pmuJz)
	{
	case 10:
		if(CQX33LqJ6glqSw.isMyControlObject())
			CQX33LqJ6glqSw.addSetStatePacket(CQ84p72pmuJz + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	case 11:
		if(CQX33LqJ6glqSw.isMyControlObject())
			CQX33LqJ6glqSw.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQX33LqJ6glqSw.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQX33LqJ6glqSw);
		break;
	}
}


function ChangQingATSwordmanFun7DeusExray(CQWZhYDhBBnfDI)
{
	local CQVPGiW1zYB = CQWZhYDhBBnfDI.getState();
	switch(CQVPGiW1zYB)
	{
	case 10:
	case 11:
		if(!CQWZhYDhBBnfDI.isMyControlObject()) break;
		local CQYygHloEtrLF = CQWZhYDhBBnfDI.getParent();
		if(!CQYygHloEtrLF || (CQYygHloEtrLF && CQYygHloEtrLF.getState() != STATE_DEUSEXRAY))
			sq_SendDestroyPacketPassiveObject(CQWZhYDhBBnfDI);
		break;
	}
}
