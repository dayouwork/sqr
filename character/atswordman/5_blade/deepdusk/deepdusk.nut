
function checkExecutableSkill_DeepDusk(CQfDot92LeE9H)
{
	if (!CQfDot92LeE9H) return false;
	local CQuogFZonL = CQfDot92LeE9H.sq_IsUseSkill(SKILL_DEEPDUSK);
	
	if (CQuogFZonL)
	{
		CQfDot92LeE9H.sq_AddSetStatePacket(STATE_DEEPDUSK, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DeepDusk(CQGpo2EnA5DJ)
{
	if (!CQGpo2EnA5DJ) return false;
	return true;
}

function onSetState_DeepDusk(CQhQgTnR6Qc, CQpzFrNFoJZys, CQ39vAPyBh, CQqNBMwfwU2T)
{
	if(!CQhQgTnR6Qc) return;
	local CQKGtjjBHGu9oF = sq_GetSkillLevel(CQhQgTnR6Qc, SKILL_DEEPDUSK);

	CQhQgTnR6Qc.sq_StopMove();
	CQhQgTnR6Qc.sq_PlaySound("R_SW_DEEPDUSK");
	CQhQgTnR6Qc.sq_SetCurrentAnimation(ATSWORDMAN_ANI_DEEPDUSKBODY_BODY);
	CQhQgTnR6Qc.getVar("licenseInfo").clear_vector();
	CQhQgTnR6Qc.getVar("licenseInfo").push_vector(CQhQgTnR6Qc.sq_GetBonusRateWithPassive(SKILL_DEEPDUSK, STATE_DEEPDUSK, 0,1.0));
	Body5Blade(CQhQgTnR6Qc, "DEEPDUSKBODY_BODY");
	sq_AddDrawOnlyAniFromParent(CQhQgTnR6Qc, "character/swordman/effect/animation/atdeepdusk/back_02.ani", 0, 0, 0);
	sq_AddDrawOnlyAniFromParent(CQhQgTnR6Qc, "character/swordman/effect/animation/atdeepdusk/fronta_00.ani", 0, 0, 0);
	sq_AddDrawOnlyAniFromParent(CQhQgTnR6Qc, "character/swordman/effect/animation/atdeepdusk/frontb_04.ani", 0, 0, 0);
	
	CQhQgTnR6Qc.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	if(!CQhQgTnR6Qc.isMyControlObject()) return;
	sq_flashScreen(CQhQgTnR6Qc,50, 100, 100, 76, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
	sq_SetMyShake(CQhQgTnR6Qc, 5, 250);
	if(CQhQgTnR6Qc.isMyControlObject())
	{
		CQhQgTnR6Qc.sq_StartWrite();
		CQhQgTnR6Qc.sq_WriteDword(SKILL_DEEPDUSK);
		CQhQgTnR6Qc.sq_WriteDword(CQhQgTnR6Qc.sq_GetBonusRateWithPassive(SKILL_DEEPDUSK, STATE_DEEPDUSK, 0,1.0));	
		CQhQgTnR6Qc.sq_WriteDword(CQhQgTnR6Qc.sq_GetIntData(SKILL_DEEPDUSK, 0));									
		CQhQgTnR6Qc.sq_SendCreatePassiveObjectPacket(24381, 0, 150, 0, 78);
	}
}

function onEndCurrentAni_DeepDusk(CQTE9Q1PfR9)
{
	if(!CQTE9Q1PfR9) return;
	if(!CQTE9Q1PfR9.isMyControlObject()) return;
	CQTE9Q1PfR9.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_DeepDusk(CQswPOScsyIJp)
{
	if(!CQswPOScsyIJp) return;
	
}



function ChangQingATSwordmanFun1DeepDusk(CQ6x8Vc82D, CQedOR6ZvdHA)
{
	local CQXMzmJeZWbiyu = sq_GetCustomAttackInfo(CQ6x8Vc82D, 194);
	sq_SetCurrentAttackBonusRate(CQXMzmJeZWbiyu, CQedOR6ZvdHA.readDword());
	sq_SetCurrentAttackInfo(CQ6x8Vc82D, CQXMzmJeZWbiyu);
	setCurrentAnimationFromCutomIndex(CQ6x8Vc82D, 369);
	changQingATSwordmanMyAnimationS(CQ6x8Vc82D, CQedOR6ZvdHA.readDword()*0.01);
}


function ChangQingATSwordmanFun3DeepDusk(CQxHZailjPV)
{
	if(CQxHZailjPV.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQxHZailjPV);
}
