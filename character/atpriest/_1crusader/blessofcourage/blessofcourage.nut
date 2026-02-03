
function checkExecutableSkill_BlessOfCourage(CQELl42q)
{
	if (!CQELl42q) return false;
	local CQ4OLzD47U = CQELl42q.sq_IsUseSkill(SKILL_BLESSOFCOURAGE);
	
	if (CQ4OLzD47U)
	{
		CreateBuffCutin_ATPriest(CQELl42q,"etc/ultimateskillani/atpriest_crusader_buff_neo.ani");
		CQELl42q.sq_IntVectClear();
		CQELl42q.sq_IntVectPush(0);
		CQELl42q.sq_AddSetStatePacket(STATE_BLESSOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_BlessOfCourage(CQQtQWWJpFy2)
{
	if (!CQQtQWWJpFy2) return false;
	return true;
}

function onSetState_BlessOfCourage(CQLb4DzoB, CQlnE2Lhwbs, CQIk3kp1, CQ76pebDfB)
{
	if(!CQLb4DzoB) return;
	local CQrChP9bIcvz = CQLb4DzoB.sq_GetVectorData(CQIk3kp1, 0);
	CQLb4DzoB.setSkillSubState(CQrChP9bIcvz);
	local CQCSGNZf3 = sq_GetSkillLevel(CQLb4DzoB, SKILL_BLESSOFCOURAGE);

	switch(CQrChP9bIcvz)
	{
	case 0:
		CQLb4DzoB.sq_StopMove();
		CQLb4DzoB.sq_PlaySound("PW_BLESSCOURAGE");
		
		CQLb4DzoB.sq_SetCurrentAnimation(ANI_6_BLESSOFCOURAGECAST_BODY);
        local CQcinhEBb7w  = sq_GetCastTime(CQLb4DzoB, SKILL_BLESSOFCOURAGE, CQCSGNZf3);
        local CQAmNqht = sq_GetCurrentAnimation(CQLb4DzoB);
        local CQdTyINcks = CQAmNqht.getDelaySum(false);
        local CQy7dVPVD5fi = CQdTyINcks.tofloat() / CQcinhEBb7w.tofloat();
        sq_StartDrawCastGauge(CQLb4DzoB, CQdTyINcks, true);
        CQLb4DzoB.sq_SetStaticSpeedInfo(4, 4, 1000, 1000, CQy7dVPVD5fi, CQy7dVPVD5fi);
		
		local CQNVyfeO8 = "character/priest/effect/animation/atblessofcourage/cast_effect_1.ani";
		sq_AddDrawOnlyAniFromParent(CQLb4DzoB, CQNVyfeO8, 0 ,0 ,0);
		break;
	case 1:
		CQLb4DzoB.sq_SetCurrentAnimation(ANI_6_BLESSOFCOURAGESTART_BODY);
		UseSkill_BlessOfCourage(CQLb4DzoB);
		CQLb4DzoB.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		break;
	}
}

function onEndState_BlessOfCourage(CQbDdUkeqEl, CQFoPE17)
{
	if(!CQbDdUkeqEl) return;
	sq_EndDrawCastGauge(CQbDdUkeqEl);
}

function onEndCurrentAni_BlessOfCourage(CQgqxZuLxU)
{
	if(!CQgqxZuLxU) return;
	if(!CQgqxZuLxU.isMyControlObject()) return;
	local CQmlX9caa = CQgqxZuLxU.getSkillSubState();
	switch(CQmlX9caa)
	{
	case 1:
		CQgqxZuLxU.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgqxZuLxU.sq_IntVectClear();
		CQgqxZuLxU.sq_IntVectPush(CQmlX9caa + 1);
		CQgqxZuLxU.sq_AddSetStatePacket(STATE_BLESSOFCOURAGE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_BlessOfCourage(CQJ8et6TRMW, CQkB5FJ3, CQaGa3iHLS)
{
	if(!CQJ8et6TRMW) return;
	if(CQkB5FJ3 != SKILL_BLESSOFCOURAGE) return;
	local CQ4H5TYmn9h = CQaGa3iHLS.readDword();
	
}




