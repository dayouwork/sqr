
function checkExecutableSkill_SpinSlash(CQfOE2qE)
{
	if (!CQfOE2qE || CQfOE2qE.getVar("SpinSlashInfo").size_vector() != 2) return false;
	local CQutjkgjIZ = sq_GetObject(CQfOE2qE, CQfOE2qE.getVar("SpinSlashInfo").get_vector(0), CQfOE2qE.getVar("SpinSlashInfo").get_vector(1));
	CQutjkgjIZ = sq_GetCNRDObjectToCollisionObject(CQutjkgjIZ);
	CQfOE2qE.getVar("SpinSlashInfo").clear_vector();
	if(!CQutjkgjIZ){
		print("no")
		 return false;
	}
	local CQMbHeN2h74L = CQfOE2qE.sq_IsUseSkill(SKILL_SPINSLASH);
	if (CQMbHeN2h74L)
	{
		local CQnhUPPGy = 1;
		if(CQutjkgjIZ && sq_GetDistanceObject(CQfOE2qE, CQutjkgjIZ, true) > 150)
			CQnhUPPGy = 0;
		CQfOE2qE.sq_IntVectClear();
		CQfOE2qE.sq_IntVectPush(CQnhUPPGy);
		CQfOE2qE.sq_IntVectPush(sq_GetGroup(CQutjkgjIZ));
		CQfOE2qE.sq_IntVectPush(sq_GetUniqueId(CQutjkgjIZ));
		CQfOE2qE.sq_AddSetStatePacket(STATE_SPINSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_SpinSlash(CQJbNhDnA5xQ6Y)
{
	if (!CQJbNhDnA5xQ6Y) return false;
	if(CQJbNhDnA5xQ6Y.getState() != 4 && CQJbNhDnA5xQ6Y.getState() != 3)
		return false;
	return true;
}

function onSetState_SpinSlash(CQG4MNzU6Kf, CQh5nh4R, CQpXMqGFDq, CQ3AuIyuzHKd)
{
	if(!CQG4MNzU6Kf) return;
	local CQqufVxYE = CQG4MNzU6Kf.sq_GetVectorData(CQpXMqGFDq, 0);
	CQG4MNzU6Kf.setSkillSubState(CQqufVxYE);
	local CQKmAf5BNuN = sq_GetSkillLevel(CQG4MNzU6Kf, SKILL_SPINSLASH);

	CQG4MNzU6Kf.sq_StopMove();
	CQG4MNzU6Kf.sq_ZStop();
	local CQ6TcUEAeF = sq_GetObject(CQG4MNzU6Kf, CQG4MNzU6Kf.sq_GetVectorData(CQpXMqGFDq, 1), CQG4MNzU6Kf.sq_GetVectorData(CQpXMqGFDq, 2));
	CQ6TcUEAeF = sq_GetCNRDObjectToCollisionObject(CQ6TcUEAeF);
	switch(CQqufVxYE)
	{
	case 0:
		CQG4MNzU6Kf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SPINSLASH);
		BodyMagicSword(CQG4MNzU6Kf, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SPINSLASH]);
		BodyCalldaimus(CQG4MNzU6Kf, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SPINSLASH]);
		CQG4MNzU6Kf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SPINSLASH1);
		CQG4MNzU6Kf.sq_SetCurrentAttackBonusRate(CQG4MNzU6Kf.sq_GetBonusRateWithPassive(SKILL_SPINSLASH, STATE_SPINSLASH, 0,1.0));
		
		CQG4MNzU6Kf.getVar("pos").clear_vector();
		CQG4MNzU6Kf.getVar("pos").push_vector(CQG4MNzU6Kf.getXPos());
		CQG4MNzU6Kf.getVar("pos").push_vector(CQ6TcUEAeF ? sq_GetDistancePos(CQ6TcUEAeF.getXPos(), CQ6TcUEAeF.getDirection(), 100):CQG4MNzU6Kf.getXPos());
		CQG4MNzU6Kf.getVar("pos").push_vector(CQG4MNzU6Kf.getYPos());
		CQG4MNzU6Kf.getVar("pos").push_vector(CQ6TcUEAeF ? CQ6TcUEAeF.getYPos():CQG4MNzU6Kf.getYPos());
		break;
	case 1:
		CQG4MNzU6Kf.sq_SetCurrentAnimation(ATSWORDMAN_ANI_SPINSLASH2);
		BodyMagicSword(CQG4MNzU6Kf, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SPINSLASH2]);
		BodyCalldaimus(CQG4MNzU6Kf, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_SPINSLASH2]);
		CQG4MNzU6Kf.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_SPINSLASH2);
		CQG4MNzU6Kf.sq_SetCurrentAttackBonusRate(CQG4MNzU6Kf.sq_GetBonusRateWithPassive(SKILL_SPINSLASH, STATE_SPINSLASH, 1,1.0));
		CQG4MNzU6Kf.setDirection(CQ6TcUEAeF ? sq_GetOppositeDirection(CQ6TcUEAeF.getDirection()):CQG4MNzU6Kf.getDirection());
		
		if(CQG4MNzU6Kf.isMyControlObject())
		{
			CQG4MNzU6Kf.sq_StartWrite();
			CQG4MNzU6Kf.sq_WriteDword(SKILL_SPINSLASH);
			CQG4MNzU6Kf.sq_WriteDword(CQG4MNzU6Kf.sq_GetBonusRateWithPassive(SKILL_SPINSLASH, STATE_SPINSLASH, 4,1.0));	
			CQG4MNzU6Kf.sq_WriteDword(CQG4MNzU6Kf.sq_GetLevelData(SKILL_SPINSLASH, 5, CQKmAf5BNuN));		
			CQG4MNzU6Kf.sq_SendCreatePassiveObjectPacket(24381, 0, 0, 0, 0);
		}
		break;
	}
	CQG4MNzU6Kf.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}


