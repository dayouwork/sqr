
function checkExecutableSkill_FlameOfBaptism(CQxTMuIpv)
{
	if (!CQxTMuIpv) return false;
	local CQP7uHqUOcQ = CQxTMuIpv.sq_IsUseSkill(SKILL_FLAMEOFBAPTISM);
	
	if (CQP7uHqUOcQ)
	{
		CQxTMuIpv.sq_AddSetStatePacket(STATE_FLAMEOFBAPTISM, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_FlameOfBaptism(CQ9Vf4hR)
{
	if (!CQ9Vf4hR) return false;
	return true;
}

function onSetState_FlameOfBaptism(CQtDSzNFy7, CQBoYWtuXwdj, CQvQADzYk, CQDzc24BD4T)
{
	if(!CQtDSzNFy7) return;
	local CQM9CkGA8 = CQtDSzNFy7.sq_GetVectorData(CQvQADzYk, 0);
	CQtDSzNFy7.setSkillSubState(CQM9CkGA8);
	local CQnNreyWEHn = sq_GetSkillLevel(CQtDSzNFy7, SKILL_FLAMEOFBAPTISM);

	CQtDSzNFy7.sq_StopMove();
	CQtDSzNFy7.sq_PlaySound("PW_FLAME_BAPTISM_01");
	CQtDSzNFy7.sq_SetCurrentAnimation(ANI_6_FLAMEOFBAPTISM_BODY);
	CQtDSzNFy7.setShowEquipmentLayer(10, false);
		
}

function onEndState_FlameOfBaptism(CQGG7Ax8, CQhEsNZXcn)
{
	if(!CQGG7Ax8) return;
	if(CQhEsNZXcn != STATE_FLAMEOFBAPTISM)
	{
		CQGG7Ax8.setShowEquipmentLayer(10, true);
		HolyFlameEnergyUse(CQGG7Ax8);
	}
}

function onEndCurrentAni_FlameOfBaptism(CQpwThEIKF5j)
{
	if(!CQpwThEIKF5j) return;
	if(!CQpwThEIKF5j.isMyControlObject()) return;
	CQpwThEIKF5j.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_FlameOfBaptism(CQ3xKQUlg, CQqdTIf5tvg, CQKMKVCs)
{
	if(!CQ3xKQUlg) return;
	if(CQqdTIf5tvg != SKILL_FLAMEOFBAPTISM) return;
	local CQTHmfsqn9 = CQKMKVCs.readDword();
	
}

function onKeyFrameFlag_FlameOfBaptism(CQsa2UkjArLI, CQ6eoa1JT)
{
	if (!CQsa2UkjArLI) return false;
	local CQergZSoo61 = sq_GetSkillLevel(CQsa2UkjArLI, SKILL_FLAMEOFBAPTISM);
	switch(CQ6eoa1JT)
	{
	case 403:	
		if(CQsa2UkjArLI.isMyControlObject())
		{
			local CQXYD9rn = CQsa2UkjArLI.sq_GetBonusRateWithPassive(SKILL_FLAMEOFBAPTISM, STATE_FLAMEOFBAPTISM, 0,1.0);
			local CQxgvbT1wK = CQsa2UkjArLI.sq_GetIntData(SKILL_FLAMEOFBAPTISM, 2);		
			local CQP3Do2FH4IM = CQsa2UkjArLI.sq_GetIntData(SKILL_FLAMEOFBAPTISM, 0);		
			CQsa2UkjArLI.sq_StartWrite();
			CQsa2UkjArLI.sq_WriteDword(SKILL_FLAMEOFBAPTISM);
			CQsa2UkjArLI.sq_WriteDword(CQXYD9rn);
			CQsa2UkjArLI.sq_WriteDword(CQxgvbT1wK);
			CQsa2UkjArLI.sq_WriteDword(IsOnHolyFlame(CQsa2UkjArLI) ? CQP3Do2FH4IM:0);
			CQsa2UkjArLI.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		return true;
	case 406:	
		CQsa2UkjArLI.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
		return true;
	case 411:	
		CQsa2UkjArLI.sq_PlaySound("PW_FLAME_BAPTISM_02");
		if(CQsa2UkjArLI.isMyControlObject())
			sq_SetMyShake(CQsa2UkjArLI, 3, 250);
		return true;
	}
	return true;
}


function po_onEndCurrentAni_FlameOfBaptism(CQ9LvKoyY)
{
    if(CQ9LvKoyY.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ9LvKoyY);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FLAMEOFBAPTISM, po_onEndCurrentAni_FlameOfBaptism);


function po_onAttack_FlameOfBaptism(CQtOB6vfIHG, CQBtWc8B, CQvb8uLPtn, CQihOGpcZDel)
{
	local CQ14z4b8Uf4 = CQtOB6vfIHG.getTopCharacter();
	if(CQ14z4b8Uf4)
	{
		local CQUZZzBO = CQtOB6vfIHG.getVar().get_vector(1);
		local CQHPlWOe7A = CQtOB6vfIHG.getVar().get_vector(0)*(1.0 + CQUZZzBO*0.01)
		Attack_HolyFlameAdd(CQ14z4b8Uf4, CQBtWc8B, null, CQihOGpcZDel, CQHPlWOe7A.tointeger());		
	}
    return 0;
}
onAttack_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_FLAMEOFBAPTISM, po_onAttack_FlameOfBaptism);
