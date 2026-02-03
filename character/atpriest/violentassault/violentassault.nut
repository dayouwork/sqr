
function checkExecutableSkill_ViolentAssault(CQen8jkRpS)
{
	if (!CQen8jkRpS) return false;
	if(IsOnDepravitySevenSins(CQen8jkRpS)) return false;
	
	if(CQen8jkRpS.getZPos() < CQen8jkRpS.sq_GetIntData(SKILL_VIOLENTASSAULT, 1)) return false;
	local CQPUIQHFN9go = CQen8jkRpS.sq_IsUseSkill(SKILL_VIOLENTASSAULT);
	
	if (CQPUIQHFN9go)
	{
		CQen8jkRpS.sq_IntVectClear();
		CQen8jkRpS.sq_IntVectPush(0);
		CQen8jkRpS.sq_AddSetStatePacket(STATE_VIOLENTASSAULT, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ViolentAssault(CQ9k7OuuerD)
{
	if (!CQ9k7OuuerD) return false;
	if(IsOnDepravitySevenSins(CQ9k7OuuerD)) return false;
	
	return true;
}

function onSetState_ViolentAssault(CQt6IBcY, CQBClR6Bv7, CQvSKmJAOwqj, CQDiqsor3)
{
	if(!CQt6IBcY) return;
	local CQRm3Xv8y4u = CQt6IBcY.sq_GetVectorData(CQvSKmJAOwqj, 0);
	CQt6IBcY.setSkillSubState(CQRm3Xv8y4u);
	local CQiTpdVX = sq_GetSkillLevel(CQt6IBcY, SKILL_VIOLENTASSAULT);

	switch(CQRm3Xv8y4u)
	{
	case 0:
		CQt6IBcY.sq_StopMove();
		CQt6IBcY.sq_SetCurrentAnimation(ANI_ATPRIEST_VIOLENTASSAULT_START_BODY);
		if(IsOnHolyFlame(CQt6IBcY))
			CQt6IBcY.sq_AddStateLayerAnimation(4,CQt6IBcY.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/violentassault_start_body.ani"), 0, 0);
		CQt6IBcY.sq_SetStaticMoveInfo(0, 750, 750, true, 1200, true);
		CQt6IBcY.sq_SetMoveDirection(CQt6IBcY.getDirection(), ENUM_DIRECTION_NEUTRAL);
		sq_SetZVelocity(CQt6IBcY, -750, -1200);
		break;
	case 1:
		CQt6IBcY.sq_SetCurrentAnimation(ANI_ATPRIEST_VIOLENTASSAULT_LOOP_BODY);
		if(IsOnHolyFlame(CQt6IBcY))
			CQt6IBcY.sq_AddStateLayerAnimation(4,CQt6IBcY.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/violentassault_loop_body.ani"), 0, 0);
		CQt6IBcY.sq_SetCurrentAttackInfo(ATK_ATPRIEST_VIOLENTASSAULT);
		local CQ17hbIekH = CQt6IBcY.sq_GetBonusRateWithPassive(SKILL_VIOLENTASSAULT, STATE_VIOLENTASSAULT, 0,1.0);
		CQt6IBcY.sq_SetCurrentAttackBonusRate(CQ17hbIekH);
		break;
	case 2:
		CQt6IBcY.sq_SetCurrentAnimation(ANI_ATPRIEST_VIOLENTASSAULT_END_BODY);
		if(IsOnHolyFlame(CQt6IBcY))
			CQt6IBcY.sq_AddStateLayerAnimation(4,CQt6IBcY.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/violentassault_end_body.ani"), 0, 0);
		
		if(CQt6IBcY.isMyControlObject())
		{
			local CQUBopqlDgkr = CQt6IBcY.sq_GetBonusRateWithPassive(SKILL_VIOLENTASSAULT, STATE_VIOLENTASSAULT, 1,1.0);
			local CQHFgLg58 = CQt6IBcY.sq_GetIntData(SKILL_VIOLENTASSAULT, 0);
			CQt6IBcY.sq_StartWrite();
			CQt6IBcY.sq_WriteDword(SKILL_VIOLENTASSAULT);
			CQt6IBcY.sq_WriteDword(CQHFgLg58);
			CQt6IBcY.sq_WriteDword(CQUBopqlDgkr);
			CQt6IBcY.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		break;
	}
	CQt6IBcY.sq_SetApplyConversionSkill();	
	if(CQRm3Xv8y4u != 1)
		CQt6IBcY.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ViolentAssault(CQjpF7BsEFb)
{
	if(!CQjpF7BsEFb) return;
	if(!CQjpF7BsEFb.isMyControlObject()) return;
	local CQEQbYOq = CQjpF7BsEFb.getSkillSubState();
	switch(CQEQbYOq)
	{
	case 2:
		CQjpF7BsEFb.sq_IntVectClear();
		CQjpF7BsEFb.sq_IntVectPush(1);
		CQjpF7BsEFb.sq_IntVectPush(1);
		CQjpF7BsEFb.sq_IntVectPush(200);
		CQjpF7BsEFb.sq_AddSetStatePacket(6, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	default:
		CQjpF7BsEFb.sq_IntVectClear();
		CQjpF7BsEFb.sq_IntVectPush(CQEQbYOq + 1);
		CQjpF7BsEFb.sq_AddSetStatePacket(STATE_VIOLENTASSAULT, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_ViolentAssault(CQ4zNiljcv)
{
    if(!CQ4zNiljcv) return;
    if(CQ4zNiljcv.getSkillSubState() != 1) return;
    CQ4zNiljcv.sq_IntVectClear();
    CQ4zNiljcv.sq_IntVectPush(2);
    CQ4zNiljcv.sq_AddSetStatePacket(STATE_VIOLENTASSAULT, STATE_PRIORITY_IGNORE_FORCE, true);
}


function po_setCustomData_ViolentAssault(CQQ9tH3JKS5G, CQLN95Gog)
{
	local CQlGPzyntrR = CQQ9tH3JKS5G.getCustomAnimation(2);
	local CQIE9tx1 = CQLN95Gog.readDword() / 100.0;
    CQlGPzyntrR.setImageRateFromOriginal(CQIE9tx1, CQIE9tx1);
    CQlGPzyntrR.setAutoLayerWorkAnimationAddSizeRate(CQIE9tx1);
    sq_SetAttackBoundingBoxSizeRate(CQlGPzyntrR, CQIE9tx1, CQIE9tx1, CQIE9tx1);
    CQQ9tH3JKS5G.setCurrentAnimation(CQlGPzyntrR);
	local CQ7aPF5Dn7 = sq_GetCustomAttackInfo(CQQ9tH3JKS5G, 2);
    sq_SetCurrentAttackBonusRate(CQ7aPF5Dn7, CQLN95Gog.readDword());
	sq_SetCurrentAttackInfo(CQQ9tH3JKS5G, CQ7aPF5Dn7);
	sq_ChangeDrawLayer(CQQ9tH3JKS5G, 2);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VIOLENTASSAULT, po_setCustomData_ViolentAssault);


function po_onEndCurrentAni_ViolentAssault(CQrez2EyAwLT)
{
	if(CQrez2EyAwLT.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQrez2EyAwLT);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VIOLENTASSAULT,po_onEndCurrentAni_ViolentAssault);


function po_onKeyFrameFlag_ViolentAssault(CQAcZTnfT, CQdfwrdV)
{
	if(CQdfwrdV == 400 && CQAcZTnfT.isMyControlObject())
		sq_SetMyShake(CQAcZTnfT, 2, 160);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_VIOLENTASSAULT,po_onKeyFrameFlag_ViolentAssault);