function onEndState_SpinSlash(CQVTw9E72SGr, CQY75bnZt9vvZi)
{
	if(!CQVTw9E72SGr) return;
	CQVTw9E72SGr.getVar("SpinSlashAttacker").clear_obj_vector();
}

function onEndCurrentAni_SpinSlash(CQSVwodsZcC)
{
	if(!CQSVwodsZcC) return;
	if(!CQSVwodsZcC.isMyControlObject()) return;
	local CQfD4KXTjPw6X = CQSVwodsZcC.getSkillSubState();
	switch(CQfD4KXTjPw6X)
	{
	case 1:
		CQSVwodsZcC.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQSVwodsZcC.sq_IntVectClear();
		CQSVwodsZcC.sq_IntVectPush(CQfD4KXTjPw6X + 1);
		CQSVwodsZcC.sq_AddSetStatePacket(STATE_SPINSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_SpinSlash(CQuoE7w4S7)
{
	if(!CQuoE7w4S7) return;
	local CQMqjcjJ7woG = CQuoE7w4S7.getSkillSubState();
	switch(CQMqjcjJ7woG)
	{
	case 0:
		local CQnlHu1mmsfaJn = sq_GetCurrentFrameIndex(CQuoE7w4S7);  
		local CQG8UHShB5P = CQuoE7w4S7.getVar("pos").get_vector(0);
		local CQhNM4rHzqlbI = CQuoE7w4S7.getVar("pos").get_vector(1);
		local CQpGuzTiHH = CQuoE7w4S7.getVar("pos").get_vector(2);
		local CQ3EMOJbf2U6 = CQuoE7w4S7.getVar("pos").get_vector(3);
		local CQqwuBiMrUNVpv = CQuoE7w4S7.getVar("AtGuardAttacker").get_obj_vector(0);
		CQqwuBiMrUNVpv = sq_GetCNRDObjectToCollisionObject(CQqwuBiMrUNVpv);
		if(CQqwuBiMrUNVpv)
		{
			CQuoE7w4S7.getVar("pos").set_vector(1, sq_GetDistancePos(CQqwuBiMrUNVpv.getXPos(), CQqwuBiMrUNVpv.getDirection(), -100));
			CQuoE7w4S7.getVar("pos").set_vector(3, CQqwuBiMrUNVpv.getYPos());
		}
		local CQKxfgYD3FO = sq_GetCurrentAnimation(CQuoE7w4S7);
		local CQTdAm7tbflaE = CQKxfgYD3FO.getDelaySum(0, 9);
		local CQsMcsKdPv = CQuoE7w4S7.sq_GetStateTimer();
		local CQX1CCoVkSnyaE = sq_GetUniformVelocity(CQG8UHShB5P, CQhNM4rHzqlbI, CQsMcsKdPv, CQTdAm7tbflaE);
		local CQxJrdgOi9B = sq_GetUniformVelocity(CQpGuzTiHH, CQ3EMOJbf2U6, CQsMcsKdPv, CQTdAm7tbflaE);
		if(CQuoE7w4S7.isMovablePos(CQX1CCoVkSnyaE, CQxJrdgOi9B))
		{
			sq_setCurrentAxisPos(CQuoE7w4S7, 0, CQX1CCoVkSnyaE);
			sq_setCurrentAxisPos(CQuoE7w4S7, 1, CQxJrdgOi9B);
		}
		if(CQnlHu1mmsfaJn < 5)
		{
			local CQPs7nBx7crTe = (80*sq_SinTable(sq_GetUniformVelocity(0, 90, CQsMcsKdPv, CQKxfgYD3FO.getDelaySum(0, 4)))).tointeger();
			sq_setCurrentAxisPos(CQuoE7w4S7, 2, CQPs7nBx7crTe);
		}
		else
		{
			local CQPs7nBx7crTe = (80*sq_SinTable(sq_GetUniformVelocity(90, 180, CQsMcsKdPv - CQKxfgYD3FO.getDelaySum(0, 4), CQKxfgYD3FO.getDelaySum(5, 9)))).tointeger();
			sq_setCurrentAxisPos(CQuoE7w4S7, 2, CQPs7nBx7crTe);
		}
		break;
	}
}


function ChangQingATSwordmanFun1SpinSlash(CQtY6LQLF7EM, CQBRs8hwxwgJmo)
{
	local CQv2TYNTasS = sq_GetCustomAttackInfo(CQtY6LQLF7EM, 1);
	sq_SetAddWeaponDamage(CQv2TYNTasS, true);
	sq_SetCurrentAttackBonusRate(CQv2TYNTasS, CQBRs8hwxwgJmo.readDword());
	sq_SetCurrentAttackInfo(CQtY6LQLF7EM, CQv2TYNTasS);
	
	local CQDKJitK15cyq = CQtY6LQLF7EM.getCustomAnimation(1);
	local CQROmJzEWq = CQBRs8hwxwgJmo.readDword() / 100.0;
	CQDKJitK15cyq.setImageRateFromOriginal(CQROmJzEWq, CQROmJzEWq);
	CQDKJitK15cyq.setAutoLayerWorkAnimationAddSizeRate(CQROmJzEWq);
	sq_SetAttackBoundingBoxSizeRate(CQDKJitK15cyq, CQROmJzEWq, CQROmJzEWq, CQROmJzEWq);
	CQtY6LQLF7EM.setCurrentAnimation(CQDKJitK15cyq);
	
}


function ChangQingATSwordmanFun3SpinSlash(CQut254mLHq)
{
	if(CQut254mLHq.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQut254mLHq);
}
