
function checkExecutableSkill_DemonicLancerSmash(CQaBzdNtG)
{
	if (!CQaBzdNtG) return false;
	local CQ5FOnAccVp = CQaBzdNtG.sq_IsUseSkill(SKILL_DEMONICLANCERSMASH);
	
	if (CQ5FOnAccVp)
	{
		CQaBzdNtG.sq_IntVectClear();
		CQaBzdNtG.sq_IntVectPush(CQaBzdNtG.getState() == 8 ? CQaBzdNtG.getAttackIndex():0);
		CQaBzdNtG.sq_AddSetStatePacket(STATE_DEMONICLANCERSMASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DemonicLancerSmash(CQwpzpx8)
{
	if (!CQwpzpx8) return false;
	return true;
}

function onSetState_DemonicLancerSmash(CQZQZL5P2r, CQzzw8H, CQWd4YulZ, CQVMEicZ)
{
	if(!CQZQZL5P2r) return;
	local CQYHjJ6aAK = CQZQZL5P2r.sq_GetVectorData(CQWd4YulZ, 0);
	CQZQZL5P2r.setSkillSubState(CQYHjJ6aAK);
	local CQSJH5a = sq_GetSkillLevel(CQZQZL5P2r, SKILL_DEMONICLANCERSMASH);
	local CQfshxU4o = CQZQZL5P2r.sq_GetIntData(SKILL_IMPACTSMASH, 4)*0.01;
	
	CQZQZL5P2r.sq_StopMove();
	switch(CQYHjJ6aAK)
	{
	case 0:
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][0]);	
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_SMASHA);
		
		CQZQZL5P2r.sq_PlaySound("R_DL_SMASH");
		if(CQZQZL5P2r.sq_GetInputDirection(0) == CQZQZL5P2r.getDirection()) break;
		
		CQZQZL5P2r.sq_SetStaticMoveInfo(0, -300, -300, false);	
		CQZQZL5P2r.sq_SetMoveDirection(CQZQZL5P2r.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 1:
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][1]);
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_SMASHB);
		
		CQZQZL5P2r.sq_PlaySound("R_DL_SMASH");
		break;
	case 2:
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][2]);
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_SMASHC);
		
		CQZQZL5P2r.sq_PlaySound("SMASH_C");
		if(CQZQZL5P2r.sq_GetInputDirection(0) == CQZQZL5P2r.getDirection()) break;
		
		CQZQZL5P2r.sq_SetStaticMoveInfo(0, -300, -300, false);	
		CQZQZL5P2r.sq_SetMoveDirection(CQZQZL5P2r.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 10:
		if(CQZQZL5P2r.isMyControlObject()) CQZQZL5P2r.sq_IsEnterSkillLastKeyUnits(SKILL_DEMONICLANCERSMASH);
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][3]);	
		CQZQZL5P2r.getVar("DemonicLancerSmashNextSub").clear_vector();
		CQZQZL5P2r.getVar("DemonicLancerSmashNextSub").push_vector(CQZQZL5P2r.sq_GetVectorData(CQWd4YulZ, 1));
		break;
	case 11:
		CQZQZL5P2r.sq_PlaySound("R_DL_SMASH");
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][4]);	
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_IMPACTSMASH);
		CQZQZL5P2r.sq_SetCurrentAttackBonusRate(CQZQZL5P2r.sq_GetBonusRateWithPassive(SKILL_IMPACTSMASH, -1, 0,1.0));
		
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQZQZL5P2r), CQfshxU4o, CQfshxU4o, CQfshxU4o);
	
		if(CQZQZL5P2r.sq_GetInputDirection(0) != CQZQZL5P2r.getDirection()) break;
		CQZQZL5P2r.sq_SetStaticMoveInfo(0, 600, 600, false);	
		CQZQZL5P2r.sq_SetMoveDirection(CQZQZL5P2r.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 12:
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][5]);	
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_IMPACTSMASHLONG);
		CQZQZL5P2r.sq_SetCurrentAttackBonusRate(CQZQZL5P2r.sq_GetBonusRateWithPassive(SKILL_IMPACTSMASH, -1, 0,1.0));
		
		sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQZQZL5P2r), CQfshxU4o, CQfshxU4o, CQfshxU4o);
		sq_CreateDrawOnlyObject(CQZQZL5P2r, "character/demoniclancer/effect/animation/impactsmash/impactsmash_att_slash.ani", 1, true).getCurrentAnimation().setImageRateFromOriginal(CQfshxU4o, CQfshxU4o);
		
		if(CQZQZL5P2r.sq_GetInputDirection(0) != CQZQZL5P2r.getDirection()) break;
		
		CQZQZL5P2r.sq_SetStaticMoveInfo(0, 600, 600, false);	
		CQZQZL5P2r.sq_SetMoveDirection(CQZQZL5P2r.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	case 13:
		CQZQZL5P2r.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_DEMONICLANCERSMASH][6]);	
		CQZQZL5P2r.sq_SetCurrentAttackInfo(ATK_9_IMPACTSMASHDOOMGLAIVE);
		CQZQZL5P2r.sq_SetCurrentAttackBonusRate(CQZQZL5P2r.sq_GetBonusRateWithPassive(SKILL_IMPACTSMASH, -1, 0,1.0));
		
		if(CQZQZL5P2r.sq_GetInputDirection(0) != CQZQZL5P2r.getDirection()) break;
		
		CQZQZL5P2r.sq_SetStaticMoveInfo(0, 600, 600, false);	
		CQZQZL5P2r.sq_SetMoveDirection(CQZQZL5P2r.getDirection(), ENUM_DIRECTION_NEUTRAL);
		break;
	}
	
	if(CQYHjJ6aAK < 10)
	{
		sq_SetZVelocity(CQZQZL5P2r, -100,200);
		CQZQZL5P2r.applyBasicAttackUp(sq_GetCurrentAttackInfo(CQZQZL5P2r), 8);
		CQZQZL5P2r.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	}
	
	local CQurGyfHBHs = "character/demoniclancer/1_duelist/demoniclancersmash/ap_demoniclancersmash.nut";
	local CQMYnFVm = CQZQZL5P2r.sq_GetSkillLevel(SKILL_IMPACTSMASH);
	local CQnRM3IhHi = sq_GetLevelData(CQZQZL5P2r, SKILL_IMPACTSMASH, 2, CQMYnFVm);
	local CQUxYPbqcI7 = CNSquirrelAppendage.sq_AppendAppendage(CQZQZL5P2r, CQZQZL5P2r, SKILL_IMPACTSMASH,false, CQurGyfHBHs, false);
	CQUxYPbqcI7.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQZQZL5P2r), SKILL_IMPACTSMASH, CQMYnFVm);
	CQUxYPbqcI7.sq_SetValidTime(CQnRM3IhHi);
	CQUxYPbqcI7.setEnableIsBuff(true); 
	CNSquirrelAppendage.sq_Append(CQUxYPbqcI7, CQZQZL5P2r, CQZQZL5P2r, true);
	
	local CQE4ZxxFbu = sq_GetLevelData(CQZQZL5P2r, SKILL_IMPACTSMASH, 3, CQMYnFVm)/10;
	local CQXMqOaRG = sq_GetLevelData(CQZQZL5P2r, SKILL_IMPACTSMASH, 4, CQMYnFVm);
	local CQR5zm4fe = sq_GetLevelData(CQZQZL5P2r, SKILL_VETERAN, 12, sq_GetSkillLevel(CQZQZL5P2r, SKILL_VETERAN));
	local CQAq38eB9 = CQUxYPbqcI7.sq_getChangeStatus("IMPACTSMASH");
	if(!CQAq38eB9)
	{
		CQAq38eB9 = CQUxYPbqcI7.sq_AddChangeStatus("IMPACTSMASH",CQZQZL5P2r, CQZQZL5P2r, 0, 6, true, CQE4ZxxFbu );
		CQAq38eB9 = CQUxYPbqcI7.sq_AddChangeStatus("IMPACTSMASH",CQZQZL5P2r, CQZQZL5P2r, 0, 13, false, CQXMqOaRG );
		CQAq38eB9 = CQUxYPbqcI7.sq_AddChangeStatus("IMPACTSMASH",CQZQZL5P2r, CQZQZL5P2r, 0, 10, false, CQR5zm4fe);
	}
	else
	{
		CQAq38eB9.clearParameter();
		CQAq38eB9.addParameter(6, true, CQE4ZxxFbu.tofloat());
		CQAq38eB9.addParameter(13, false, CQXMqOaRG.tofloat());
		CQAq38eB9.addParameter(10, false, CQR5zm4fe.tofloat());
	}
}

