
ATSWORDMANBIGJANGSTATIC <- 0
function checkExecutableSkill_BigJang(CQjFL5yXhDS)
{
	if (!CQjFL5yXhDS) return false;
	if(CQjFL5yXhDS.getZPos() < CQjFL5yXhDS.sq_GetIntData(SKILL_BIGJANG, 5) && CQjFL5yXhDS.getState() == 6)
		return false;
	
	local CQEpQzxsyNx3u = CQjFL5yXhDS.sq_IsUseSkill(SKILL_BIGJANG);
	if (CQEpQzxsyNx3u)
	{
		CQjFL5yXhDS.sq_IntVectClear();
		CQjFL5yXhDS.sq_IntVectPush(CQjFL5yXhDS.getState() == 6 ? 10:(CQjFL5yXhDS.sq_GetIntData(SKILL_BIGJANG, 16) != ATSWORDMANBIGJANGSTATIC ? 10:0));
		CQjFL5yXhDS.sq_AddSetStatePacket(STATE_BIGJANG, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BigJang(CQ4Q3P5QXv)
{
	if (!CQ4Q3P5QXv) return false;
	return true;
}

function onSetState_BigJang(CQQxpNH5mAmS, CQLdhgnKD81ocP, CQlfGqfp8xy, CQI1nsCjEO8rY)
{
	if(!CQQxpNH5mAmS) return;
	local CQCJNCs2M6sv = CQQxpNH5mAmS.sq_GetVectorData(CQlfGqfp8xy, 0);
	CQQxpNH5mAmS.setSkillSubState(CQCJNCs2M6sv);
	local CQcsbfmFeljhvf = sq_GetSkillLevel(CQQxpNH5mAmS, SKILL_BIGJANG);

	CQQxpNH5mAmS.sq_StopMove();
	CQQxpNH5mAmS.sq_ZStop();
	switch(CQCJNCs2M6sv)
	{
	case 0:
		CQQxpNH5mAmS.sq_SetCurrentAnimation(ATSWORDMAN_ANI_BIGJANG_NORMAL_START_BODY);
		CQQxpNH5mAmS.getVar("extraRate").setFloat(0, 0.0);
		break;
	case 10:
		CQQxpNH5mAmS.sq_SetCurrentAnimation(CQQxpNH5mAmS.sq_GetIntData(SKILL_BIGJANG, 16) != ATSWORDMANBIGJANGSTATIC ? ATSWORDMAN_ANI_BIGJANG_JUMP_START_BODY2:ATSWORDMAN_ANI_BIGJANG_JUMP_START_BODY);
		CQQxpNH5mAmS.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, false);
		CQQxpNH5mAmS.getVar("extraRate").setFloat(0, 0.0);
		
		CQQxpNH5mAmS.getVar("pos").clear_vector();
		CQQxpNH5mAmS.getVar("pos").push_vector(CQQxpNH5mAmS.getZPos());
		CQQxpNH5mAmS.getVar("pos").push_vector((CQQxpNH5mAmS.sq_GetIntData(SKILL_BIGJANG, 16) != ATSWORDMANBIGJANGSTATIC && CQQxpNH5mAmS.getZPos() == 0) ? 100:CQQxpNH5mAmS.getZPos());
		break;
	case 11:
		CQQxpNH5mAmS.sq_PlaySound("SW_FIST_HUNDRED");
		CQQxpNH5mAmS.sq_SetCurrentAnimation(CQQxpNH5mAmS.sq_GetIntData(SKILL_BIGJANG, 16) != ATSWORDMANBIGJANGSTATIC ? ATSWORDMAN_ANI_BIGJANG_JUMP_THROW_BODY2:ATSWORDMAN_ANI_BIGJANG_JUMP_THROW_BODY);
		break;
	}
	changQingSetAnimationATSwordman(CQQxpNH5mAmS, "extraRate");
}

function onProc_BigJang(CQArNnRnJaG)
{
	if(!CQArNnRnJaG) return;
	local CQdYyESRR4vVg = CQArNnRnJaG.getSkillSubState();
	if(CQdYyESRR4vVg == 10)
		sq_setCurrentAxisPos(CQArNnRnJaG, 2, sq_GetUniformVelocity(CQArNnRnJaG.getVar("pos").get_vector(0), CQArNnRnJaG.getVar("pos").get_vector(1), CQArNnRnJaG.sq_GetStateTimer(), sq_GetCurrentAnimation(CQArNnRnJaG).getDelaySum(0,1)));
	
}


function onEndState_BigJang(CQyRdZrBOm, CQN2P8Ty4pwa)
{
	if(!CQyRdZrBOm) return;
	if(CQyRdZrBOm.getSkillSubState() > 9 && CQN2P8Ty4pwa != STATE_BIGJANG)
		CQyRdZrBOm.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);
}

function onEndCurrentAni_BigJang(CQbKxv2Yn24r9N)
{
	if(!CQbKxv2Yn24r9N) return;
	if(!CQbKxv2Yn24r9N.isMyControlObject()) return;
	local CQFIXoDBCno = CQbKxv2Yn24r9N.getSkillSubState();
	switch(CQFIXoDBCno)
	{
	case 0:
		CQbKxv2Yn24r9N.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	case 11:
		CQbKxv2Yn24r9N.sq_IntVectClear();
		CQbKxv2Yn24r9N.sq_IntVectPush(1);
		CQbKxv2Yn24r9N.sq_IntVectPush(0);
		CQbKxv2Yn24r9N.sq_IntVectPush(0);
		CQbKxv2Yn24r9N.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQbKxv2Yn24r9N.sq_IntVectClear();
		CQbKxv2Yn24r9N.sq_IntVectPush(CQFIXoDBCno + 1);
		CQbKxv2Yn24r9N.sq_AddSetStatePacket(STATE_BIGJANG, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_BigJang(CQgWeJtPTDfjf, CQovX68roN)
{
	if (!CQgWeJtPTDfjf) return false;
	local CQ2hwxL89vzV = sq_GetSkillLevel(CQgWeJtPTDfjf, SKILL_BIGJANG);
	local CQm45ypZwAKF7V = CQgWeJtPTDfjf.getSkillSubState();
	switch(CQm45ypZwAKF7V)
	{
	case 0:
		if(CQovX68roN == 401)	
		{
			local CQJZaGbs18U = sq_AddDrawOnlyAniFromParent(CQgWeJtPTDfjf, "character/swordman/effect/animation/atbigjang/normal_start_ready.ani", 25, 0, 63);
			changQingATSwordmanMyAnimationS(CQJZaGbs18U, CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 0)*0.01);
			changQingSetFloatSizeATSwordman(CQJZaGbs18U, CQgWeJtPTDfjf.getVar("aniSpeedRate").getFloat(0));
		}
		else
		{
			if(CQgWeJtPTDfjf.isMyControlObject())
			{
				CQgWeJtPTDfjf.sq_StartWrite();
				CQgWeJtPTDfjf.sq_WriteDword(SKILL_BIGJANG);
				CQgWeJtPTDfjf.sq_WriteDword(0);
				CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetBonusRateWithPassive(SKILL_BIGJANG, STATE_BIGJANG, 0,1.0));	
				CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetBonusRateWithPassive(SKILL_BIGJANG, STATE_BIGJANG, 1,1.0));	
				CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 0));									
				CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 3)*3/(CQgWeJtPTDfjf.sq_GetInputDirection(1) == 2 ? 2:3));
				CQgWeJtPTDfjf.sq_SendCreatePassiveObjectPacket(24381, 0, 25, 0, 65);
			}
		}
		break;
	case 10:
		local CQJZaGbs18U = sq_AddDrawOnlyAniFromParent(CQgWeJtPTDfjf, "character/swordman/effect/animation/atbigjang/jump_start_hand.ani", 8, 0, 80);
		changQingATSwordmanMyAnimationS(CQJZaGbs18U, CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 0)*0.01);
		changQingSetFloatSizeATSwordman(CQJZaGbs18U, CQgWeJtPTDfjf.getVar("aniSpeedRate").getFloat(0));
		break;
	case 11:
		if(!CQgWeJtPTDfjf.isMyControlObject()) break;
		if(CQovX68roN == 401)
		{
			CQgWeJtPTDfjf.sq_StartWrite();
			CQgWeJtPTDfjf.sq_WriteDword(SKILL_BIGJANG);
			CQgWeJtPTDfjf.sq_WriteDword(1);
			CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetBonusRateWithPassive(SKILL_BIGJANG, STATE_BIGJANG, 0,1.0));	
			CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetBonusRateWithPassive(SKILL_BIGJANG, STATE_BIGJANG, 1,1.0));	
			CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 0));									
			CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 3));		
			CQgWeJtPTDfjf.sq_WriteDword(CQgWeJtPTDfjf.sq_GetIntData(SKILL_BIGJANG, 16));								
			CQgWeJtPTDfjf.sq_SendCreatePassiveObjectPacket(24381, 0, 8, 0, 80);
		}
		break;
	}
	return true;
}

