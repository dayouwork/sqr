
function checkExecutableSkill_ClawBlade(CQPoEFjC2w)
{
	if (!CQPoEFjC2w) return false;
	local CQ9qj3Mrvs7jaj = CQPoEFjC2w.sq_IsUseSkill(SKILL_CLAWBLADE);
	
	if (CQ9qj3Mrvs7jaj)
	{
		CQPoEFjC2w.sq_IntVectClear();
		CQPoEFjC2w.sq_IntVectPush(0);
		CQPoEFjC2w.sq_AddSetStatePacket(STATE_CLAWBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ClawBlade(CQduiPKS5B)
{
	if (!CQduiPKS5B) return false;
	return true;
}


function onSetState_ClawBlade(CQbe9xo6CKhtP7, CQEksO9wvXKVR, CQCctmWwhrGgI, CQwOl8GTshpiM)
{
	if(!CQbe9xo6CKhtP7) return;
	local CQZyKYy4gi = CQbe9xo6CKhtP7.sq_GetVectorData(CQCctmWwhrGgI, 0);
	CQbe9xo6CKhtP7.setSkillSubState(CQZyKYy4gi);
	local CQznqixHtNSx = sq_GetSkillLevel(CQbe9xo6CKhtP7, SKILL_CLAWBLADE);

	CQbe9xo6CKhtP7.sq_StopMove();
	switch(CQZyKYy4gi)
	{
	case 0:
		CQbe9xo6CKhtP7.sq_PlaySound("SW_CLAWBLADE");
		CQbe9xo6CKhtP7.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CLAWBLADE1);
		CQbe9xo6CKhtP7.getVar("ClawBladeDamager").clear_obj_vector();	
		CQbe9xo6CKhtP7.getVar("ClawBlade").setBool(0, false);
		
		if(CQbe9xo6CKhtP7.isMyControlObject() && sq_GetSkillLevel(CQbe9xo6CKhtP7, SKILL_DEVILSWORDTECH) > 0)	
		{
			CQbe9xo6CKhtP7.sq_StartWrite();
			CQbe9xo6CKhtP7.sq_WriteDword(SKILL_CLAWBLADE);
			CQbe9xo6CKhtP7.sq_WriteDword(0);
			CQbe9xo6CKhtP7.sq_WriteDword(CQbe9xo6CKhtP7.sq_GetBonusRateWithPassive(SKILL_CLAWBLADE, STATE_CLAWBLADE, 0, CQbe9xo6CKhtP7.sq_GetLevelData(SKILL_DEVILSWORDTECH, 5, sq_GetSkillLevel(CQbe9xo6CKhtP7, SKILL_DEVILSWORDTECH))*0.01));	
			CQbe9xo6CKhtP7.sq_WriteDword(CQbe9xo6CKhtP7.sq_GetIntData(SKILL_CLAWBLADE, 8)*CQbe9xo6CKhtP7.sq_GetIntData(SKILL_CLAWBLADE, 0) + 300);
			CQbe9xo6CKhtP7.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	case 1:
		CQbe9xo6CKhtP7.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CLAWBLADE2);
		for(local CQOj3HZmZfxYC7 = 0; CQOj3HZmZfxYC7 < CQbe9xo6CKhtP7.getVar("ClawBladeDamager").get_obj_vector_size(); CQOj3HZmZfxYC7++)
		{
			local CQ85p5EhUyL = CQbe9xo6CKhtP7.getVar("ClawBladeDamager").get_obj_vector(CQOj3HZmZfxYC7);
			CQ85p5EhUyL = sq_GetCNRDObjectToActiveObject(CQ85p5EhUyL);
			if(!CQ85p5EhUyL) continue;
			if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ85p5EhUyL, "character/atswordman/3_demonslayer/clawblade/ap_clawbladehold.nut"))
			{
				local CQWX3xnHSVm5V = CNSquirrelAppendage.sq_AppendAppendage(CQ85p5EhUyL, CQbe9xo6CKhtP7, SKILL_CLAWBLADE, false, "character/atswordman/3_demonslayer/clawblade/ap_clawbladehold.nut", true);
				if(!CQWX3xnHSVm5V) continue;
				sq_HoldAndDelayDie(CQ85p5EhUyL, CQbe9xo6CKhtP7, true, true, false, 150, 150, CQbe9xo6CKhtP7.getDirection(), CQWX3xnHSVm5V);
				sq_MoveToAppendageForce(CQ85p5EhUyL, CQbe9xo6CKhtP7, CQbe9xo6CKhtP7, 250, 0, 100, 300, true, CQWX3xnHSVm5V,true);
			}
		}
		break;
	case 2:
		CQbe9xo6CKhtP7.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CLAWBLADEENDATTACK_BODY);	
		break;
	}
	CQbe9xo6CKhtP7.sq_SetCurrentAttackInfo(CQZyKYy4gi == 2 ? ATSWORDMAN_ATK_CLAWBLADE4:ATSWORDMAN_ATK_CLAWBLADE1);
	CQbe9xo6CKhtP7.sq_SetCurrentAttackBonusRate(CQbe9xo6CKhtP7.sq_GetBonusRateWithPassive(SKILL_CLAWBLADE, STATE_CLAWBLADE, 0,1.0));
	CQbe9xo6CKhtP7.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ClawBlade(CQVAotdi7x)
{
	if(!CQVAotdi7x) return;
	if(!CQVAotdi7x.isMyControlObject()) return;
	local CQYugFXbpryD = CQVAotdi7x.getSkillSubState();
	switch(CQYugFXbpryD)
	{
	case 0:
		if(CQVAotdi7x.getVar("ClawBladeDamager").get_obj_vector_size() == 0)
			CQVAotdi7x.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		else
		{
			CQVAotdi7x.sq_IntVectClear();
			CQVAotdi7x.sq_IntVectPush(1);
			CQVAotdi7x.sq_AddSetStatePacket(STATE_CLAWBLADE, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	case 1:
	case 2:
		CQVAotdi7x.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onKeyFrameFlag_ClawBlade(CQSUF3aMNX8EL6, CQfmbqkSxls)
{
	if (!CQSUF3aMNX8EL6) return false;
	if(CQfmbqkSxls > 1)
		CQSUF3aMNX8EL6.resetHitObjectList();
	return true;
}

function onAttack_ClawBlade(CQuTNI1tHajYO, CQM7tCSdfL, CQnV9frCIkv5, CQGDtUTO3pCCEL)
{
	if(!CQuTNI1tHajYO) return false;
	local CQ3o9E2xb1w = CQuTNI1tHajYO.getSkillSubState();
	CQuTNI1tHajYO.getVar("ClawBladeDamager").push_obj_vector(CQM7tCSdfL);
	
	switch(CQ3o9E2xb1w)
	{
	case 0:
		if(!sq_IsGrabable(CQuTNI1tHajYO, CQM7tCSdfL))	
			CQuTNI1tHajYO.getVar("ClawBlade").setBool(0, true);
		
		if(sq_IsHoldable(CQuTNI1tHajYO,CQM7tCSdfL) && sq_IsGrabable(CQuTNI1tHajYO,CQM7tCSdfL) && !sq_IsFixture(CQM7tCSdfL) && !CNSquirrelAppendage.sq_IsAppendAppendage(CQM7tCSdfL, "character/atswordman/3_demonslayer/clawblade/ap_clawbladehold.nut"))
		{
			local CQqqOZi6Xh = CNSquirrelAppendage.sq_AppendAppendage(CQM7tCSdfL, CQuTNI1tHajYO, SKILL_CLAWBLADE, false, "character/atswordman/3_demonslayer/clawblade/ap_clawbladehold.nut", true);
			if(CQqqOZi6Xh)
			{
				sq_HoldAndDelayDie(CQM7tCSdfL, CQuTNI1tHajYO, true, true, false, 100, 100, ENUM_DIRECTION_NEUTRAL, CQqqOZi6Xh);
				sq_MoveToAppendageForce(CQM7tCSdfL, CQuTNI1tHajYO, CQuTNI1tHajYO, 250, 0, 0, 100, true, CQqqOZi6Xh,true);
			}
		}
		if(sq_GetSkillLevel(CQuTNI1tHajYO, SKILL_DEVILSWORDTECH) > 0)	
		{
			local CQKzz9YLkioe = CQuTNI1tHajYO.getVar("clawBladeObject").get_obj_vector(0);
			CQKzz9YLkioe = sq_GetCNRDObjectToCollisionObject(CQKzz9YLkioe);
			if(!CQKzz9YLkioe) break;
			local CQqqOZi6Xh = CNSquirrelAppendage.sq_AppendAppendage(CQM7tCSdfL, CQKzz9YLkioe, SKILL_CLAWBLADE, false, "character/atswordman/3_demonslayer/clawblade/ap_clawblade.nut", true);
			if(CQqqOZi6Xh)
			{
				local CQaNwoKT8Y = CQuTNI1tHajYO.sq_GetIntData(SKILL_CLAWBLADE, 8);
				local CQ5G5KpKQylk = CQuTNI1tHajYO.sq_GetIntData(SKILL_CLAWBLADE, 0);
				CQqqOZi6Xh.getAppendageInfo().setValidTime(CQaNwoKT8Y*CQ5G5KpKQylk);
				local CQwEQ6bEMVK8mZ = CQM7tCSdfL.getCurrentAnimation() ? sq_GetObjectHeight(CQM7tCSdfL)/2:20;
				local CQZw4cBmcxU = sq_AddDrawOnlyAniFromParent(CQM7tCSdfL, "passiveobject/changqing_751675335_new/atswordman/animation/atclawblade/devilswordtech/atclawblade_devilswordtechforce.ani", 0, 0, CQwEQ6bEMVK8mZ);
				sq_moveWithParent(CQM7tCSdfL, CQZw4cBmcxU);
				destroyObjectByVar(CQqqOZi6Xh, "pool");
				CQqqOZi6Xh.getVar("pool").push_obj_vector(CQZw4cBmcxU);
				CQqqOZi6Xh.getVar("info").clear_vector();
				CQqqOZi6Xh.getVar("info").push_vector(CQaNwoKT8Y);
			}
		}
		break;
	}
}


function ChangQingATSwordmanFun1ClawBlade(CQzxEyO2arNHq, CQOdjGQGRX)
{
	local CQ8MH4hiWllt = CQOdjGQGRX.readDword();
	if(CQ8MH4hiWllt == 0)
	{
		local CQWHnlNRLaJnbL = sq_GetCustomAttackInfo(CQzxEyO2arNHq, 131);
		sq_SetCurrentAttackBonusRate(CQWHnlNRLaJnbL, CQOdjGQGRX.readDword());
		sq_SetCurrentAttackInfo(CQzxEyO2arNHq, CQWHnlNRLaJnbL);
		CQzxEyO2arNHq.getVar().push_vector(CQOdjGQGRX.readDword());
		
		local CQVaMWPNnKn = CQzxEyO2arNHq.getParent();
		if(!CQVaMWPNnKn) return;
		CQVaMWPNnKn.getVar("clawBladeObject").clear_obj_vector();
		CQVaMWPNnKn.getVar("clawBladeObject").push_obj_vector(CQzxEyO2arNHq);
	}
	
}


function ChangQingATSwordmanFun7ClawBlade(CQYsuDzSAkB8U)
{
	if(CQYsuDzSAkB8U.isMyControlObject() && sq_GetObjectTime(CQYsuDzSAkB8U) > CQYsuDzSAkB8U.getVar().get_vector(0))
		sq_SendDestroyPacketPassiveObject(CQYsuDzSAkB8U);
}
