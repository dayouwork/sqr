
function checkExecutableSkill_LightOfHaptism(CQvcyJTgc)
{
	if (!CQvcyJTgc) return false;
	local CQDfd63MsvH = CQvcyJTgc.sq_IsUseSkill(SKILL_LIGHTOFHAPTISM);
	
	if (CQDfd63MsvH)
	{
		CQvcyJTgc.sq_IntVectClear();
		CQvcyJTgc.sq_IntVectPush(0);
		CQvcyJTgc.sq_AddSetStatePacket(STATE_LIGHTOFHAPTISM, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_LightOfHaptism(CQR1PxoD)
{
	if (!CQR1PxoD) return false;
	return true;
}

function onSetState_LightOfHaptism(CQiJxyvbt8, CQ1sXF8dZxrl, CQUre3LVU, CQHY6lptS6p)
{
	if(!CQiJxyvbt8) return;
	local CQjgwrbx = CQiJxyvbt8.sq_GetVectorData(CQUre3LVU, 0);
	CQiJxyvbt8.setSkillSubState(CQjgwrbx);
	local CQp35SB7oa = sq_GetSkillLevel(CQiJxyvbt8, SKILL_LIGHTOFHAPTISM);

	switch(CQjgwrbx)
	{
	case 0:
		CQiJxyvbt8.getVar("BlessOfAngelSkill").setBool(SKILL_LIGHTOFHAPTISM , false);	
		CQiJxyvbt8.getVar("ZealOfFaithSkills").setBool(SKILL_LIGHTOFHAPTISM , false);	
		CQiJxyvbt8.sq_StopMove();
		CQiJxyvbt8.sq_SetCurrentAnimation(ANI_6_ATLIGHTOFHAPTISM_CASTING_BODY);
		break;
	case 1:
		CQiJxyvbt8.sq_SetCurrentAnimation(ANI_6_ATLIGHTOFHAPTISM_SHOOT_BODY);
		
		if(CQiJxyvbt8.isMyControlObject())
		{
			local CQ3La1OOB4x = CQiJxyvbt8.sq_GetPowerWithPassive(SKILL_LIGHTOFHAPTISM, STATE_HOLYFLASH, 0,-1, 1.0);
			local CQqZkjQw = CQiJxyvbt8.sq_GetIntData(SKILL_LIGHTOFHAPTISM, 0);		
			
			CQiJxyvbt8.sq_StartWrite();
			CQiJxyvbt8.sq_WriteDword(SKILL_LIGHTOFHAPTISM);
			CQiJxyvbt8.sq_WriteDword(CQ3La1OOB4x);
			CQiJxyvbt8.sq_WriteDword(CQqZkjQw);
			CQiJxyvbt8.sq_SendCreatePassiveObjectPacket(24382, 0, CQiJxyvbt8.sq_GetInputDirection(1) == 3 ? 100:250, 0, 0);
		}
		break;
	}
	CQiJxyvbt8.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LightOfHaptism(CQsPJwjTHGqQ)
{
	if(!CQsPJwjTHGqQ) return;
	if(!CQsPJwjTHGqQ.isMyControlObject()) return;
	local CQ6yUOMLf = CQsPJwjTHGqQ.getSkillSubState();
	switch(CQ6yUOMLf)
	{
	case 1:
		CQsPJwjTHGqQ.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQsPJwjTHGqQ.sq_IntVectClear();
		CQsPJwjTHGqQ.sq_IntVectPush(CQ6yUOMLf + 1);
		CQsPJwjTHGqQ.sq_AddSetStatePacket(STATE_LIGHTOFHAPTISM, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_LightOfHaptism(CQen1BAarny, CQXjUgxm, CQx51m53bd)
{
	if(!CQen1BAarny) return;
	if(CQXjUgxm != SKILL_LIGHTOFHAPTISM) return;
	local CQPXusHHXYkS = CQx51m53bd.readDword();
	
}

function onProcCon_LightOfHaptism(CQ9AfCuUk)
{
	if(!CQ9AfCuUk) return;
	
}


function po_setCustomData_LightOfHaptism(CQtuSccgi8v, CQBUYu6M)
{
    local CQvkVHKuqO = sq_GetCustomAttackInfo(CQtuSccgi8v, 7);
    sq_SetCurrentAttackPower(CQvkVHKuqO, CQBUYu6M.readDword());
    sq_SetCurrentAttackInfo(CQtuSccgi8v, CQvkVHKuqO);
	sq_ChangeDrawLayer(CQtuSccgi8v, 2);
	
    local CQD7r4mvF643 = CQtuSccgi8v.getCustomAnimation(10);
    local CQRVCzRdx = CQBUYu6M.readDword() / 100.0;
    CQD7r4mvF643.setImageRateFromOriginal(CQRVCzRdx, CQRVCzRdx);
    CQD7r4mvF643.setAutoLayerWorkAnimationAddSizeRate(CQRVCzRdx);
    sq_SetAttackBoundingBoxSizeRate(CQD7r4mvF643, CQRVCzRdx, CQRVCzRdx, CQRVCzRdx);
    CQtuSccgi8v.setCurrentAnimation(CQD7r4mvF643);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIGHTOFHAPTISM, po_setCustomData_LightOfHaptism);


function po_onEndCurrentAni_LightOfHaptism(CQiDrWVAaJf)
{
    if(CQiDrWVAaJf.isMyControlObject())
        sq_SendDestroyPacketPassiveObject(CQiDrWVAaJf);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIGHTOFHAPTISM, po_onEndCurrentAni_LightOfHaptism);


function po_onKeyFrameFlag_LightOfHaptism(CQ1o7DIW, CQUqI2qxWm)
{
	if(CQ1o7DIW.isMyControlObject())
		sq_SetMyShake(CQ1o7DIW, 5, 200);
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_LIGHTOFHAPTISM,po_onKeyFrameFlag_LightOfHaptism);

