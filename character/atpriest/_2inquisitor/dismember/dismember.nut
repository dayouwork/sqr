
function checkExecutableSkill_Dismember(CQQuv1W3)
{
	if (!CQQuv1W3) return false;
	local CQLUBklpkyFX = CQQuv1W3.sq_IsUseSkill(SKILL_DISMEMBER);
	
	if (CQLUBklpkyFX)
	{
		CQQuv1W3.sq_IntVectClear();
		CQQuv1W3.sq_IntVectPush(CQQuv1W3.getState() == 6 ? 2:(sq_GetIntData(CQQuv1W3, SKILL_DISMEMBER, 10) != 0 ? 1:0));		
		CQQuv1W3.sq_AddSetStatePacket(STATE_DISMEMBER, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Dismember(CQlkvw3Ui)
{
	if (!CQlkvw3Ui) return false;
	return true;
}

function onEndState_Dismember(CQI6VPF2VcX, CQ7CWNyF)
{
	if(!CQI6VPF2VcX) return;
	local CQrS8g9uFX = CQI6VPF2VcX.getSkillSubState();
	if(CQ7CWNyF != STATE_DISMEMBER)
		HolyFlameEnergyUse(CQI6VPF2VcX);
}

function onAttack_Dismember(CQCDOqZR9zib, CQcozsEBa, CQAQLCnA1LO, CQdzlfdY)
{
	if(!CQCDOqZR9zib || CQdzlfdY)	return false;
	if(!IsOnHolyFlame(CQCDOqZR9zib)) 	return false;
	local CQy9LnX9LE = CQCDOqZR9zib.getSkillSubState();
	local CQFNQEwXh = CQCDOqZR9zib.sq_GetBonusRateWithPassive(SKILL_DISMEMBER, STATE_DISMEMBER, CQy9LnX9LE == 4 ? 1:0,1.0);
	Attack_HolyFlameAdd(CQCDOqZR9zib, CQcozsEBa, CQAQLCnA1LO, CQdzlfdY, CQFNQEwXh);		
	return true;
}

function onEndCurrentAni_Dismember(CQgG4ZjrAhB)
{
	if(!CQgG4ZjrAhB) return;
	if(!CQgG4ZjrAhB.isMyControlObject()) return;
	local CQoEp8Mz = CQgG4ZjrAhB.getSkillSubState();
	switch(CQoEp8Mz)
	{
	case 4:
	case 5:
		CQgG4ZjrAhB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgG4ZjrAhB.sq_IntVectClear();
		CQgG4ZjrAhB.sq_IntVectPush(CQoEp8Mz + 1);
		CQgG4ZjrAhB.sq_AddSetStatePacket(STATE_DISMEMBER, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProc_Dismember(CQ2whvS5mM)
{
	if(!CQ2whvS5mM) return;
	local CQmxGirsBRE6 = CQ2whvS5mM.getSkillSubState();
	switch(CQmxGirsBRE6)
	{
	case 1:
		local CQJdnJTQl = sq_GetCurrentAnimation(CQ2whvS5mM);
		local CQkMG6J4pBD = CQ2whvS5mM.sq_GetDelaySum();
		local CQaHbxiJ = CQ2whvS5mM.sq_GetStateTimer();
		local CQ5aNyYpeW = sq_GetUniformVelocity(CQ2whvS5mM.getZPos(), 60, CQaHbxiJ, CQkMG6J4pBD);
		sq_setCurrentAxisPos(CQ2whvS5mM, 2, CQ5aNyYpeW);
		break;
	case 3:
		local CQJdnJTQl = sq_GetCurrentAnimation(CQ2whvS5mM);
		local CQkMG6J4pBD = CQ2whvS5mM.sq_GetDelaySum();
		local CQaHbxiJ = CQ2whvS5mM.sq_GetStateTimer();
		local CQO2xWRn = CQ2whvS5mM.getVar("DismemberPos").get_vector(0);
		local CQ83XSBfuk = CQ2whvS5mM.getVar("DismemberPos").get_vector(1);
		local CQWLx1OBCEmK = CQ2whvS5mM.getVar("DismemberPos").get_vector(2);
		
		local CQVOXjQyq = sq_GetUniformVelocity(CQO2xWRn, CQ83XSBfuk, CQaHbxiJ, CQkMG6J4pBD);
		local CQ5aNyYpeW = sq_GetUniformVelocity(CQWLx1OBCEmK, 0, CQaHbxiJ, CQkMG6J4pBD);
		if(CQ2whvS5mM.isMovablePos(CQVOXjQyq, CQ2whvS5mM.getYPos()))	
			sq_setCurrentAxisPos(CQ2whvS5mM, 0, CQVOXjQyq);
		sq_setCurrentAxisPos(CQ2whvS5mM, 2, CQ5aNyYpeW);
		break;
	}
}

function onChangeSkillEffect_Dismember(CQSb5PN8, CQfhaBtPEM, CQn4kgzeMRj9)
{
	if(!CQSb5PN8) return;
	if(CQfhaBtPEM != SKILL_DISMEMBER) return;
	local CQGZJq4lryG = CQn4kgzeMRj9.readDword();
	
}

function onKeyFrameFlag_Dismember(CQhPUsGZ, CQpyHCysgc)
{
	if (!CQhPUsGZ) return false;
	local CQ3nUYcTPWwS = sq_GetSkillLevel(CQhPUsGZ, SKILL_DISMEMBER);
	local CQqj1uX45 = CQhPUsGZ.getSkillSubState();
	local CQK5iHaJUlo = sq_GetIntData(CQhPUsGZ, SKILL_DISMEMBER, 10);
	local CQTCf4Um = sq_GetIntData(CQhPUsGZ, SKILL_DISMEMBER, 11);
	
	switch(CQpyHCysgc)
	{
	case 401:	
		if(CQqj1uX45 == 1 && CQhPUsGZ.isMyControlObject())
			sq_SetMyShake(CQhPUsGZ, 3, 50);
		break;
	case 403:	
		CQhPUsGZ.resetHitObjectList();
		if(CQTCf4Um == 2 && CQhPUsGZ.isMyControlObject())
		{
			CQhPUsGZ.sq_IntVectClear();
			CQhPUsGZ.sq_IntVectPush(CQqj1uX45 + 1);
			CQhPUsGZ.sq_AddSetStatePacket(STATE_DISMEMBER, STATE_PRIORITY_IGNORE_FORCE, true);
		}
		if(CQqj1uX45 == 3)
		{
			
		}
		break;
	case 408:	
		CQhPUsGZ.resetHitObjectList();
		break;
	case 406:	
		CQhPUsGZ.resetHitObjectList();
		break;
	case 405:	
		if(!IsOnHolyFlame(CQhPUsGZ)) return true;
		local CQaSSzfhlL = CQhPUsGZ.getVar("speedrate").getFloat(0);
		local CQ5iYtC1Fkz = sq_AddDrawOnlyAniFromParent(CQhPUsGZ, "character/priest/effect/animation/atdismember/spinfire_smoke.ani", 0 , 1,0);
		CQ5iYtC1Fkz.getCurrentAnimation().setSpeedRate(100.0*speed);
		break;
	case 400:	
		if(CQqj1uX45 == 3)
		{
			
		}
		else if(CQqj1uX45 == 4)
		{
			
			if(!CQhPUsGZ.isMyControlObject()) return true;
			sq_SetMyShake(CQhPUsGZ, 8, 100);
			sq_flashScreen(CQhPUsGZ,0, 100, 0, 127, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		}
		break;
	case 402:	
		
		break;
	}
	return true;
}

function onProcCon_Dismember(CQwmVDsi)
{
	if(!CQwmVDsi) return;
	if(CQwmVDsi.getZPos() == 0)
		onForceUse_HolyFlame(CQwmVDsi);
}


function po_setCustomData_Dismember(CQZqc2kbw2, CQzlCT1f1hNo)
{
	local CQO8reSSY = CQzlCT1f1hNo.readDword();
    local CQ8B7AWtIM7 = sq_GetCustomAttackInfo(CQZqc2kbw2, 125);
    sq_SetCurrentAttackBonusRate(CQ8B7AWtIM7, CQO8reSSY);
    sq_SetCurrentAttackInfo(CQZqc2kbw2, CQ8B7AWtIM7);
	local CQWFINlc = CQZqc2kbw2.getVar().GetAnimationMap("1", "passiveobject/changqing_751675335_new/atpriest/animation/atdismember/talisman/dismember_talisman_crack2.ani");
	local CQVpTh3Vyy = CQWFINlc.getDelaySum(0, 9);
	local CQYQKQoO6VDX = CQzlCT1f1hNo.readDword();
	CQZqc2kbw2.setTimeEvent(0, CQVpTh3Vyy/CQYQKQoO6VDX, CQYQKQoO6VDX, true);
	CQZqc2kbw2.setCurrentAnimation(CQWFINlc);
	CQZqc2kbw2.getVar().push_vector(CQO8reSSY);
	CQZqc2kbw2.getVar().push_vector(CQzlCT1f1hNo.readDword());
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DISMEMBER, po_setCustomData_Dismember);


function po_onEndCurrentAni_Dismember(CQSzqIvxm)
{
	if(CQSzqIvxm.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQSzqIvxm);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DISMEMBER,po_onEndCurrentAni_Dismember);


function po_onTimeEvent_Dismember(CQf9KV87DOX, CQnNqRLLzX, CQGH2Upwpl2r)
{
	if(!CQf9KV87DOX) return false;
	CQf9KV87DOX.resetHitObjectList();
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DISMEMBER,po_onTimeEvent_Dismember);


function po_onAttack_Dismember(CQhaoabTN, CQpegXN3eLd, CQ3cF9PE, CQqfbbwmRp)
{
	if(!CQhaoabTN || CQqfbbwmRp)	return false;
	local CQK1DojgO2HG = CQhaoabTN.getTopCharacter();
	if(CQK1DojgO2HG)
	{
		local CQTJvKMG4 = CQhaoabTN.getVar().get_vector(1);
		local CQssB7AiuiB = CQhaoabTN.getVar().get_vector(0)*(1.0 + CQTJvKMG4*0.01)
		Attack_HolyFlameAdd(CQK1DojgO2HG, CQpegXN3eLd, null, CQqfbbwmRp, CQssB7AiuiB.tointeger());		
	}
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_DISMEMBER, po_onAttack_Dismember);

