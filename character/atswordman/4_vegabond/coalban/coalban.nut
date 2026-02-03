
function checkExecutableSkill_CoalBan(CQMr6W3uSj)
{
	if (!CQMr6W3uSj) return false;
	local CQnYaDFv7oZ1 = CQMr6W3uSj.sq_IsUseSkill(SKILL_COALBAN);
	
	if (CQnYaDFv7oZ1)
	{
		CQMr6W3uSj.getVar("CoalBan").clear_vector();
		CQMr6W3uSj.getVar("CoalBan").push_vector(CQMr6W3uSj.sq_GetIntData(SKILL_COALBAN, 0));
		CQMr6W3uSj.getVar("CoalBan").push_vector(0);
		CQMr6W3uSj.getVar("CoalBan").push_vector(0);
		CQMr6W3uSj.sq_IntVectClear();
		CQMr6W3uSj.sq_IntVectPush(CQMr6W3uSj.getState() == 6 ? 10:0);
		CQMr6W3uSj.sq_AddSetStatePacket(STATE_COALBAN, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_CoalBan(CQUe2QeiFOg8s)
{
	if (!CQUe2QeiFOg8s) return false;
	return true;
}

function onSetState_CoalBan(CQEnuLUVJiH8, CQPY8TScTEp, CQ1kMfdxBqnNW, CQypPKo7i9UvG)
{
	if(!CQEnuLUVJiH8) return;
	local CQNQz6ROVW = CQEnuLUVJiH8.sq_GetVectorData(CQ1kMfdxBqnNW, 0);
	CQEnuLUVJiH8.setSkillSubState(CQNQz6ROVW);
	local CQbzZcVelPW5 = sq_GetSkillLevel(CQEnuLUVJiH8, SKILL_COALBAN);

	CQEnuLUVJiH8.sq_StopMove();
	CQEnuLUVJiH8.sq_ZStop();
	switch(CQNQz6ROVW)
	{
	case 0:
		CQEnuLUVJiH8.getVar("extraRate").setFloat(0, CQEnuLUVJiH8.sq_GetIntData(SKILL_COALBAN, 13)*0.01 - 1.0);
		CQEnuLUVJiH8.sq_PlaySound("SW_COAL_BAN");
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANCAST);
		break;
	case 1:	
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANLEFT);
		sq_Rewind(CQEnuLUVJiH8.getCurrentAnimation());
		
		break;
	case 2: 
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANRIGHT);
		break;
	case 10:
		CQEnuLUVJiH8.getVar("extraRate").setFloat(0, CQEnuLUVJiH8.sq_GetIntData(SKILL_COALBAN, 13)*0.01 - 1.0);
		CQEnuLUVJiH8.sq_PlaySound("SW_COAL_BAN");
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANCASTJUMP);
		break;
	case 11: 
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANLEFTJUMP);
		sq_Rewind(CQEnuLUVJiH8.getCurrentAnimation());
		
		break;
	case 12: 
		CQEnuLUVJiH8.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COALBANRIGHTJUMP);
		break;
	}
	changQingSetAnimationATSwordman(CQEnuLUVJiH8, "extraRate");
}

