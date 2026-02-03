
function checkExecutableSkill_LambFence(CQqKDalXZX)
{
	if (!CQqKDalXZX) return false;
	local CQKIYX3 = CQqKDalXZX.sq_IsUseSkill(SKILL_LAMBFENCE);
	
	if (CQKIYX3)
	{
		CQqKDalXZX.sq_IntVectClear();
		CQqKDalXZX.sq_IntVectPush(0);
		CQqKDalXZX.sq_AddSetStatePacket(STATE_LAMBFENCE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LambFence(CQTWVdFlS)
{
	if (!CQTWVdFlS) return false;
	return true;
}

function onSetState_LambFence(CQsvYbt57LY, CQ6gVpxa, CQe3WL5qBE, CQXZ77E)
{
	if(!CQsvYbt57LY) return;
	local CQxPIYnHH = CQsvYbt57LY.sq_GetVectorData(CQe3WL5qBE, 0);
	CQsvYbt57LY.setSkillSubState(CQxPIYnHH);
	local CQPyludofid = sq_GetSkillLevel(CQsvYbt57LY, SKILL_LAMBFENCE);

	CQsvYbt57LY.sq_StopMove();
	switch(CQxPIYnHH)
	{
	case 0:
		CQsvYbt57LY.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_LAMBFENCE][0]);
		CQsvYbt57LY.sq_SetCurrentAttackInfo(ATK_9_LAMBFENCEATTACK1);
		CQsvYbt57LY.sq_SetCurrentAttackBonusRate(CQsvYbt57LY.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 2,1.0));
		break;
	case 1:
		CQsvYbt57LY.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_LAMBFENCE][1]);
		CQsvYbt57LY.sq_SetCurrentAttackInfo(ATK_9_LAMBFENCEATTACK2);
		CQsvYbt57LY.sq_SetCurrentAttackBonusRate(CQsvYbt57LY.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 2,1.0));
		break;
	}
	CQsvYbt57LY.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LambFence(CQ9nLHXn)
{
	if(!CQ9nLHXn) return;
	if(!CQ9nLHXn.isMyControlObject()) return;
	local CQtjQ5a13v = CQ9nLHXn.getSkillSubState();
	switch(CQtjQ5a13v)
	{
	case 0:
		CQ9nLHXn.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQ9nLHXn.sq_IntVectClear();
		CQ9nLHXn.sq_IntVectPush(CQtjQ5a13v + 1);
		CQ9nLHXn.sq_AddSetStatePacket(STATE_LAMBFENCE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_LambFence(CQB5KzU, CQvXqtMyP)
{
	if (!CQB5KzU) return false;
	local CQDA3FAfkcB = sq_GetSkillLevel(CQB5KzU, SKILL_LAMBFENCE);
	switch(CQvXqtMyP)
	{
	case 406:	
		if(CQB5KzU.isMyControlObject())	sq_SetMyShake(CQB5KzU, 3, 320);
		break;
	case 407:
		if(CQB5KzU.isMyControlObject())
		{
			CQB5KzU.sq_StartWrite();
			CQB5KzU.sq_WriteDword(SKILL_LAMBFENCE);
			CQB5KzU.sq_WriteDword(0);	
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 2,1.0));
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 3,1.0));
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetIntData(SKILL_LAMBFENCE, 1));	
			CQB5KzU.sq_WriteDword(CQB5KzU.getYPos());	
			CQB5KzU.sq_SendCreatePassiveObjectPacket(24384, 0, CQB5KzU.sq_GetIntData(SKILL_LAMBFENCE, 0), 100, 0);
			
			CQB5KzU.sq_StartWrite();
			CQB5KzU.sq_WriteDword(SKILL_LAMBFENCE);
			CQB5KzU.sq_WriteDword(1);
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 2,1.0));
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetBonusRateWithPassive(SKILL_LAMBFENCE, STATE_LAMBFENCE, 3,1.0));
			CQB5KzU.sq_WriteDword(CQB5KzU.sq_GetIntData(SKILL_LAMBFENCE, 1));	
			CQB5KzU.sq_WriteDword(CQB5KzU.getYPos());	
			CQB5KzU.sq_SendCreatePassiveObjectPacket(24384, 0, CQB5KzU.sq_GetIntData(SKILL_LAMBFENCE, 0), -100, 0);
		}
		break;
	}
	return true;
}


