
function checkExecutableSkill_MountainCrash(CQzrB4i9M9MUg)
{
	if (!CQzrB4i9M9MUg) return false;
	
	if(CQzrB4i9M9MUg.getZPos() < CQzrB4i9M9MUg.sq_GetIntData(SKILL_MOUNTAINCRASH, 2) && (sq_GetSkillLevel(CQzrB4i9M9MUg, SKILL_BLUNTMASTERY) < 1 || CQzrB4i9M9MUg.getWeaponSubType() != 2))
		return false;
	
	local CQOYtzfXrr = CQzrB4i9M9MUg.sq_IsUseSkill(SKILL_MOUNTAINCRASH);
	if (CQOYtzfXrr)
	{
		CQzrB4i9M9MUg.sq_IntVectClear();
		CQzrB4i9M9MUg.sq_IntVectPush((CQzrB4i9M9MUg.getWeaponSubType() == 2 && CQzrB4i9M9MUg.getZPos() == 0) ? 2:0);
		CQzrB4i9M9MUg.sq_AddSetStatePacket(STATE_MOUNTAINCRASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_MountainCrash(CQ8R8WCIKOl8)
{
	if (!CQ8R8WCIKOl8) return false;
	return true;
}

function onSetState_MountainCrash(CQY2WDszg7Jf9Z, CQSK82q5PwU24, CQfIOkgK5K, CQuWzeBQn4WA)
{
	if(!CQY2WDszg7Jf9Z) return;
	local CQMvLPWjCq6iMc = CQY2WDszg7Jf9Z.sq_GetVectorData(CQfIOkgK5K, 0);
	CQY2WDszg7Jf9Z.setSkillSubState(CQMvLPWjCq6iMc);
	local CQngQNl2THE = sq_GetSkillLevel(CQY2WDszg7Jf9Z, SKILL_MOUNTAINCRASH);
	CQY2WDszg7Jf9Z.sq_StopMove();
	CQY2WDszg7Jf9Z.sq_ZStop();
	
	if(CQMvLPWjCq6iMc != 0)
	{
		CQY2WDszg7Jf9Z.sq_PlaySound("SW_NEAR_BLOW");
		CQY2WDszg7Jf9Z.sq_SetCurrentAnimation(CQMvLPWjCq6iMc == 1 ? ATSWORDMAN_ANI_MOUNTAINCRASH:ATSWORDMAN_ANI_MOUNTAINCRASHBLUNT);
		ChangQingMagicSword(CQY2WDszg7Jf9Z, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQMvLPWjCq6iMc == 1 ? ATSWORDMAN_ANI_MOUNTAINCRASH:ATSWORDMAN_ANI_MOUNTAINCRASHBLUNT]);
		BodyCalldaimus(CQY2WDszg7Jf9Z, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQMvLPWjCq6iMc == 1 ? ATSWORDMAN_ANI_MOUNTAINCRASH:ATSWORDMAN_ANI_MOUNTAINCRASHBLUNT]);
		CQY2WDszg7Jf9Z.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_MOUNTAINCRASH);
		CQY2WDszg7Jf9Z.sq_SetCurrentAttackBonusRate(CQY2WDszg7Jf9Z.sq_GetBonusRateWithPassive(SKILL_MOUNTAINCRASH, STATE_MOUNTAINCRASH, 0,1.0));
		
		if(CQMvLPWjCq6iMc == 1)
			CQY2WDszg7Jf9Z.setTimeEvent(0, sq_GetCurrentAnimation(CQY2WDszg7Jf9Z).getDelaySum(0, 2)/CQY2WDszg7Jf9Z.sq_GetIntData(SKILL_MOUNTAINCRASH, 1), CQY2WDszg7Jf9Z.sq_GetIntData(SKILL_MOUNTAINCRASH, 1), false);
	}
	else
	{
		CQY2WDszg7Jf9Z.sq_SetCurrentAnimation(ATSWORDMAN_ANI_MOUNTAINCRASHHOLD);
		ChangQingMagicSword(CQY2WDszg7Jf9Z, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_MOUNTAINCRASHHOLD]);
		BodyCalldaimus(CQY2WDszg7Jf9Z, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_MOUNTAINCRASHHOLD]);
		CQY2WDszg7Jf9Z.getVar("pos").clear_vector();
		CQY2WDszg7Jf9Z.getVar("pos").push_vector(CQY2WDszg7Jf9Z.getZPos());
	}
	CQY2WDszg7Jf9Z.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onTimeEvent_MountainCrash(CQG34h3pFghxH, CQhLQqFn9n, CQpO3ItRwFc2)
{
	if(!CQG34h3pFghxH) return;
	CQG34h3pFghxH.resetHitObjectList();
}

