
function checkExecutableSkill_PunishmentBlow(CQUBuGkM)
{
	if (!CQUBuGkM) return false;
	local CQHFf4HScV = CQUBuGkM.sq_IsUseSkill(SKILL_PUNISHMENTBLOW);
	
	if (CQHFf4HScV)
	{
		CQUBuGkM.sq_IntVectClear();
		CQUBuGkM.sq_IntVectPush(CQUBuGkM.getState() == 6 ? 0:1);
		CQUBuGkM.sq_AddSetStatePacket(STATE_PUNISHMENTBLOW, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_PunishmentBlow(CQjpSzutsxqy)
{
	if (!CQjpSzutsxqy) return false;
	return true;
}

function onEndState_PunishmentBlow(CQEQdWcdg, CQ4zAD6VtXA)
{
	if(!CQEQdWcdg) return;
	local CQQ9c2KO = CQEQdWcdg.getSkillSubState();
	if(CQQ9c2KO == 1)
		CQEQdWcdg.sq_PlaySound("R_PW_PUNISHMENT_BLOW_02");
	if(CQ4zAD6VtXA != STATE_PUNISHMENTBLOW)
		HolyFlameEnergyUse(CQEQdWcdg);
}

function onAttack_PunishmentBlow(CQLNCkoxUw, CQlGreR7SKmJ, CQIa6PVL7, CQ6esNIwppt)
{
	if(!CQLNCkoxUw || CQ6esNIwppt)	return false;
	if(!IsOnHolyFlame(CQLNCkoxUw)) 	return false;
	local CQerThqTBH8i = CQLNCkoxUw.getSkillSubState();
	local CQXYsqg3w = CQLNCkoxUw.sq_GetBonusRateWithPassive(SKILL_PUNISHMENTBLOW, STATE_PUNISHMENTBLOW, 0,1.0);
	Attack_HolyFlameAdd(CQLNCkoxUw, CQlGreR7SKmJ, CQIa6PVL7, CQ6esNIwppt, CQXYsqg3w);		
	return true;
}

function onEndCurrentAni_PunishmentBlow(CQxRkIBEHij)
{
	if(!CQxRkIBEHij) return;
	if(!CQxRkIBEHij.isMyControlObject()) return;
	local CQP2JVWm = CQxRkIBEHij.getSkillSubState();
	switch(CQP2JVWm)
	{
	case 2:
		CQxRkIBEHij.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQxRkIBEHij.sq_IntVectClear();
		CQxRkIBEHij.sq_IntVectPush(2);
		CQxRkIBEHij.sq_AddSetStatePacket(STATE_PUNISHMENTBLOW, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_PunishmentBlow(CQ9Kmfl2If)
{
	if(!CQ9Kmfl2If) return;
	local CQtI2U4G3yCZ = CQ9Kmfl2If.getSkillSubState();
	switch(CQtI2U4G3yCZ)
	{
	case 1:	
		local CQBWoEGib = CQ9Kmfl2If.getVar("PunishmentBlow").get_vector(0);
		local CQRvRZygXx3 = CQ9Kmfl2If.getVar("PunishmentBlow").get_vector(1);
		local CQigD9xNkr = sq_GetCurrentAnimation(CQ9Kmfl2If);
		
		local CQ13RvZSiXfx = CQigD9xNkr.getDelaySum(0, 6);
		local CQULDoEv8 = CQigD9xNkr.getDelaySum(7, 8);
		local CQHOvKn9Qal = CQ9Kmfl2If.sq_GetStateTimer();
		
		if(CQHOvKn9Qal < CQ13RvZSiXfx)
		{
			local CQjyV6dC = sq_GetAccel(CQBWoEGib, CQRvRZygXx3, CQHOvKn9Qal, CQ13RvZSiXfx, true);
			local CQEnWcXWxk = sq_GetAccel(0, 80, CQHOvKn9Qal, CQ13RvZSiXfx, true);
			if(CQ9Kmfl2If.isMovablePos(CQjyV6dC, CQ9Kmfl2If.getYPos()))
			{
				sq_setCurrentAxisPos(CQ9Kmfl2If, 0, CQjyV6dC);
				sq_setCurrentAxisPos(CQ9Kmfl2If, 2, CQEnWcXWxk);
			}
		}
		else
		{
			local CQ4j8uszapNF = sq_GetDistancePos(CQRvRZygXx3, CQ9Kmfl2If.getDirection(), 50);
			local CQjyV6dC = sq_GetAccel(CQRvRZygXx3, CQ4j8uszapNF, CQHOvKn9Qal - CQ13RvZSiXfx, CQULDoEv8, false);
			local CQEnWcXWxk = sq_GetAccel(80, 0, CQHOvKn9Qal - CQ13RvZSiXfx, CQULDoEv8, false);
			if(CQ9Kmfl2If.isMovablePos(CQjyV6dC, CQ9Kmfl2If.getYPos()))
			{
				sq_setCurrentAxisPos(CQ9Kmfl2If, 0, CQjyV6dC);
				sq_setCurrentAxisPos(CQ9Kmfl2If, 2, CQEnWcXWxk);
			}
		}
		break;
	case 0:
		local CQBWoEGib = CQ9Kmfl2If.getVar("PunishmentBlow").get_vector(0);
		local CQRvRZygXx3 = sq_GetDistancePos(CQBWoEGib, CQ9Kmfl2If.getDirection(), 50);
		local CQ7iLDTKAfD5 = CQ9Kmfl2If.getVar("PunishmentBlow").get_vector(2);
		local CQigD9xNkr = sq_GetCurrentAnimation(CQ9Kmfl2If);
		
		local CQ13RvZSiXfx = CQigD9xNkr.getDelaySum(0, 3);
		local CQULDoEv8 = CQigD9xNkr.getDelaySum(4, 7);
		local CQAVhP7Gwr = CQigD9xNkr.getDelaySum(8, 9);
		local CQHOvKn9Qal = CQ9Kmfl2If.sq_GetStateTimer();
		
		if(CQHOvKn9Qal < CQ13RvZSiXfx + CQULDoEv8)
		{
			local CQjyV6dC = sq_GetAccel(CQBWoEGib, CQRvRZygXx3, CQHOvKn9Qal - CQ13RvZSiXfx, CQULDoEv8, true);
			local CQEnWcXWxk = sq_GetAccel(CQ7iLDTKAfD5, CQ7iLDTKAfD5 + 10, CQHOvKn9Qal - CQ13RvZSiXfx, CQULDoEv8, true);
			if(CQ9Kmfl2If.isMovablePos(CQjyV6dC, CQ9Kmfl2If.getYPos()))
			{
				sq_setCurrentAxisPos(CQ9Kmfl2If, 0, CQjyV6dC);
				sq_setCurrentAxisPos(CQ9Kmfl2If, 2, CQEnWcXWxk);
			}
		}
		else
		{
			local CQ4j8uszapNF = sq_GetDistancePos(CQRvRZygXx3, CQ9Kmfl2If.getDirection(), 50);
			local CQjyV6dC = sq_GetAccel(CQRvRZygXx3, CQ4j8uszapNF, CQHOvKn9Qal - CQ13RvZSiXfx - CQULDoEv8, CQAVhP7Gwr, false);
			local CQEnWcXWxk = sq_GetAccel(80, 0, CQHOvKn9Qal - CQ13RvZSiXfx - CQULDoEv8, CQAVhP7Gwr, false);
			if(CQ9Kmfl2If.isMovablePos(CQjyV6dC, CQ9Kmfl2If.getYPos()))
			{
				sq_setCurrentAxisPos(CQ9Kmfl2If, 0, CQjyV6dC);
				sq_setCurrentAxisPos(CQ9Kmfl2If, 2, CQEnWcXWxk);
			}
		}
		break;
	}
}

function onChangeSkillEffect_PunishmentBlow(CQmGdUhAj1V, CQJEPENr, CQkwxZPz7u)
{
	if(!CQmGdUhAj1V) return;
	if(CQJEPENr != SKILL_PUNISHMENTBLOW) return;
	local CQaxP9zXqNpT = CQkwxZPz7u.readDword();
	
}

function onKeyFrameFlag_PunishmentBlow(CQ5dxv5sN, CQwMXoHlztA)
{
	if (!CQ5dxv5sN) return false;
	local CQZ1wJu5 = sq_GetSkillLevel(CQ5dxv5sN, SKILL_PUNISHMENTBLOW);
	switch(CQwMXoHlztA)
	{
	case 403:
		CQ5dxv5sN.sq_PlaySound("PUNISHMENT_BLOW_JUMP");
		return true;
	case 401:
		return true;
	}
	return true;
}

function onProcCon_PunishmentBlow(CQzJ56cJfx)
{
	if(!CQzJ56cJfx) return;
	if(CQzJ56cJfx.getZPos() == 0)
		onForceUse_HolyFlame(CQzJ56cJfx);
}