function po_setCustomData_LambFence(CQRup2rV, CQiUhTTt7X)
{
	local CQ1kFe2 = CQiUhTTt7X.readDword();
	local CQjTbAD7F = sq_GetCustomAttackInfo(CQRup2rV, 79 + CQ1kFe2);
	sq_SetCurrentAttackBonusRate(CQjTbAD7F, CQiUhTTt7X.readDword());
	sq_SetCurrentAttackInfo(CQRup2rV, CQjTbAD7F);
	
    CQRup2rV.getVar().push_vector(CQiUhTTt7X.readDword());	
    CQRup2rV.getVar().push_vector(CQiUhTTt7X.readDword());	
    CQRup2rV.getVar().push_vector(CQ1kFe2);	
    CQRup2rV.getVar().push_vector(CQiUhTTt7X.readDword());
	
	CQRup2rV.setTimeEvent(10, 100, 1, false);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LAMBFENCE, po_setCustomData_LambFence);


function po_setState_LambFence(CQE7NMYO, CQ4Vbh7eak, CQQDBQK)
{
    switch(CQ4Vbh7eak)
    {
    case 10:	
		
		local CQLptOoLW = CQE7NMYO.getCustomAnimation(106);
        local CQTQ9VvaLh = CQE7NMYO.getVar().get_vector(1) / 100.0;
        CQLptOoLW.setImageRateFromOriginal(CQTQ9VvaLh, CQTQ9VvaLh);
        CQLptOoLW.setAutoLayerWorkAnimationAddSizeRate(CQTQ9VvaLh);
        sq_SetAttackBoundingBoxSizeRate(CQLptOoLW, CQTQ9VvaLh, CQTQ9VvaLh, CQTQ9VvaLh);
        CQE7NMYO.setCurrentAnimation(CQLptOoLW);
		CQE7NMYO.setTimeEvent(22, 200, 1, false);
        break;
    case 11:
		local CQLptOoLW = CQE7NMYO.getCustomAnimation(105);
        local CQTQ9VvaLh = CQE7NMYO.getVar().get_vector(1) / 100.0;
        CQLptOoLW.setImageRateFromOriginal(CQTQ9VvaLh, CQTQ9VvaLh);
        CQLptOoLW.setAutoLayerWorkAnimationAddSizeRate(CQTQ9VvaLh);
        sq_SetAttackBoundingBoxSizeRate(CQLptOoLW, CQTQ9VvaLh, CQTQ9VvaLh, CQTQ9VvaLh);
        CQE7NMYO.setCurrentAnimation(CQLptOoLW);
		CQE7NMYO.setTimeEvent(20, 200, 1, false);
        break;
    case 12:	
		local CQLptOoLW = CQE7NMYO.getCustomAnimation(104);
        local CQTQ9VvaLh = CQE7NMYO.getVar().get_vector(1) / 100.0;
        CQLptOoLW.setImageRateFromOriginal(CQTQ9VvaLh, CQTQ9VvaLh);
        CQLptOoLW.setAutoLayerWorkAnimationAddSizeRate(CQTQ9VvaLh);
        sq_SetAttackBoundingBoxSizeRate(CQLptOoLW, CQTQ9VvaLh, CQTQ9VvaLh, CQTQ9VvaLh);
        CQE7NMYO.setCurrentAnimation(CQLptOoLW);
        
		local CQxEZxNgVV = sq_GetCustomAttackInfo(CQE7NMYO, 78);
		sq_SetCurrentAttackBonusRate(CQxEZxNgVV, CQE7NMYO.getVar().get_vector(0));
		sq_SetCurrentAttackInfo(CQE7NMYO, CQxEZxNgVV);
		if(CQE7NMYO.isMyControlObject())	sq_SetMyShake(CQE7NMYO, 7, 550);
        break;
    case 20:	
		local CQLptOoLW = CQE7NMYO.getCustomAnimation(107);
        local CQTQ9VvaLh = CQE7NMYO.getVar().get_vector(1) / 100.0;
        CQLptOoLW.setImageRateFromOriginal(CQTQ9VvaLh, CQTQ9VvaLh);
        CQLptOoLW.setAutoLayerWorkAnimationAddSizeRate(CQTQ9VvaLh);
        sq_SetAttackBoundingBoxSizeRate(CQLptOoLW, CQTQ9VvaLh, CQTQ9VvaLh, CQTQ9VvaLh);
        CQE7NMYO.setCurrentAnimation(CQLptOoLW);
		CQE7NMYO.setTimeEvent(22, 200, 1, false);
        break;
    case 21:
		sq_AddDrawOnlyAniFromParent(CQE7NMYO, "passiveobject/changqing_751675335_new/demoniclancer/animation/lambfence/lambfencebcreat2_02.ani", 0 ,0 ,0);
		
		local CQLptOoLW = CQE7NMYO.getCustomAnimation(108);
        local CQTQ9VvaLh = CQE7NMYO.getVar().get_vector(1) / 100.0;
        CQLptOoLW.setImageRateFromOriginal(CQTQ9VvaLh, CQTQ9VvaLh);
        CQLptOoLW.setAutoLayerWorkAnimationAddSizeRate(CQTQ9VvaLh);
        sq_SetAttackBoundingBoxSizeRate(CQLptOoLW, CQTQ9VvaLh, CQTQ9VvaLh, CQTQ9VvaLh);
        CQE7NMYO.setCurrentAnimation(CQLptOoLW);
		
		CQE7NMYO.setTimeEvent(21, 200, 1, false);
        break;
    }
}
setState_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LAMBFENCE, po_setState_LambFence);


