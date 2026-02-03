
function checkExecutableSkill_AtFlash(CQBu4JUkgdo1g)
{
	if (!CQBu4JUkgdo1g) return false;
	local CQvUE6fKPW = CQBu4JUkgdo1g.sq_IsUseSkill(SKILL_ATFLASH);
	
	if (CQvUE6fKPW)
	{
		CQBu4JUkgdo1g.sq_IntVectClear();
		CQBu4JUkgdo1g.sq_IntVectPush(0);
		CQBu4JUkgdo1g.sq_IntVectPush(0);	
		CQBu4JUkgdo1g.sq_AddSetStatePacket(STATE_ATFLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtFlash(CQDk4xCp5AAP)
{
	if (!CQDk4xCp5AAP) return false;
	return true;
}

function onSetState_AtFlash(CQRTpyeUU8zu9E, CQi7hGk2VeK, CQ1VG32FTIUzN, CQUDnlDuo6)
{
	if(!CQRTpyeUU8zu9E) return;
	local CQHoMrWR9Qt2 = CQRTpyeUU8zu9E.sq_GetVectorData(CQ1VG32FTIUzN, 0);
	CQRTpyeUU8zu9E.setSkillSubState(CQHoMrWR9Qt2);
	local CQjQySlBwJ7LXq = sq_GetSkillLevel(CQRTpyeUU8zu9E, SKILL_ATFLASH);

	CQRTpyeUU8zu9E.sq_StopMove();
	switch(CQHoMrWR9Qt2)
	{
	case 0:
		CQRTpyeUU8zu9E.sq_SetCurrentAnimation(ATSWORDMAN_ANI_FLASH1);
		ChangQingMagicSword(CQRTpyeUU8zu9E, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_FLASH1]);
		
		if(sq_GetSkillLevel(CQRTpyeUU8zu9E, SKILL_HEAVYSWORDMASTERY) > 0 && CQRTpyeUU8zu9E.getWeaponSubType() == 3)	
			sq_SendMessage(CQRTpyeUU8zu9E, OBJECT_MESSAGE_SUPERARMOR, 1, 0);
		local CQEzd1KAH3a = 0;
		if(CQRTpyeUU8zu9E.getWeaponSubType() == 1 && CQRTpyeUU8zu9E.sq_GetVectorData(CQ1VG32FTIUzN, 1) == 1 && sq_GetSkillLevel(CQRTpyeUU8zu9E, SKILL_BLADEMASTERY) > 0)
			CQEzd1KAH3a = 1;
		CQRTpyeUU8zu9E.getVar("AtFlashInfo").setInt(0, CQEzd1KAH3a);	
		break;
	case 1:
		CQRTpyeUU8zu9E.sq_SetCurrentAnimation(CQRTpyeUU8zu9E.getVar("AtFlashInfo").getInt(0) == 0 ? ATSWORDMAN_ANI_FLASH2:ATSWORDMAN_ANI_FLASH3_FLASH2);
		ChangQingMagicSword(CQRTpyeUU8zu9E, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQRTpyeUU8zu9E.getVar("AtFlashInfo").getInt(0) == 0 ? ATSWORDMAN_ANI_FLASH2:ATSWORDMAN_ANI_FLASH3_FLASH2]);
		CQRTpyeUU8zu9E.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_FLASH1);
		break;
	}
	CQRTpyeUU8zu9E.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndState_AtFlash(CQ39yjoYYmhi, CQqNdwv9IGFqKR)
{
	if(!CQ39yjoYYmhi) return;
	if(CQqNdwv9IGFqKR != STATE_ATFLASH && sq_GetSkillLevel(CQ39yjoYYmhi, SKILL_HEAVYSWORDMASTERY) > 0 && CQ39yjoYYmhi.getWeaponSubType() == 3)
		sq_SendMessage(CQ39yjoYYmhi, OBJECT_MESSAGE_SUPERARMOR, 0, 0);
}

function onEndCurrentAni_AtFlash(CQKGAP8XhRY)
{
	if(!CQKGAP8XhRY) return;
	if(!CQKGAP8XhRY.isMyControlObject()) return;
	local CQTExBLrybXcL = CQKGAP8XhRY.getSkillSubState();
	switch(CQTExBLrybXcL)
	{
	case 1:
		CQKGAP8XhRY.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQKGAP8XhRY.sq_IntVectClear();
		CQKGAP8XhRY.sq_IntVectPush(CQTExBLrybXcL + 1);
		CQKGAP8XhRY.sq_AddSetStatePacket(STATE_ATFLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onKeyFrameFlag_AtFlash(CQswXgpzXD, CQ6xeqhZmd34)
{
	if (!CQswXgpzXD || !CQswXgpzXD.isMyControlObject()) return false;
	local CQxd6sNsDWiXGf = sq_GetSkillLevel(CQswXgpzXD, SKILL_ATFLASH);
	local CQPMeCPQ7PdDP = 4;
	
	if(CNSquirrelAppendage.sq_IsAppendAppendage(CQswXgpzXD, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut"))
		CQPMeCPQ7PdDP = CNSquirrelAppendage.sq_GetAppendage(CQswXgpzXD, "character/atswordman/1_swordmaster/changesword/ap_changesword.nut").getVar("info").get_vector(0);	
	
	CQswXgpzXD.sq_StartWrite();
	CQswXgpzXD.sq_WriteDword(SKILL_ATFLASH);
	CQswXgpzXD.sq_WriteDword(CQ6xeqhZmd34);			
	CQswXgpzXD.sq_WriteDword(CQPMeCPQ7PdDP);				
	CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetBonusRateWithPassive(SKILL_ATFLASH, STATE_ATFLASH, 1,1.0));	
	CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetIntData(SKILL_ATFLASH, 1));									
	CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetIntData(SKILL_ATFLASH, 0));									
	CQswXgpzXD.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
	if(CQ6xeqhZmd34 == 3 && CQswXgpzXD.sq_GetIntData(SKILL_ATFLASH, 3) != 0)
	{
		local CQ9H5dw4p8 = CQswXgpzXD.sq_GetSkillLoad(SKILL_DRAWSWORD);
		if(!CQ9H5dw4p8) return true;
		CQ9H5dw4p8.setStartCool();
		local CQtaanjJNeTw = CQ9H5dw4p8.getRemainLoadNumber() < 1 ? CQ9H5dw4p8.getRemainLoadNumber():1;
		CQ9H5dw4p8.decreaseLoadCount(CQtaanjJNeTw);
		
		CQswXgpzXD.sq_StartWrite();
		CQswXgpzXD.sq_WriteDword(SKILL_ATFLASH);
		CQswXgpzXD.sq_WriteDword(1);			
		CQswXgpzXD.sq_WriteDword(CQPMeCPQ7PdDP);				
		CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetBonusRateWithPassive(SKILL_ATFLASH, STATE_ATFLASH, 1,1.0));	
		CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetIntData(SKILL_ATFLASH, 1));									
		CQswXgpzXD.sq_WriteDword(CQswXgpzXD.sq_GetIntData(SKILL_ATFLASH, 0));									
		CQswXgpzXD.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
	}
	return true;
}

function onProcCon_AtFlash(CQBekEMpeLJYam)
{
	if(!CQBekEMpeLJYam) return;
	useDrawSwordSkillCount(CQBekEMpeLJYam, CQBekEMpeLJYam.getCurrentSkillIndex());	
}



function ChangQingATSwordmanFun1AtFlash(CQvrJLAhJ5n, CQDYU8x1RQB4s)
{
	local CQRg1v5FOJ = CQDYU8x1RQB4s.readDword()%3;
	local CQi3iiHn436D = CQDYU8x1RQB4s.readDword();
	
	local CQ1L1JifnUEpoU = sq_GetCustomAttackInfo(CQvrJLAhJ5n, 48);
	sq_SetCurrentAttackBonusRate(CQ1L1JifnUEpoU, CQDYU8x1RQB4s.readDword());
	sq_SetCurrentAttackInfo(CQvrJLAhJ5n, CQ1L1JifnUEpoU);
	
	local CQUOi5YBCGg = CQDYU8x1RQB4s.readDword();				
	local CQHtfx7yTRSYq = CQDYU8x1RQB4s.readDword();			
	
	CQvrJLAhJ5n.getVar().push_vector(CQvrJLAhJ5n.getXPos());	
	CQvrJLAhJ5n.getVar().push_vector(sq_GetDistancePos(CQvrJLAhJ5n.getXPos(), CQvrJLAhJ5n.getDirection(), CQUOi5YBCGg));			
	CQvrJLAhJ5n.getVar().push_vector(CQi3iiHn436D);	
	
	local CQjbSyscib = CQvrJLAhJ5n.getCustomAnimation(60 + CQRg1v5FOJ);
	local CQEhYFm88SZk = CQHtfx7yTRSYq / 100.0;
	CQjbSyscib.setImageRateFromOriginal(CQEhYFm88SZk, CQEhYFm88SZk);
	CQjbSyscib.setAutoLayerWorkAnimationAddSizeRate(CQEhYFm88SZk);
	sq_SetAttackBoundingBoxSizeRate(CQjbSyscib, CQEhYFm88SZk, CQEhYFm88SZk, CQEhYFm88SZk);
	CQvrJLAhJ5n.setCurrentAnimation(CQjbSyscib);
	
}


function ChangQingATSwordmanFun3AtFlash(CQ44V3RPQdq7bg)
{
	if(CQ44V3RPQdq7bg.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ44V3RPQdq7bg);
}


function ChangQingATSwordmanFun7AtFlash(CQQZWlVeMW1)
{
	local CQLP7rI7cPyHn = CQQZWlVeMW1.getCurrentAnimation().getDelaySum(0, 4);
	local CQlyrSqZs8 = sq_GetObjectTime(CQQZWlVeMW1);
	local CQIn712sgeIW = sq_GetUniformVelocity(CQQZWlVeMW1.getVar().get_vector(0), CQQZWlVeMW1.getVar().get_vector(1), CQlyrSqZs8, CQLP7rI7cPyHn);
	sq_setCurrentAxisPos(CQQZWlVeMW1, 0, CQIn712sgeIW);
}


function ChangQingATSwordmanFun6AtFlash(CQ7jIjFTtLknYR, CQc5lwt4Z5GkT, CQACKOzJUQ, CQdSqB4mSJVB)
{
	local CQyD3gGhlheHgq = CQ7jIjFTtLknYR.getTopCharacter();
	if(CQyD3gGhlheHgq)
	{
		local CQNopmb1oU4 = CQ7jIjFTtLknYR.getVar().get_vector(2);
		
		local CQbq2s9iBGoWh = {
			[ENUM_ELEMENT_FIRE] = [0, ACTIVESTATUS_BURN],
			[ENUM_ELEMENT_WATER] = [1, ACTIVESTATUS_FREEZE],
			[ENUM_ELEMENT_DARK] = [3, ACTIVESTATUS_BLIND],
			[ENUM_ELEMENT_LIGHT] = [2, ACTIVESTATUS_LIGHTNING],
			[ENUM_ELEMENT_NONE] = [4, -1]
		};
		local CQFloCZbwR = CQbq2s9iBGoWh[CQNopmb1oU4][0];
		local CQg8gdEfHyAk = sq_GetSkillLevel(CQyD3gGhlheHgq, SKILL_ATFLASH);
		local CQoBFnnSfSzldU = sq_GetLevelData(CQyD3gGhlheHgq, SKILL_ATFLASH, 2 + CQFloCZbwR*4, CQg8gdEfHyAk);
		local CQ2FbEftIdK = sq_GetLevelData(CQyD3gGhlheHgq, SKILL_ATFLASH, 3 + CQFloCZbwR*4, CQg8gdEfHyAk);
		local CQmpBLAd3Wm1M = sq_GetLevelData(CQyD3gGhlheHgq, SKILL_ATFLASH, 4 + CQFloCZbwR*4, CQg8gdEfHyAk);
		local CQJQt8eVbP = sq_GetLevelData(CQyD3gGhlheHgq, SKILL_ATFLASH, 5 + CQFloCZbwR*4, CQg8gdEfHyAk);
		if(sq_GetSkillLevel(CQyD3gGhlheHgq, SKILL_SHORTSWORDMASTERY) > 0 && CQyD3gGhlheHgq.getWeaponSubType() == 0)
		{
			CQ2FbEftIdK += sq_GetLevelData(CQyD3gGhlheHgq, SKILL_SHORTSWORDMASTERY, 2, sq_GetSkillLevel(CQyD3gGhlheHgq, SKILL_SHORTSWORDMASTERY));
			CQmpBLAd3Wm1M += sq_GetLevelData(CQyD3gGhlheHgq, SKILL_SHORTSWORDMASTERY, 3, sq_GetSkillLevel(CQyD3gGhlheHgq, SKILL_SHORTSWORDMASTERY));
		}
		if(CQNopmb1oU4 != 4)
			sq_sendSetActiveStatusPacket(CQc5lwt4Z5GkT, CQyD3gGhlheHgq, CQbq2s9iBGoWh[CQNopmb1oU4][1], CQ2FbEftIdK.tofloat(), CQoBFnnSfSzldU, false, CQJQt8eVbP, CQmpBLAd3Wm1M);
	}
    return 0;
}


