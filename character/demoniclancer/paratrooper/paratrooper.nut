
function checkExecutableSkill_Paratrooper(CQXTexWDEa)
{
	if (!CQXTexWDEa) return false;
	local CQxl6yl = CQXTexWDEa.sq_IsUseSkill(SKILL_PARATROOPER);

	if (CQxl6yl)
	{
		CQXTexWDEa.sq_IntVectClear();
		CQXTexWDEa.sq_IntVectPush(0);
		CQXTexWDEa.sq_AddSetStatePacket(STATE_PARATROOPER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Paratrooper(CQP8eGKfe)
{
	if (!CQP8eGKfe) return false;
	return true;

}


function onSetState_Paratrooper(CQ9N53pVJpQ, CQtGalbt, CQVEkr9cO, CQYwJSZ74ud)
{
	if(!CQ9N53pVJpQ) return;
	local CQSxm1EO = CQ9N53pVJpQ.sq_GetVectorData(CQVEkr9cO, 0);
	CQ9N53pVJpQ.setSkillSubState(CQSxm1EO);

	switch(CQSxm1EO)
	{
	case 0:
		CQ9N53pVJpQ.sq_StopMove();
		CQ9N53pVJpQ.sq_ZStop();
		CQ9N53pVJpQ.sq_PlaySound("DL_PARATROOPER");
		CQ9N53pVJpQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARATROOPER][0]);
		break;
	case 1:
		CQ9N53pVJpQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARATROOPER][1]);
		CQ9N53pVJpQ.sq_SetCurrentAttackInfo(ATK_9_PARATROOPER);
		local CQfd1jheCY = CQ9N53pVJpQ.sq_GetBonusRateWithPassive(SKILL_PARATROOPER, STATE_PARATROOPER, 0, 1.0);
		CQ9N53pVJpQ.sq_SetCurrentAttackBonusRate(CQfd1jheCY);
		CQ9N53pVJpQ.sq_SetStaticMoveInfo(0, 1200, 1500, true, 1200, true);
		CQ9N53pVJpQ.sq_SetMoveDirection(CQ9N53pVJpQ.getDirection(), ENUM_DIRECTION_NEUTRAL);
		sq_SetZVelocity(CQ9N53pVJpQ, -950, -1500);
		break;
	case 2:
		CQ9N53pVJpQ.sq_StopMove();
		CQ9N53pVJpQ.sq_SetCurrentAnimation(DEMONICLANCERACTINFO[SKILL_PARATROOPER][2]);
		if(!CQ9N53pVJpQ.isMyControlObject()) break;
		sq_SetMyShake(CQ9N53pVJpQ,1,100);
		CQ9N53pVJpQ.sq_StartWrite();
		CQ9N53pVJpQ.sq_WriteDword(SKILL_PARATROOPER);
		CQ9N53pVJpQ.sq_WriteDword(CQ9N53pVJpQ.sq_GetBonusRateWithPassive(SKILL_PARATROOPER, STATE_PARATROOPER, 1, 1.0));
		CQ9N53pVJpQ.sq_SendCreatePassiveObjectPacket(24384, 0, 0, 0, 0);
		break;
	}
	CQ9N53pVJpQ.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
}

function onEndCurrentAni_Paratrooper(CQuMUwN)
{
	if(!CQuMUwN || !CQuMUwN.isMyControlObject()) return;
	local CQMH1PPLF = CQuMUwN.getSkillSubState();
	switch(CQMH1PPLF)
	{
	case 0:
		CQuMUwN.sq_IntVectClear();
		CQuMUwN.sq_IntVectPush(1);
		CQuMUwN.sq_AddSetStatePacket(STATE_PARATROOPER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	case 2:
		CQuMUwN.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	}
}

function onProcCon_Paratrooper(CQnaiBwa9xB)
{
	if(!CQnaiBwa9xB) return;
	local CQGefgjT = CQnaiBwa9xB.getSkillSubState();
	switch(CQGefgjT)
	{
	case 0:
		break;
	case 1:
		if(CQnaiBwa9xB.getZPos() == 0)
		{
			CQnaiBwa9xB.sq_IntVectClear();
			CQnaiBwa9xB.sq_IntVectPush(2);
			CQnaiBwa9xB.sq_AddSetStatePacket(STATE_PARATROOPER, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		break;
	}
}


function po_setCustomData_Paratrooper(CQhcSq13M5, CQqfYsu)
{
	setCurrentAnimationFromCutomIndex(CQhcSq13M5, 0);
	local CQK1VCcmsag = sq_GetCustomAttackInfo(CQhcSq13M5, 0);
    sq_SetCurrentAttackBonusRate(CQK1VCcmsag, CQqfYsu.readDword());
	sq_SetCurrentAttackInfo(CQhcSq13M5, CQK1VCcmsag);
	sq_CreateDrawOnlyObject(CQhcSq13M5, "character/demoniclancer/effect/animation/paratrooper/03_hit/paratrooper_hit_back_crack01.ani", 2, true);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARATROOPER, po_setCustomData_Paratrooper);


function po_onEndCurrentAni_Paratrooper(CQTJWd6g)
{
	if(CQTJWd6g.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQTJWd6g);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_PARATROOPER,po_onEndCurrentAni_Paratrooper);
