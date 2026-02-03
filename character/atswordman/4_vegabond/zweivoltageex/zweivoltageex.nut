
function checkExecutableSkill_ZweiVoltageEx(CQrWsApbFt)
{
	if (!CQrWsApbFt) return false;
	if(CQrWsApbFt.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 3) != 0)	
	{
		local CQCvkNbMxApn = CQrWsApbFt.getVar("zweiVoltageExObject").get_obj_vector(0);
		CQCvkNbMxApn = sq_GetCNRDObjectToCollisionObject(CQCvkNbMxApn);
		if(CQCvkNbMxApn)
		{
			CQCvkNbMxApn.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			return false;
		}
	}
	
	local CQdgJh9Sa8Rkao = CQrWsApbFt.sq_IsUseSkill(SKILL_ZWEIVOLTAGEEX);
	if (CQdgJh9Sa8Rkao)
	{
		CQrWsApbFt.sq_IntVectClear();
		CQrWsApbFt.sq_IntVectPush(CQrWsApbFt.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 3) != 0 ? 10:0);	
		CQrWsApbFt.sq_AddSetStatePacket(STATE_ZWEIVOLTAGEEX, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ZweiVoltageEx(CQy3kQOt1rA7u)
{
	if (!CQy3kQOt1rA7u) return false;
	return true;
}

function onSetState_ZweiVoltageEx(CQN4JIQdWZ, CQbZmVjCL6L1, CQFP1fMOgQmKr5, CQgyiUAxPKM)
{
	if(!CQN4JIQdWZ) return;
	local CQonRae65jyuW = CQN4JIQdWZ.sq_GetVectorData(CQFP1fMOgQmKr5, 0);
	CQN4JIQdWZ.setSkillSubState(CQonRae65jyuW);
	local CQ2jDZ5Lim = sq_GetSkillLevel(CQN4JIQdWZ, SKILL_ZWEIVOLTAGEEX);

	CQN4JIQdWZ.sq_StopMove();
	CQN4JIQdWZ.sq_ZStop();
	switch(CQonRae65jyuW)
	{
	case 0:
		CQN4JIQdWZ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ZWEIVOLTAGEHORIZONSLASH);
		CQN4JIQdWZ.getVar("extraRate").setFloat(0, 0.0);
		
		CQN4JIQdWZ.getVar("pos").clear_vector();
		CQN4JIQdWZ.getVar("pos").push_vector(CQN4JIQdWZ.getXPos());
		CQN4JIQdWZ.getVar("pos").push_vector(CQN4JIQdWZ.getYPos());
		break;
	case 1:
		CQN4JIQdWZ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ZWEIVOLTAGEVERTICALCAST);
		local CQm6Y9HwVGsz = CQN4JIQdWZ.getVar("pos").get_vector(0);
		local CQJCSbuTlgjdQK = CQN4JIQdWZ.getVar("pos").get_vector(1);
		sq_MoveToNearMovablePos(CQN4JIQdWZ, CQm6Y9HwVGsz, CQJCSbuTlgjdQK, 180, CQN4JIQdWZ.getXPos(), CQN4JIQdWZ.getYPos(), CQN4JIQdWZ.getZPos(), 100, -1, 3);
		break;
	case 2:
		CQN4JIQdWZ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ZWEIVOLTAGEVERTICAL);
		
		if(!CQN4JIQdWZ.isMyControlObject()) break;
		sq_flashScreen(CQN4JIQdWZ,50, 100, 50, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		sq_SetMyShake(CQN4JIQdWZ, 10, 100);
		
		
		CQN4JIQdWZ.sq_StartWrite();
		CQN4JIQdWZ.sq_WriteDword(SKILL_ZWEIVOLTAGEEX);
		CQN4JIQdWZ.sq_WriteDword(1);
		CQN4JIQdWZ.sq_WriteDword(CQN4JIQdWZ.sq_GetBonusRateWithPassive(SKILL_ZWEIVOLTAGEEX, STATE_ZWEIVOLTAGEEX, 1,1.0));	
		CQN4JIQdWZ.sq_WriteDword(CQN4JIQdWZ.sq_GetBonusRateWithPassive(SKILL_ZWEIVOLTAGEEX, STATE_ZWEIVOLTAGEEX, 2,1.0));	
		CQN4JIQdWZ.sq_WriteDword(CQN4JIQdWZ.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 4));											
		CQN4JIQdWZ.sq_WriteFloat(CQN4JIQdWZ.getVar("aniSpeedRate").getFloat(0));
		CQN4JIQdWZ.sq_SendCreatePassiveObjectPacket(24381, 0, 100, -1, 69 - CQN4JIQdWZ.getZPos());
		break;
	case 10:	
		CQN4JIQdWZ.sq_SetCurrentAnimation(ATSWORDMAN_ANI_ZWEIVOLTAGEHORIZONSLASH);
		CQN4JIQdWZ.getVar("extraRate").setFloat(0, 0.0);
		break;
	}
	changQingSetAnimationATSwordman(CQN4JIQdWZ, "extraRate");
}