function po_onTimeEvent_LambFence(CQvHHWyS2s, CQDaUSx, CQReH16xZ)
{
    local CQiWnjJCjpz = CQvHHWyS2s.getState();
    switch(CQDaUSx)
    {
    case 10:
        sq_AddDrawOnlyAniFromParent(CQvHHWyS2s, "passiveobject/changqing_751675335_new/demoniclancer/animation/lambfence/lambfencebcreat2_02.ani", 0 ,0 ,0);
		CQvHHWyS2s.setTimeEvent(CQvHHWyS2s.getVar().get_vector(2), 100, 1, false);
        break;
    case 0:
        if(CQvHHWyS2s.isMyControlObject())
            CQvHHWyS2s.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 1:
        if(CQvHHWyS2s.isMyControlObject())
            CQvHHWyS2s.addSetStatePacket(20, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 20:
        if(CQvHHWyS2s.isMyControlObject())
            CQvHHWyS2s.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
        break;
    case 21:
        if(CQvHHWyS2s.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQvHHWyS2s);
        break;
    case 22:
        if(CQvHHWyS2s.isMyControlObject())
            CQvHHWyS2s.addSetStatePacket(CQiWnjJCjpz + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
    return false;	
}
onTimeEvent_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LAMBFENCE, po_onTimeEvent_LambFence);


function po_onEndCurrentAni_LambFence(CQ1vMwUO)
{
    local CQjguPf = CQ1vMwUO.getState();
    switch(CQjguPf)
    {
    case 12:
        if(CQ1vMwUO.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ1vMwUO);
        break;
    default:
        if(CQ1vMwUO.isMyControlObject())
            CQ1vMwUO.addSetStatePacket(CQjguPf + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LAMBFENCE, po_onEndCurrentAni_LambFence);


function po_procAppend_LambFence(CQE3fBC6q)
{

    local CQ4LAgsLDNt = CQE3fBC6q.getState();
    switch(CQ4LAgsLDNt)
    {
    case 11:
    case 21:
        local CQQOcqmE = CQE3fBC6q.getCurrentAnimation();
		local CQLtCsRkEy = CQQOcqmE.getDelaySum(false);
		local CQlbcCS = CQQOcqmE.getCurrentTime();
		local CQIhCfrGr = sq_GetUniformVelocity(CQE3fBC6q.getYPos(), CQE3fBC6q.getVar().get_vector(3), CQlbcCS, CQLtCsRkEy);
		sq_setCurrentAxisPos(CQE3fBC6q, 1, CQIhCfrGr);
        break;
    }
}
procAppend_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_LAMBFENCE, po_procAppend_LambFence);