function onEndCurrentAni_MountainCrash(CQ3ypVzF1fZZS9)
{
	if(!CQ3ypVzF1fZZS9) return;
	if(!CQ3ypVzF1fZZS9.isMyControlObject()) return;
	local CQqnhfLuYtQ = CQ3ypVzF1fZZS9.getSkillSubState();
	switch(CQqnhfLuYtQ)
	{
	case 1:
	case 2:
		CQ3ypVzF1fZZS9.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ3ypVzF1fZZS9.sq_IntVectClear();
		CQ3ypVzF1fZZS9.sq_IntVectPush(CQqnhfLuYtQ + 1);
		CQ3ypVzF1fZZS9.sq_AddSetStatePacket(STATE_MOUNTAINCRASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_MountainCrash(CQKjGUEfIA2iD)
{
	if(!CQKjGUEfIA2iD) return;
	local CQT5nEnBh9 = CQKjGUEfIA2iD.getSkillSubState();
	switch(CQT5nEnBh9)
	{
	case 1:
		local CQsXNZdAyr9x = sq_GetCurrentFrameIndex(CQKjGUEfIA2iD);
		local CQ6Ay9XcZOIfO7 = sq_GetCurrentAnimation(CQKjGUEfIA2iD);
		local CQeSNva8U6T = CQ6Ay9XcZOIfO7.getDelaySum(0, 1);
		local CQXiyojXSwH5P = CQKjGUEfIA2iD.sq_GetStateTimer();
		local CQxmdKMelK = sq_GetUniformVelocity(CQKjGUEfIA2iD.getVar("pos").get_vector(0), 0, CQXiyojXSwH5P, CQeSNva8U6T);
		sq_setCurrentAxisPos(CQKjGUEfIA2iD, 2, CQxmdKMelK);
		break;
	}
}

function onKeyFrameFlag_MountainCrash(CQPTP6Alp4VF, CQ97xce5NqrEaX)
{
	if (!CQPTP6Alp4VF) return false;
	local CQvVXukseH5eu = sq_GetSkillLevel(CQPTP6Alp4VF, SKILL_MOUNTAINCRASH);
	switch(CQ97xce5NqrEaX)
	{
	case 403:
		CQPTP6Alp4VF.setTimeEvent(0, sq_GetCurrentAnimation(CQPTP6Alp4VF).getDelaySum(3, 4)/CQPTP6Alp4VF.sq_GetIntData(SKILL_MOUNTAINCRASH, 1), CQPTP6Alp4VF.sq_GetIntData(SKILL_MOUNTAINCRASH, 1), false);
		break;
	case 1:
	case 402:
		if(CQPTP6Alp4VF.isMyControlObject())
		{
			local CQDDeG2qJg = 1.0 + sq_GetLevelData(CQPTP6Alp4VF, SKILL_BLUNTMASTERY, 0, sq_GetSkillLevel(CQPTP6Alp4VF, SKILL_BLUNTMASTERY))*0.01;
			CQPTP6Alp4VF.sq_StartWrite();
			CQPTP6Alp4VF.sq_WriteDword(SKILL_MOUNTAINCRASH);
			CQPTP6Alp4VF.sq_WriteDword((CQPTP6Alp4VF.sq_GetBonusRateWithPassive(SKILL_MOUNTAINCRASH, STATE_MOUNTAINCRASH, 1,1.0)*CQDDeG2qJg).tointeger());	
			CQPTP6Alp4VF.sq_WriteDword(CQPTP6Alp4VF.sq_GetLevelData(SKILL_MOUNTAINCRASH, 2, CQvVXukseH5eu));		
			CQPTP6Alp4VF.sq_SendCreatePassiveObjectPacket(24381, 0, 120, 0, 0);
		}
		break;
	}
	return true;
}

function onProcCon_MountainCrash(CQRo64ijRnRh)
{
	if(!CQRo64ijRnRh) return;
	useDrawSwordSkillCount(CQRo64ijRnRh, CQRo64ijRnRh.getCurrentSkillIndex());	
}


function ChangQingATSwordmanFun1MountainCrash(CQiQwlYJOFS5WY, CQ1z5W7o4fx)
{
	local CQU9aDKnutLFv = sq_GetCustomAttackInfo(CQiQwlYJOFS5WY, 2);
	sq_SetAddWeaponDamage(CQU9aDKnutLFv, true);
	sq_SetCurrentAttackBonusRate(CQU9aDKnutLFv, CQ1z5W7o4fx.readDword());
	sq_SetCurrentAttackInfo(CQiQwlYJOFS5WY, CQU9aDKnutLFv);
	
	local CQHNk1o1XA = CQiQwlYJOFS5WY.getCustomAnimation(3);
	local CQjGHkvDk9Me = CQ1z5W7o4fx.readDword() / 100.0;
	CQHNk1o1XA.setImageRateFromOriginal(CQjGHkvDk9Me, CQjGHkvDk9Me);
	CQHNk1o1XA.setAutoLayerWorkAnimationAddSizeRate(CQjGHkvDk9Me);
	sq_SetAttackBoundingBoxSizeRate(CQHNk1o1XA, CQjGHkvDk9Me, CQjGHkvDk9Me, CQjGHkvDk9Me);
	CQiQwlYJOFS5WY.setCurrentAnimation(CQHNk1o1XA);
	sq_AddDrawOnlyAniFromParent(CQiQwlYJOFS5WY, "passiveobject/changqing_751675335_new/atswordman/animation/atmountaincrash/mountaincrashdust.ani", 0 ,0 ,0);
	
}


function ChangQingATSwordmanFun3MountainCrash(CQEEUeVbDryvzd)
{
	if(CQEEUeVbDryvzd.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQEEUeVbDryvzd);
}