function onProcCon_BigJang(CQayHlZ4sO)
{
	if(!CQayHlZ4sO) return;
	
}



function ChangQingATSwordmanFun1BigJang(CQ5nUWQJg67U, CQwU1ShqtQaTLA)
{
	local CQZkU1NhZah = CQwU1ShqtQaTLA.readDword();
	if(CQZkU1NhZah == 0)
	{
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5nUWQJg67U, 183), CQwU1ShqtQaTLA.readDword());
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5nUWQJg67U, 181), CQwU1ShqtQaTLA.readDword());
		sq_SetCurrentAttackInfoFromCustomIndex(CQ5nUWQJg67U, 183);

		CQ5nUWQJg67U.getVar().push_vector(CQwU1ShqtQaTLA.readDword());															
		CQ5nUWQJg67U.getVar().push_vector(CQ5nUWQJg67U.getXPos());																	
		CQ5nUWQJg67U.getVar().push_vector(sq_GetDistancePos(CQ5nUWQJg67U.getXPos(), CQ5nUWQJg67U.getDirection(), CQwU1ShqtQaTLA.readDword()));	
		
		if(CQ5nUWQJg67U.isMyControlObject())
			CQ5nUWQJg67U.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQZkU1NhZah == 1)
	{
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5nUWQJg67U, 185), CQwU1ShqtQaTLA.readDword());
		sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(CQ5nUWQJg67U, 182), CQwU1ShqtQaTLA.readDword());
		sq_SetCurrentAttackInfoFromCustomIndex(CQ5nUWQJg67U, 185);

		CQ5nUWQJg67U.getVar().push_vector(CQwU1ShqtQaTLA.readDword());															
		CQ5nUWQJg67U.getVar().push_vector(CQ5nUWQJg67U.getXPos());																	
		CQ5nUWQJg67U.getVar().push_vector(sq_GetDistancePos(CQ5nUWQJg67U.getXPos(), CQ5nUWQJg67U.getDirection(), CQwU1ShqtQaTLA.readDword()));	
		CQ5nUWQJg67U.getVar().push_vector(CQwU1ShqtQaTLA.readDword());	
		
		if(CQ5nUWQJg67U.isMyControlObject())
			CQ5nUWQJg67U.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}