function onKeyFrameFlag_DemonicLancerSmash(CQdlpY5AwcL, CQy8giHY)
{
	if (!CQdlpY5AwcL) return false;
	local CQNNFJu9Y6 = sq_GetSkillLevel(CQdlpY5AwcL, SKILL_DEMONICLANCERSMASH);
	local CQbGg5Y = CQdlpY5AwcL.sq_GetIntData(SKILL_IMPACTSMASH, 4)*0.01;
	CQdlpY5AwcL.sq_StopMove();
	switch(CQy8giHY)
	{
	case 403:
		sq_CreateDrawOnlyObject(CQdlpY5AwcL, "character/demoniclancer/effect/animation/impactsmash/impactsmash_att2_slash2.ani", 1, true).getCurrentAnimation().setImageRateFromOriginal(CQbGg5Y, CQbGg5Y);
		sq_CreateDrawOnlyObject(CQdlpY5AwcL, "character/demoniclancer/effect/animation/impactsmash/impactsmash_att2_boom.ani", 1, true).getCurrentAnimation().setImageRateFromOriginal(CQbGg5Y, CQbGg5Y);
		sq_CreateDrawOnlyObject(CQdlpY5AwcL, "character/demoniclancer/effect/animation/impactsmash/impactsmash_att2_slash2_2.ani", 1, true).getCurrentAnimation().setImageRateFromOriginal(CQbGg5Y, CQbGg5Y);
		return true;
	case 402:
		if(CQdlpY5AwcL.isMyControlObject())	sq_SetMyShake(CQdlpY5AwcL, 3, 50);
		return true;
	case 404:
		if(CQdlpY5AwcL.isMyControlObject())	sq_SetMyShake(CQdlpY5AwcL, 6, 50);
		return true;
	case 401:
		if(CQdlpY5AwcL.isMyControlObject())	sq_SetMyShake(CQdlpY5AwcL, 8, 50);
		return true;
	}
	return true;
}

function onEndState_DemonicLancerSmash(CQFEFx7rh, CQgwbtKzy4I)
{
	if(!CQFEFx7rh) return;
	local CQoxBFmZ = CQFEFx7rh.getSkillSubState();
	if(CQoxBFmZ != 12 && CQoxBFmZ != 11) return;
	
	local CQJdt3RsUp = 100.0/CQFEFx7rh.sq_GetIntData(SKILL_IMPACTSMASH, 4).tofloat();
	sq_SetAttackBoundingBoxSizeRate(sq_GetCurrentAnimation(CQFEFx7rh), CQJdt3RsUp, CQJdt3RsUp, CQJdt3RsUp);
	
}

function onEndCurrentAni_DemonicLancerSmash(CQkM9TVQS)
{
	if(!CQkM9TVQS) return;
	if(!CQkM9TVQS.isMyControlObject()) return;
	CQkM9TVQS.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