function onEndCurrentAni_CoalBan(CQF9wuIlG76VAt)
{
	if(!CQF9wuIlG76VAt) return;
	if(!CQF9wuIlG76VAt.isMyControlObject()) return;
	local CQgNZGqLdea = CQF9wuIlG76VAt.getSkillSubState();
	switch(CQgNZGqLdea)
	{
	case 0:
	case 10:
		CQF9wuIlG76VAt.sq_IntVectClear();
		CQF9wuIlG76VAt.sq_IntVectPush(CQF9wuIlG76VAt.getVar("CoalBan").get_vector(1) == 0 ? (CQgNZGqLdea > 9 ? 11:1):(CQgNZGqLdea > 9 ? 12:2));
		CQF9wuIlG76VAt.sq_AddSetStatePacket(STATE_COALBAN, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		local CQoGQ4gaeLhES = CQF9wuIlG76VAt.getVar("CoalBan").get_vector(0);
		CQF9wuIlG76VAt.getVar("CoalBan").set_vector(0, CQoGQ4gaeLhES - 1);
		if(CQoGQ4gaeLhES == 0)
		{
			if(CQF9wuIlG76VAt.getZPos() > 0)
			{
				CQF9wuIlG76VAt.sq_IntVectClear();
				CQF9wuIlG76VAt.sq_IntVectPush(1);
				CQF9wuIlG76VAt.sq_IntVectPush(0);
				CQF9wuIlG76VAt.sq_IntVectPush(0);
				CQF9wuIlG76VAt.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
			}
			else
				CQF9wuIlG76VAt.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		}
		else
		{
			CQF9wuIlG76VAt.sq_IntVectClear();
			CQF9wuIlG76VAt.sq_IntVectPush(CQF9wuIlG76VAt.getVar("CoalBan").get_vector(1) == 0 ? (CQgNZGqLdea > 10 ? 11:1):(CQgNZGqLdea > 10 ? 11:2));	
			CQF9wuIlG76VAt.sq_AddSetStatePacket(STATE_COALBAN, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}

function onKeyFrameFlag_CoalBan(CQ2H4zBq25, CQmaEWt3Yqcv)
{
	if (!CQ2H4zBq25) return false;
	local CQJejDzHLJZhIW = sq_GetSkillLevel(CQ2H4zBq25, SKILL_COALBAN);
	local CQkcH14ohhQ = CQ2H4zBq25.getSkillSubState();
	local CQaRnkGgyU28W = sq_GetCurrentFrameIndex(CQ2H4zBq25);
	if(CQaRnkGgyU28W < 3)
	{
		local CQ52MeyM6F = CQ2H4zBq25.getVar("CoalBan").get_vector(2)%3;
		if(CQ2H4zBq25.getZPos() == 0)
			sq_AddDrawOnlyAniFromParent(CQ2H4zBq25, "passiveobject/changqing_751675335_new/atswordman/animation/atcoalban/dust.ani", 200 + CQ52MeyM6F*200, 0, 0);
		if(CQaRnkGgyU28W == 2)
		{
			if(!CQ2H4zBq25.isMyControlObject()) return true;
			local CQQKnPxDmR9 = CQ2H4zBq25.getVar("CoalBan").get_vector(2);
			CQ2H4zBq25.getVar("CoalBan").set_vector(2, CQQKnPxDmR9 + 1);
		}
		if(!CQ2H4zBq25.isMyControlObject()) return true;
		CQ2H4zBq25.sq_StartWrite();
		CQ2H4zBq25.sq_WriteDword(SKILL_COALBAN);
		CQ2H4zBq25.sq_WriteDword(CQaRnkGgyU28W);										
		CQ2H4zBq25.sq_WriteDword(CQkcH14ohhQ);										
		CQ2H4zBq25.sq_WriteDword(CQ2H4zBq25.getVar("CoalBan").get_vector(2));			
		CQ2H4zBq25.sq_WriteDword(CQ2H4zBq25.sq_GetBonusRateWithPassive(SKILL_COALBAN, STATE_COALBAN, 0,1.0));	
		CQ2H4zBq25.sq_WriteDword(CQ2H4zBq25.sq_GetIntData(SKILL_COALBAN, 1));									
		CQ2H4zBq25.sq_WriteDword(CQ2H4zBq25.sq_GetIntData(SKILL_COALBAN, 2));									
		CQ2H4zBq25.sq_SendCreatePassiveObjectPacket(24381, 0, CQkcH14ohhQ < 10 ? 50:70, 0, CQkcH14ohhQ < 10 ? 73:45);
	}
	return true;
}

function onProcCon_CoalBan(CQLIMNZbDbOIw)
{
	if(!CQLIMNZbDbOIw) return;
	
	if(CQLIMNZbDbOIw.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQLIMNZbDbOIw.getDirection()))
		CQLIMNZbDbOIw.getVar("CoalBan").set_vector(1, 0);
	else if(CQLIMNZbDbOIw.sq_GetInputDirection(0) == CQLIMNZbDbOIw.getDirection())
		CQLIMNZbDbOIw.getVar("CoalBan").set_vector(1, 1);
	
		sq_SetKeyxEnable(CQLIMNZbDbOIw, E_JUMP_COMMAND, true);
	if(sq_IsEnterCommand(CQLIMNZbDbOIw, E_JUMP_COMMAND))
		CQLIMNZbDbOIw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
	
}


function ChangQingATSwordmanFun1CoalBan(CQlWuhEdzS, CQIvdqnSE9Hn)
{
	local CQ7gAIdtMWbTU5 = CQIvdqnSE9Hn.readDword();
	local CQr3cVCxrPB = CQIvdqnSE9Hn.readDword();
	local CQALCfsCK7rNm = CQIvdqnSE9Hn.readDword();
	
	local CQdOrUkOvw5J = sq_GetCustomAttackInfo(CQlWuhEdzS, 171);
	sq_SetCurrentAttackBonusRate(CQdOrUkOvw5J, CQIvdqnSE9Hn.readDword());
	sq_SetCurrentAttackInfo(CQlWuhEdzS, CQdOrUkOvw5J);

	CQlWuhEdzS.getVar().push_vector(CQIvdqnSE9Hn.readDword());	
	CQlWuhEdzS.getVar().push_vector(CQlWuhEdzS.getXPos());			
	CQlWuhEdzS.getVar().push_vector(CQ7gAIdtMWbTU5);					
	CQlWuhEdzS.getVar().push_vector(CQr3cVCxrPB);					
	CQlWuhEdzS.getVar().push_vector(CQALCfsCK7rNm);					
	
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getXPos());
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getYPos());
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getZPos());
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getXPos());
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getYPos());
	CQlWuhEdzS.getVar("pos").push_vector(CQlWuhEdzS.getZPos());
		
	setCurrentAnimationFromCutomIndex(CQlWuhEdzS, 337);
	CQlWuhEdzS.sq_SetMoveParticle("particle/coalban.ptl", 0.0, CQr3cVCxrPB > 10 ? -45.0:0.0);	
	sq_SetSpeedToMoveParticle(CQlWuhEdzS, 0, 2000);
	changQingATSwordmanMyAnimationS(CQlWuhEdzS, CQIvdqnSE9Hn.readDword()*0.01);
	CQlWuhEdzS.getVar("angle").setFloat(0, 0.0);
	CQlWuhEdzS.setTimeEvent(0, 20, 0, true);
	if(CQ7gAIdtMWbTU5 == 0 && CQr3cVCxrPB > 10)
		CQlWuhEdzS.setCustomRotate(true, sq_ToRadian(-45.0));
}


