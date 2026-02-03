
function checkExecutableSkill_BurnAtTheStake(CQMjxhd4SJ)
{
	if (!CQMjxhd4SJ) return false;
	local CQn5XQXE734s = CQMjxhd4SJ.sq_IsUseSkill(SKILL_BURNATTHESTAKE);
	
	if (CQn5XQXE734s)
	{
		CQMjxhd4SJ.sq_IntVectClear();
		CQMjxhd4SJ.sq_IntVectPush(0);
		CQMjxhd4SJ.sq_AddSetStatePacket(STATE_BURNATTHESTAKE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BurnAtTheStake(CQGXxOamq)
{
	if (!CQGXxOamq) return false;
	return true;
}

function onEndState_BurnAtTheStake(CQhAXVUhNFf, CQpuwRMG)
{
	if(!CQhAXVUhNFf) return;
	if(CQpuwRMG != STATE_BURNATTHESTAKE)
	{
		sq_SendMessage(CQhAXVUhNFf, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
		HolyFlameEnergyUse(CQhAXVUhNFf);
	}
}

function onAttack_BurnAtTheStake(CQ3m5mAiab, CQmTaaebRSK, CQJ7kXkM, CQkVJd2S4W)
{
	if(!CQ3m5mAiab || CQkVJd2S4W)	return false;
	local CQaBUbDtnPtt = CQ3m5mAiab.getSkillSubState();
	local CQ5FHpYdA = "character/atpriest/_2inquisitor/burnatthestake/ap_burnatthestake.nut";
	switch(CQaBUbDtnPtt)
	{
	case 2:	
		if(CQmTaaebRSK.isObjectType(17) && sq_IsHoldable(CQ3m5mAiab,CQmTaaebRSK) && !sq_IsFixture(CQmTaaebRSK))
		{
			local CQwpUK7Ckwa = CNSquirrelAppendage.sq_AppendAppendage(CQmTaaebRSK, CQ3m5mAiab, SKILL_BURNATTHESTAKE, false, CQ5FHpYdA, true);
			if(CQwpUK7Ckwa)
			{
				sq_HoldAndDelayDie(CQmTaaebRSK, CQ3m5mAiab, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQwpUK7Ckwa);
				sq_MoveToAppendageForce(CQmTaaebRSK, CQ3m5mAiab, CQ3m5mAiab, 0, -1, 0, 80, true, CQwpUK7Ckwa);
				CQwpUK7Ckwa.getAppendageInfo().setValidTime(6500);
				if(!CQ3m5mAiab.getVar("BurnAtTheStakeDamager").is_obj_vector(CQmTaaebRSK))
					CQ3m5mAiab.getVar("BurnAtTheStakeDamager").push_obj_vector(CQmTaaebRSK);
			}
		}
		break;
	case 5:	
		if(CQmTaaebRSK.isObjectType(17) && sq_IsHoldable(CQ3m5mAiab,CQmTaaebRSK) && !sq_IsFixture(CQmTaaebRSK))
		{
			
		}
		break;
	}
	
	local CQZQ17KO = CQ3m5mAiab.sq_GetBonusRateWithPassive(SKILL_BURNATTHESTAKE, STATE_BURNATTHESTAKE, CQaBUbDtnPtt == 2 ? 0:1,1.0);
	Attack_HolyFlameAdd(CQ3m5mAiab, CQmTaaebRSK, null, CQkVJd2S4W, CQZQ17KO);		
	return true;
}

function onEndCurrentAni_BurnAtTheStake(CQzziYoxV5)
{
	if(!CQzziYoxV5) return;
	if(!CQzziYoxV5.isMyControlObject()) return;
	local CQO9fuv6QqY1 = CQzziYoxV5.getSkillSubState();
	switch(CQO9fuv6QqY1)
	{
	case 7:
		CQzziYoxV5.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQzziYoxV5.sq_IntVectClear();
		CQzziYoxV5.sq_IntVectPush(CQO9fuv6QqY1 + 1);
		CQzziYoxV5.sq_AddSetStatePacket(STATE_BURNATTHESTAKE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_BurnAtTheStake(CQVNSH8IG)
{
	if(!CQVNSH8IG) return;
	local CQYGY5Lw = CQVNSH8IG.getSkillSubState();
	switch(CQYGY5Lw)
	{
	case 2:
		local CQSEVzqTsU = sq_GetCurrentAnimation(CQVNSH8IG);
		local CQfwYthK2Fim = sq_GetDelaySum(CQSEVzqTsU)/2;
		local CQucCDNEt = CQVNSH8IG.sq_GetStateTimer();
		
		local CQMfr2PmZbO = CQVNSH8IG.getVar("BurnAtTheStakePos").get_vector(0);
		local CQn17Tw2 = CQVNSH8IG.getVar("BurnAtTheStakePos").get_vector(1);
		local CQGJIejGS9 = sq_GetUniformVelocity(CQMfr2PmZbO, CQn17Tw2, CQucCDNEt, CQfwYthK2Fim);
		if(CQVNSH8IG.isMovablePos(CQGJIejGS9, CQVNSH8IG.getYPos()))
			sq_setCurrentAxisPos(CQVNSH8IG, 0, CQGJIejGS9);
		break;
	case 3:
		local CQSEVzqTsU = sq_GetCurrentAnimation(CQVNSH8IG);
		local CQfwYthK2Fim = sq_GetDelaySum(CQSEVzqTsU)/2;
		local CQucCDNEt = CQVNSH8IG.sq_GetStateTimer();
		local CQqvKQ5S = sq_GetUniformVelocity(0, 200, CQucCDNEt, CQfwYthK2Fim);
		sq_setCurrentAxisPos(CQVNSH8IG, 2, CQqvKQ5S);
		break;
	case 5:
		local CQSEVzqTsU = sq_GetCurrentAnimation(CQVNSH8IG);
		local CQfwYthK2Fim = sq_GetDelaySum(CQSEVzqTsU)/2;
		local CQucCDNEt = CQVNSH8IG.sq_GetStateTimer();
		local CQqvKQ5S = sq_GetUniformVelocity(200, 0, CQucCDNEt, CQfwYthK2Fim);
		sq_setCurrentAxisPos(CQVNSH8IG, 2, CQqvKQ5S);
		break;
	case 6:
		local CQSEVzqTsU = sq_GetCurrentAnimation(CQVNSH8IG);
		local CQfwYthK2Fim = sq_GetDelaySum(CQSEVzqTsU);
		local CQucCDNEt = CQVNSH8IG.sq_GetStateTimer();
		
		local CQMfr2PmZbO = CQVNSH8IG.getVar("BurnAtTheStakePos").get_vector(1);
		local CQn17Tw2 = CQVNSH8IG.getVar("BurnAtTheStakePos").get_vector(0);
		local CQGJIejGS9 = sq_GetUniformVelocity(CQMfr2PmZbO, CQn17Tw2, CQucCDNEt, CQfwYthK2Fim);
		if(CQVNSH8IG.isMovablePos(CQGJIejGS9, CQVNSH8IG.getYPos()))
			sq_setCurrentAxisPos(CQVNSH8IG, 0, CQGJIejGS9);
		break;
	}
}

function onChangeSkillEffect_BurnAtTheStake(CQDu9l2pF9kC, CQRUOWFjx, CQikzSt2aPb)
{
	if(!CQDu9l2pF9kC) return;
	if(CQRUOWFjx != SKILL_BURNATTHESTAKE) return;
	local CQ16Z1zG = CQikzSt2aPb.readDword();
	
}

function onKeyFrameFlag_BurnAtTheStake(CQUCwjLnWw, CQHSLwpRLK4b)
{
	if (!CQUCwjLnWw) return false;
	local CQjiQPbNh = CQUCwjLnWw.getSkillSubState();
	local CQEo4B9yAqR = sq_GetSkillLevel(CQUCwjLnWw, SKILL_BURNATTHESTAKE);
	switch(CQHSLwpRLK4b)
	{
	case 400:	
		CQUCwjLnWw.sq_PlaySound(CQjiQPbNh == 0 ? "R_PW_BURN_STAKE_01":"R_PW_BURN_STAKE_02");
		return true;
	case 403:	
		if(CQUCwjLnWw.isMyControlObject())
			sq_SetMyShake(CQUCwjLnWw, 7, 130);
		return true;
	case 416:	
		
		return true;
	case 420:	
		
		return true;
	}
	return true;
}



function po_setCustomData_BurnAtTheStake(CQ4qEgZY, CQQljqEBig)
{
    CQ4qEgZY.getVar().push_vector(CQQljqEBig.readDword());	
	
    local CQL9GsjPVU3s = sq_GetCustomAttackInfo(CQ4qEgZY, 45);
    sq_SetCurrentAttackBonusRate(CQL9GsjPVU3s, CQ4qEgZY.getVar().get_vector(0));
    sq_SetCurrentAttackInfo(CQ4qEgZY, CQL9GsjPVU3s);
	setCurrentAnimationFromCutomIndex(CQ4qEgZY, 60);
	
	CQ4qEgZY.setTimeEvent(0, CQQljqEBig.readDword(), 99, false);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BURNATTHESTAKE, po_setCustomData_BurnAtTheStake);


function po_onTimeEvent_BurnAtTheStake(CQlNnCMrl, CQsGGdA8Gf, CQ6EnneZdtPk)
{
    switch(CQsGGdA8Gf)
    {
    case 0:
		CQlNnCMrl.resetHitObjectList();
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BURNATTHESTAKE, po_onTimeEvent_BurnAtTheStake);


function po_onEndCurrentAni_BurnAtTheStake(CQewMEkse)
{
    if(CQewMEkse.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQewMEkse);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BURNATTHESTAKE, po_onEndCurrentAni_BurnAtTheStake);


function po_onAttack_BurnAtTheStake(CQXxyL1l29J, CQxdd8u5, CQtMAvcJOZ, CQBHci6qj)
{
	local CQvaXJJjuw6 = CQXxyL1l29J.getTopCharacter();
	if(CQvaXJJjuw6)
		Attack_HolyFlameAdd(CQvaXJJjuw6, CQxdd8u5, null, CQBHci6qj, CQXxyL1l29J.getVar().get_vector(0));	
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BURNATTHESTAKE, po_onAttack_BurnAtTheStake);