function onEndCurrentAni_ZweiVoltageEx(CQkSYoc3GnF)
{
	if(!CQkSYoc3GnF) return;
	if(!CQkSYoc3GnF.isMyControlObject()) return;
	local CQaiVK6EdDvLz = CQkSYoc3GnF.getSkillSubState();
	switch(CQaiVK6EdDvLz)
	{
	case 2:
	case 10:
		CQkSYoc3GnF.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQkSYoc3GnF.sq_IntVectClear();
		CQkSYoc3GnF.sq_IntVectPush(CQaiVK6EdDvLz + 1);
		CQkSYoc3GnF.sq_AddSetStatePacket(STATE_ZWEIVOLTAGEEX, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_ZweiVoltageEx(CQ5mW7Jmed)
{
	if(!CQ5mW7Jmed) return;
	local CQwT7cmg2twu = CQ5mW7Jmed.getSkillSubState();
	switch(CQwT7cmg2twu)
	{
	case 2:
		sq_setCurrentAxisPos(CQ5mW7Jmed, 2, sq_GetUniformVelocity(180, 0, CQ5mW7Jmed.sq_GetStateTimer(), sq_GetCurrentAnimation(CQ5mW7Jmed).getDelaySum(0, 0)));
		break;
	}
}

function onKeyFrameFlag_ZweiVoltageEx(CQZ7IuRGvA3qjJ, CQzVlGViZ8o)
{
	if (!CQZ7IuRGvA3qjJ) return false;
	local CQODL4IRhefdT = sq_GetSkillLevel(CQZ7IuRGvA3qjJ, SKILL_ZWEIVOLTAGEEX);
	local CQ8olzqNyZ = CQZ7IuRGvA3qjJ.getSkillSubState();
	switch(CQ8olzqNyZ)
	{
	case 0:
	case 10:
		if(CQzVlGViZ8o == 412)
		{
			if(!CQZ7IuRGvA3qjJ.isMyControlObject()) break;
			sq_flashScreen(CQZ7IuRGvA3qjJ,50, 100, 50, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
			sq_SetMyShake(CQZ7IuRGvA3qjJ, 5, 50);
			
			
			CQZ7IuRGvA3qjJ.sq_StartWrite();
			CQZ7IuRGvA3qjJ.sq_WriteDword(SKILL_ZWEIVOLTAGEEX);
			CQZ7IuRGvA3qjJ.sq_WriteDword(0);
			CQZ7IuRGvA3qjJ.sq_WriteDword(CQZ7IuRGvA3qjJ.sq_GetBonusRateWithPassive(SKILL_ZWEIVOLTAGEEX, STATE_ZWEIVOLTAGEEX, 0,1.0));	
			CQZ7IuRGvA3qjJ.sq_WriteDword(CQZ7IuRGvA3qjJ.sq_GetBonusRateWithPassive(SKILL_ZWEIVOLTAGEEX, STATE_ZWEIVOLTAGEEX, 2,1.0));	
			CQZ7IuRGvA3qjJ.sq_WriteDword(CQZ7IuRGvA3qjJ.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 4));										
			CQZ7IuRGvA3qjJ.sq_WriteDword(CQZ7IuRGvA3qjJ.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 3));										
			CQZ7IuRGvA3qjJ.sq_WriteFloat(CQZ7IuRGvA3qjJ.getVar("aniSpeedRate").getFloat(0));
			CQZ7IuRGvA3qjJ.sq_SendCreatePassiveObjectPacket(24381, 0, 119, -1, 62);
		}
		break;
	}
	return true;
}

function onProcCon_ZweiVoltageEx(CQWqKWgS66l4)
{
	if(!CQWqKWgS66l4) return;
	if(CQWqKWgS66l4.getSkillSubState() == 10 && CQWqKWgS66l4.sq_GetIntData(SKILL_ZWEIVOLTAGEEX, 3) != 0 && sq_GetCurrentFrameIndex(CQWqKWgS66l4) >= 24)
		CQWqKWgS66l4.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}




function ChangQingATSwordmanFun1ZweiVoltageEx(CQVQqDDYmQKXgp, CQfz32W9DJUS8)
{
	local CQu9pklCzj = CQfz32W9DJUS8.readDword();
	if(CQu9pklCzj == 0)
	{
		local CQMNge3WEmWw = sq_GetCustomAttackInfo(CQVQqDDYmQKXgp, 179);
		sq_SetCurrentAttackBonusRate(CQMNge3WEmWw, CQfz32W9DJUS8.readDword());
		sq_SetCurrentAttackInfo(CQVQqDDYmQKXgp, CQMNge3WEmWw);
		
		CQVQqDDYmQKXgp.getVar().push_vector(CQfz32W9DJUS8.readDword());				
		CQVQqDDYmQKXgp.getVar().push_vector(CQfz32W9DJUS8.readDword());				
		CQVQqDDYmQKXgp.getVar().push_vector(CQfz32W9DJUS8.readDword());				
		CQVQqDDYmQKXgp.getVar("speedRate").setFloat(0, CQfz32W9DJUS8.readFloat());
		
		local CQnHFAGzMG6c46 = CQVQqDDYmQKXgp.getTopCharacter();
		if(CQnHFAGzMG6c46)
		{
			CQnHFAGzMG6c46.getVar("zweiVoltageExObject").clear_obj_vector();
			CQnHFAGzMG6c46.getVar("zweiVoltageExObject").push_obj_vector(CQVQqDDYmQKXgp);
		}
		
		if(CQVQqDDYmQKXgp.isMyControlObject())
			CQVQqDDYmQKXgp.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQu9pklCzj == 1)
	{
		local CQMNge3WEmWw = sq_GetCustomAttackInfo(CQVQqDDYmQKXgp, 179);
		sq_SetCurrentAttackBonusRate(CQMNge3WEmWw, CQfz32W9DJUS8.readDword());
		sq_SetCurrentAttackInfo(CQVQqDDYmQKXgp, CQMNge3WEmWw);

		CQVQqDDYmQKXgp.getVar().push_vector(CQfz32W9DJUS8.readDword());				
		CQVQqDDYmQKXgp.getVar().push_vector(CQfz32W9DJUS8.readDword());				
		CQVQqDDYmQKXgp.getVar("speedRate").setFloat(0, CQfz32W9DJUS8.readFloat());
		
		if(CQVQqDDYmQKXgp.isMyControlObject())
			CQVQqDDYmQKXgp.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
	}
	else if(CQu9pklCzj == 2)
	{
		local CQMNge3WEmWw = sq_GetCustomAttackInfo(CQVQqDDYmQKXgp, 178);
		sq_SetCurrentAttackBonusRate(CQMNge3WEmWw, CQfz32W9DJUS8.readDword());
		sq_SetCurrentAttackInfo(CQVQqDDYmQKXgp, CQMNge3WEmWw);
		
		setCurrentAnimationFromCutomIndex(CQVQqDDYmQKXgp, 345);
		changQingATSwordmanMyAnimationS(CQVQqDDYmQKXgp, CQfz32W9DJUS8.readDword()*0.01);
		
		if(!CQVQqDDYmQKXgp.isMyControlObject()) return;
		sq_flashScreen(CQVQqDDYmQKXgp,50, 300, 200, 204, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		sq_SetMyShake(CQVQqDDYmQKXgp, 15, 300);
	}
}


function ChangQingATSwordmanFun4ZweiVoltageEx(CQocbqZQbDDXMH, CQ2fBIEkOdc, CQm1tVnK4tXpH)
{
	switch(CQ2fBIEkOdc)
	{
	case 0:
		if(CQocbqZQbDDXMH.isMyControlObject())
			CQocbqZQbDDXMH.addSetStatePacket(CQocbqZQbDDXMH.getState() + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun3ZweiVoltageEx(CQJJ9fdpuC)
{
	local CQksPUXjC82Y = CQJJ9fdpuC.getState();
	switch(CQksPUXjC82Y)
	{
	case 10:
	case 12:
	case 20:
	case 22:
		if(CQJJ9fdpuC.isMyControlObject())
			CQJJ9fdpuC.addSetStatePacket(CQksPUXjC82Y + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQJJ9fdpuC.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQJJ9fdpuC);
		break;
	}
}


function ChangQingATSwordmanFun7ZweiVoltageEx(CQarxaw2TeugSp)
{
	local CQ5YOZjFFZ9 = CQarxaw2TeugSp.getState();
	switch(CQ5YOZjFFZ9)
	{
	case 11:
		local CQwRz91n96OCD = CQarxaw2TeugSp.getVar().get_vector(2) != 0 ? 6500:5000
		if(CQarxaw2TeugSp.getCurrentAnimation().getCurrentTime() > CQwRz91n96OCD && CQarxaw2TeugSp.isMyControlObject())
			CQarxaw2TeugSp.addSetStatePacket(CQ5YOZjFFZ9 + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
}


function ChangQingATSwordmanFun5ZweiVoltageEx(CQZ2ZvSRaQ, CQzKworN1JHG)
{
	local CQOI5KTyYjbsOi = CQZ2ZvSRaQ.getState();
	switch(CQOI5KTyYjbsOi)
	{
	case 22:
		CQZ2ZvSRaQ.sq_PlaySound(CQzKworN1JHG == 403 ? "CROSS_SWORD_CHANGE":"CROSS_SWORD_FINISH");
		break;
	}
	return true;
}


function ChangQingATSwordmanFun6ZweiVoltageEx(CQ8PE6JYLmB, CQWyjci9hGrbP, CQVnHuYPtR, CQfjjG7r5up7yL)
{
	local CQu5G4KzUDg = CQ8PE6JYLmB.getState();
    switch(CQu5G4KzUDg)
    {
    case 10:
    case 20:
		if(!CQWyjci9hGrbP.isObjectType(17)) return 0;
		if(sq_IsHoldable(CQ8PE6JYLmB,CQWyjci9hGrbP))
		{
			local CQMXnzoZSdSHi = CQ8PE6JYLmB.getTopCharacter();
			if(CQMXnzoZSdSHi)
			{
				local CQnAMWgslW = CQ8PE6JYLmB.getDirection() == 0 ? (CQWyjci9hGrbP.getXPos() + 100):(CQWyjci9hGrbP.getXPos() - 100);
				CQMXnzoZSdSHi.getVar("pos").set_vector(0, CQnAMWgslW);
				CQMXnzoZSdSHi.getVar("pos").set_vector(1, CQWyjci9hGrbP.getYPos());
			}
			local CQGuuDBQpC4W = CNSquirrelAppendage.sq_AppendAppendage(CQWyjci9hGrbP, CQ8PE6JYLmB, SKILL_ZWEIVOLTAGEEX, false, "character/atswordman/4_vegabond/zweivoltageex/ap_zweivoltageex.nut", true);				 
			if(CQGuuDBQpC4W) 
				sq_HoldAndDelayDie(CQWyjci9hGrbP, CQ8PE6JYLmB, true, true, true, 150, 150, ENUM_DIRECTION_NEUTRAL , CQGuuDBQpC4W);
		}
        break;
    }
    return 0;
}



