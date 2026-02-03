
function checkExecutableSkill_MoleHunt(CQKDOIS7ud)
{
	if (!CQKDOIS7ud) return false;
	local CQTozCr = CQKDOIS7ud.sq_IsUseSkill(SKILL_MOLEHUNT);
	
	if (CQTozCr)
	{
		CQKDOIS7ud.sq_AddSetStatePacket(STATE_MOLEHUNT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_MoleHunt(CQsqZfTwT)
{
	if (!CQsqZfTwT) return false;
	return true;
}

function onSetState_MoleHunt(CQ6lzU2TFzi, CQe9LEi3, CQZNQZYEEL, CQzG497mMTl)
{
	if(!CQ6lzU2TFzi) return;
	local CQOEEvK2 = sq_GetSkillLevel(CQ6lzU2TFzi, SKILL_MOLEHUNT);

	CQ6lzU2TFzi.sq_StopMove();
	CQ6lzU2TFzi.sq_SetCurrentAnimation(ANI_9_MOLEHUNT_BODY);
	CQ6lzU2TFzi.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_MoleHunt(CQ8wjopGKJ)
{
	if(!CQ8wjopGKJ) return;
	if(!CQ8wjopGKJ.isMyControlObject()) return;
	CQ8wjopGKJ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_MoleHunt(CQWxGJb, CQSdn6BgtoW)
{
	if (!CQWxGJb) return false;
	local CQfMGcON = sq_GetSkillLevel(CQWxGJb, SKILL_MOLEHUNT);
	switch(CQSdn6BgtoW)
	{
	case 403:	
		sq_AddDrawOnlyAniFromParent(CQWxGJb, "character/demoniclancer/effect/animation/molehunt/molehuntattack_00.ani", 15,0 ,0);
		if(!CQWxGJb.isMyControlObject()) break;
		sq_SetMyShake(CQWxGJb, 5, 150);
		
		CQWxGJb.sq_StartWrite();
		CQWxGJb.sq_WriteDword(SKILL_MOLEHUNT);
		CQWxGJb.sq_WriteDword(CQWxGJb.sq_GetBonusRateWithPassive(SKILL_MOLEHUNT, STATE_MOLEHUNT, 0,1.0));	
		CQWxGJb.sq_WriteDword((CQWxGJb.sq_GetLevelData(SKILL_MOLEHUNT, 1, CQfMGcON)*0.29).tointeger());	
		CQWxGJb.sq_WriteDword(CQWxGJb.sq_GetIntData(SKILL_MOLEHUNT, 0));	
		CQWxGJb.sq_SendCreatePassiveObjectPacket(24384, 0, 15, 0, 0);
		break;
	case 404:	
		sq_CreateDrawOnlyObject(CQWxGJb, "character/demoniclancer/effect/animation/molehunt/molehuntattackbottom_03.ani", 2, true);
		break;
	}
	return true;
}


function po_setCustomData_MoleHunt(CQuHnyQSUR, CQMaNGh)
{
    local CQney4N9l = sq_GetCustomAttackInfo(CQuHnyQSUR, 58);
    sq_SetCurrentAttackBonusRate(CQney4N9l, CQMaNGh.readDword());
	sq_SetCurrentAttacknUpForce(CQney4N9l, CQMaNGh.readDword());
    sq_SetCurrentAttackInfo(CQuHnyQSUR, CQney4N9l);
	
	local CQGrdlPCpcc = CQuHnyQSUR.getCustomAnimation(42);
	local CQhYAWzW = CQMaNGh.readDword() / 100.0;
	CQGrdlPCpcc.setImageRateFromOriginal(CQhYAWzW, CQhYAWzW);
	CQGrdlPCpcc.setAutoLayerWorkAnimationAddSizeRate(CQhYAWzW);
	sq_SetAttackBoundingBoxSizeRate(CQGrdlPCpcc, CQhYAWzW, CQhYAWzW, CQhYAWzW);
	CQuHnyQSUR.setCurrentAnimation(CQGrdlPCpcc);
	
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MOLEHUNT, po_setCustomData_MoleHunt);


function po_onEndCurrentAni_MoleHunt(CQpRcD5zwC)
{
	if(CQpRcD5zwC.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQpRcD5zwC);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_MOLEHUNT, po_onEndCurrentAni_MoleHunt);
