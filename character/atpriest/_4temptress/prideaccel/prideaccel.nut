
function appendage_onStart_PrideAccel(CQivG3He74FP)
{
	
}

function checkExecutableSkill_PrideAccel(CQ1gblulp)
{
	if (!CQ1gblulp) return false;
	local CQU3FWdLNEX = CQ1gblulp.sq_IsUseSkill(SKILL_PRIDEACCEL);
	
	if (CQU3FWdLNEX)
	{
		CQ1gblulp.sq_IntVectClear();
		CQ1gblulp.sq_IntVectPush(0);
		CQ1gblulp.sq_AddSetStatePacket(STATE_PRIDEACCEL, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PrideAccel(CQHLbSXa)
{
	if (!CQHLbSXa) return false;
	return true;
}

function onEndCurrentAni_PrideAccel(CQjON1aTHn)
{
	if(!CQjON1aTHn) return;
	if(!CQjON1aTHn.isMyControlObject()) return;
	local CQEtykm3foig = CQjON1aTHn.getSkillSubState();
	switch(CQEtykm3foig)
	{
	case 3:
		CQjON1aTHn.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQjON1aTHn.sq_IntVectClear();
		CQjON1aTHn.sq_IntVectPush(CQEtykm3foig + 1);
		CQjON1aTHn.sq_AddSetStatePacket(STATE_PRIDEACCEL, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_PrideAccel(CQLn9wRHr)
{
	if(!CQLn9wRHr) return;
	local CQljPPVm = CQLn9wRHr.getSkillSubState();
	switch(CQljPPVm)
	{
	case 1:
		local CQI5xBrgbA = CQLn9wRHr.getVar("PrideAccelPos").get_vector(0);
		local CQ7XXgTMXBJp = CQLn9wRHr.getVar("PrideAccelPos").get_vector(1);
		local CQrAxq2ik = CQLn9wRHr.getVar("PrideAccelPos").get_vector(2);
		local CQCuZsDbiOB = CQLn9wRHr.getVar("PrideAccelPos").get_vector(3);
		local CQcUwCWd = CQLn9wRHr.getVar("PrideAccelPos").get_vector(4);
		
		local CQAk5flSQz = sq_GetCurrentAnimation(CQLn9wRHr);
		local CQd6anKtGsEC = CQAk5flSQz.getDelaySum(false); 
		local CQyCkEpxc = CQLn9wRHr.sq_GetStateTimer();
		local CQNVHLbCakS = sq_GetUniformVelocity(CQI5xBrgbA, CQ7XXgTMXBJp, CQyCkEpxc, CQd6anKtGsEC);
		local CQbDU89O = sq_GetUniformVelocity(CQrAxq2ik, CQCuZsDbiOB, CQyCkEpxc, CQd6anKtGsEC);
		local CQFoHvZwW2 = sq_GetUniformVelocity(CQcUwCWd, 0, CQyCkEpxc, CQd6anKtGsEC);
		if(CQLn9wRHr.isMovablePos(CQNVHLbCakS, CQbDU89O))
		{
			sq_setCurrentAxisPos(CQLn9wRHr, 0, CQNVHLbCakS);
			sq_setCurrentAxisPos(CQLn9wRHr, 1, CQbDU89O);
			sq_setCurrentAxisPos(CQLn9wRHr, 2, CQFoHvZwW2);
		}
		break;
	}
}



function po_setCustomData_PrideAccel(CQgqUiE6Lnqg, CQozMJhLn)
{
    local CQ29u6NwAMy = sq_GetCustomAttackInfo(CQgqUiE6Lnqg, 98);
    sq_SetCurrentAttackBonusRate(CQ29u6NwAMy, CQozMJhLn.readDword());
    sq_SetCurrentAttackInfo(CQgqUiE6Lnqg, CQ29u6NwAMy);
	
	local CQmNfxPk = CQgqUiE6Lnqg.getCustomAnimation(145);
	local CQJGSyw3oA = CQozMJhLn.readDword() / 100.0;
	CQmNfxPk.setImageRateFromOriginal(CQJGSyw3oA, CQJGSyw3oA);
	CQmNfxPk.setAutoLayerWorkAnimationAddSizeRate(CQJGSyw3oA);
	sq_SetAttackBoundingBoxSizeRate(CQmNfxPk, CQJGSyw3oA, CQJGSyw3oA, CQJGSyw3oA);
	CQgqUiE6Lnqg.setCurrentAnimation(CQmNfxPk);
	sq_ChangeDrawLayer(CQgqUiE6Lnqg, 2);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRIDEACCEL, po_setCustomData_PrideAccel);


function po_onEndCurrentAni_PrideAccel(CQkEYGjEBVks)
{
    if(CQkEYGjEBVks.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQkEYGjEBVks);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PRIDEACCEL, po_onEndCurrentAni_PrideAccel);