function ChangQingATSwordmanFun3BigJang(CQz61kA1U4DMZ)
{
	local CQWCuweoSm = CQz61kA1U4DMZ.getState();
	switch(CQWCuweoSm)
	{
	case 10:
	case 20:
		if(CQz61kA1U4DMZ.isMyControlObject())
			CQz61kA1U4DMZ.addSetStatePacket(CQWCuweoSm + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQz61kA1U4DMZ.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQz61kA1U4DMZ);
		break;
	}
}


function ChangQingATSwordmanFun7BigJang(CQVSfPkn7GXIXR)
{
	local CQYiSBHfp1Q = CQVSfPkn7GXIXR.getState();
	switch(CQYiSBHfp1Q)
	{
	case 10:
		sq_setCurrentAxisPos(CQVSfPkn7GXIXR, 0, sq_GetUniformVelocity(CQVSfPkn7GXIXR.getVar().get_vector(1), CQVSfPkn7GXIXR.getVar().get_vector(2), sq_GetObjectTime(CQVSfPkn7GXIXR), CQVSfPkn7GXIXR.getCurrentAnimation().getDelaySum(false)));
		break;
	case 20:
		if(CQVSfPkn7GXIXR.getZPos() == 0 && CQVSfPkn7GXIXR.isMyControlObject())
			CQVSfPkn7GXIXR.addSetStatePacket(CQYiSBHfp1Q + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5BigJang(CQSmYguDNn2UA, CQfTVqcyeD)
{
	local CQu8rs6dJNd9 = CQSmYguDNn2UA.getState();
	switch(CQu8rs6dJNd9)
	{
	case 11:
		if(CQfTVqcyeD == 401 && CQSmYguDNn2UA.isMyControlObject())
			sq_flashScreen(CQSmYguDNn2UA,0, 140, 70, 51, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		break;
	}
	return true;
}


function ChangQingATSwordmanFun6BigJang(CQNBCCJVfYOMsM, CQbFrfiPIA, CQFp7nfx38HO, CQgQIEV7bxnyoP)
{
	local CQozTLIZXIB = CQNBCCJVfYOMsM.getState();
    switch(CQozTLIZXIB)
    {
    case 20:
    case 21:
		if(!CQbFrfiPIA.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQNBCCJVfYOMsM,CQbFrfiPIA))
		{
			local CQ29K8qek6rQp = CNSquirrelAppendage.sq_AppendAppendage(CQbFrfiPIA, CQNBCCJVfYOMsM, SKILL_BIGJANG, false, "character/atswordman/4_vegabond/bigjang/ap_bigjang.nut", true);				 
			if(CQ29K8qek6rQp) 
			{
				sq_HoldAndDelayDie(CQbFrfiPIA, CQNBCCJVfYOMsM, true, true, true, 100, 100, ENUM_DIRECTION_NEUTRAL , CQ29K8qek6rQp);
			}
		}
        break;
    }
    return 0;
}