function ChangQingATSwordmanFun3CoalBan(CQytXE1wOLpITr)
{
	if(CQytXE1wOLpITr.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQytXE1wOLpITr);
}


function ChangQingATSwordmanFun4CoalBan(CQNbeZS645R, CQbh69rLuqSUl, CQFjsvTECH)
{
	switch(CQbh69rLuqSUl)
	{
	case 0:
		sq_AddDrawOnlyAniFromParent(CQNbeZS645R, "passiveobject/changqing_751675335_new/atswordman/animation/atcoalban/tail.ani", 0, 0, 0).setCustomRotate(true, CQNbeZS645R.getVar("angle").getFloat(0));
		break;
	}
	return false;	
}


function ChangQingATSwordmanFun7CoalBan(CQg5ko2kThL8)
{
	if(!CQg5ko2kThL8) return;
	if(CQg5ko2kThL8.getVar().get_vector(2) != 0)
		changeObjectSin_CoalBan(CQg5ko2kThL8);
	if(!CQg5ko2kThL8.isMyControlObject()) return;
	local CQoCJKi3FUmfhx = CQg5ko2kThL8.getVar().get_vector(0);
	if(abs(CQg5ko2kThL8.getXPos() - CQg5ko2kThL8.getVar().get_vector(1))> CQoCJKi3FUmfhx)
		sq_SendDestroyPacketPassiveObject(CQg5ko2kThL8);
}
