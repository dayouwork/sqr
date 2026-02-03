
function checkExecutableSkill_JudgmentBlow(CQYzILiWoK)
{
	if (!CQYzILiWoK) return false;
	local CQS9T7YxB = CQYzILiWoK.sq_IsUseSkill(SKILL_JUDGMENTBLOW);
	
	if (CQS9T7YxB)
	{
		CQYzILiWoK.sq_IntVectClear();
		CQYzILiWoK.sq_IntVectPush(0);
		CQYzILiWoK.sq_AddSetStatePacket(STATE_JUDGMENTBLOW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_JudgmentBlow(CQfNsYCCwmZ)
{
	if (!CQfNsYCCwmZ) return false;
	return true;
}

function onEndState_JudgmentBlow(CQuGTisI, CQMEKHmwfg)
{
	if(!CQuGTisI) return;
	if(CQMEKHmwfg != STATE_CROSSOFPUNISHMENT)
		HolyFlameEnergyUse(CQuGTisI);
}

function onAttack_JudgmentBlow(CQnwm5R6Inum, CQGc2xVL3, CQhfotOEydI, CQpRgFlk)
{
	if(!CQnwm5R6Inum || CQpRgFlk)	return false;
	if(!IsOnHolyFlame(CQnwm5R6Inum)) 	return false;
	local CQ32F233kA = CQnwm5R6Inum.getSkillSubState();
	local CQqKRTFGD8bZ = CQnwm5R6Inum.sq_GetBonusRateWithPassive(SKILL_JUDGMENTBLOW, STATE_JUDGMENTBLOW, 1,1.0);
	Attack_HolyFlameAdd(CQnwm5R6Inum, CQGc2xVL3, CQhfotOEydI, CQpRgFlk, CQqKRTFGD8bZ);		
	return true;
}

function onEndCurrentAni_JudgmentBlow(CQKIDrtU7)
{
	if(!CQKIDrtU7) return;
	if(!CQKIDrtU7.isMyControlObject()) return;
	CQKIDrtU7.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_JudgmentBlow(CQTWvAzgqOe, CQsvBM4N, CQ6gtjpuxQ)
{
	if(!CQTWvAzgqOe) return;
	if(CQsvBM4N != SKILL_JUDGMENTBLOW) return;
	local CQe38QbvaJRR = CQ6gtjpuxQ.readDword();
	
}

function onKeyFrameFlag_JudgmentBlow(CQXLOO9NR, CQxOzBXAWmz)
{
	if (!CQXLOO9NR) return false;
	local CQPtORaW = sq_GetSkillLevel(CQXLOO9NR, SKILL_JUDGMENTBLOW);
	switch(CQxOzBXAWmz)
	{
	case 405:	
		CQXLOO9NR.sq_PlaySound("JUDGMENT_BLOW");
		local CQ9bzmU9nR = IsOnHolyFlame(CQXLOO9NR) ? "character/priest/effect/animation/atjudgmentblow/atjudgmentblow_att2_02.ani":
		"character/priest/effect/animation/atjudgmentblow/atjudgmentblow_att1_01.ani";
		sq_AddDrawOnlyAniFromParent(CQXLOO9NR, CQ9bzmU9nR, 0 ,0 ,0);
		sq_CreateDrawOnlyObject(CQXLOO9NR, "character/priest/effect/animation/atjudgmentblow/atjudgmentblow_stone_6.ani", 2, true);
		if(CQXLOO9NR.isMyControlObject())
		{
			local CQvjLaMXA = CQXLOO9NR.sq_GetBonusRateWithPassive(SKILL_JUDGMENTBLOW, STATE_JUDGMENTBLOW, 1,1.0);
			local CQS5QXAITDt = CQXLOO9NR.sq_GetIntData(SKILL_JUDGMENTBLOW, 0);		
			CQXLOO9NR.sq_StartWrite();
			CQXLOO9NR.sq_WriteDword(SKILL_JUDGMENTBLOW);
			CQXLOO9NR.sq_WriteDword(CQvjLaMXA);
			CQXLOO9NR.sq_WriteDword(IsOnHolyFlame(CQXLOO9NR) ? 0:4);
			CQXLOO9NR.sq_WriteDword(CQS5QXAITDt);
			CQXLOO9NR.sq_SendCreatePassiveObjectPacket(24382, 0, 185, 0, 0);
			sq_SetMyShake(CQXLOO9NR, 5, 300);
			sq_flashScreen(CQXLOO9NR,0, 120, 80, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
		}
		return true;
	case 406:	
		
		return true;
	}
	return true;
}

function onProcCon_JudgmentBlow(CQfX4dezid8v)
{
	if(!CQfX4dezid8v) return;
	if(CQfX4dezid8v.getZPos() == 0)
		onForceUse_HolyFlame(CQfX4dezid8v);
}



function po_setCustomData_JudgmentBlow(CQuAEbk5V, CQMuhp1KQAj)
{
	local CQnUGLSQ = CQMuhp1KQAj.readDword();
	CQuAEbk5V.getVar().push_vector(CQnUGLSQ);
    local CQGmh7cjce = sq_GetCustomAttackInfo(CQuAEbk5V, 42);
	if(CQMuhp1KQAj.readDword() == 0)
		CQGmh7cjce.setElement(ENUM_ELEMENT_FIRE);
    sq_SetCurrentAttackBonusRate(CQGmh7cjce, CQnUGLSQ);
    sq_SetCurrentAttackInfo(CQuAEbk5V, CQGmh7cjce);
	local CQhTGY72sZCa = CQuAEbk5V.getCustomAnimation(57);
    local CQp7nuKp2 = CQMuhp1KQAj.readDword()/100.0;
    CQhTGY72sZCa.setImageRateFromOriginal(CQp7nuKp2, CQp7nuKp2);
    CQhTGY72sZCa.setAutoLayerWorkAnimationAddSizeRate(CQp7nuKp2);
    sq_SetAttackBoundingBoxSizeRate(CQhTGY72sZCa, CQp7nuKp2, CQp7nuKp2, CQp7nuKp2);
    CQuAEbk5V.setCurrentAnimation(CQhTGY72sZCa);
	sq_ChangeDrawLayer(CQuAEbk5V, 2);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_JUDGMENTBLOW, po_setCustomData_JudgmentBlow);


function po_onEndCurrentAni_JudgmentBlow(CQ3VNHoUtQ3)
{
    if(CQ3VNHoUtQ3.isMyControlObject())
        sq_SendDestroyPacketPassiveObject(CQ3VNHoUtQ3);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_JUDGMENTBLOW, po_onEndCurrentAni_JudgmentBlow);


function po_onAttack_JudgmentBlow(CQqDykvR, CQKodw8Fjj, CQTqAPIuSmPV, CQslcNqf7)
{
	local CQ69PggBmRJ = CQqDykvR.getTopCharacter();
	if(CQ69PggBmRJ)
		Attack_HolyFlameAdd(CQ69PggBmRJ, CQKodw8Fjj, CQTqAPIuSmPV, CQslcNqf7, CQqDykvR.getVar().get_vector(0));		
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_JUDGMENTBLOW, po_onAttack_JudgmentBlow);


