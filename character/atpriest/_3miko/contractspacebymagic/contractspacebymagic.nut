
function checkExecutableSkill_ContractSpaceByMagic(CQiJp6pZZuA)
{
	if (!CQiJp6pZZuA) return false;
	local CQ1shxba = CQiJp6pZZuA.sq_IsUseSkill(SKILL_CONTRACTSPACEBYMAGIC);
	
	if (CQ1shxba)
	{
		CQiJp6pZZuA.sq_IntVectClear();
		CQiJp6pZZuA.sq_IntVectPush(0);
		CQiJp6pZZuA.sq_AddSetStatePacket(STATE_CONTRACTSPACEBYMAGIC, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ContractSpaceByMagic(CQUrpy9TAY)
{
	if (!CQUrpy9TAY) return false;
	return true;
}

function onSetState_ContractSpaceByMagic(CQHYhGO46tmK, CQjRF3QHo, CQE2blhmBzt, CQ4KNWNh)
{
	if(!CQHYhGO46tmK) return;
	local CQQIySP1HZ = CQHYhGO46tmK.sq_GetVectorData(CQE2blhmBzt, 0);
	CQHYhGO46tmK.setSkillSubState(CQQIySP1HZ);
	local CQIWd1eifTjx = sq_GetSkillLevel(CQHYhGO46tmK, SKILL_CONTRACTSPACEBYMAGIC);
	
	switch(CQQIySP1HZ)
	{
	case 0:
		CQHYhGO46tmK.sq_StopMove();
		CQHYhGO46tmK.sq_SetCurrentAnimation(ANI_6_CONTRACTSPACEBYMAGICCAST_02);
		break;
	case 1:
		CQHYhGO46tmK.sq_SetCurrentAnimation(ANI_6_CONTRACTSPACEBYMAGICAPPEAR_03);
		local CQ7bPU5bIEF = CQHYhGO46tmK.sq_GetVectorData(CQE2blhmBzt, 1);
		local CQrh9aHf = CQHYhGO46tmK.sq_GetVectorData(CQE2blhmBzt, 2);
		if(!sq_IsValidActiveStatus(CQHYhGO46tmK, ACTIVESTATUS_HOLD))
			CQHYhGO46tmK.sq_SetfindNearLinearMovablePos(CQ7bPU5bIEF, CQrh9aHf, CQHYhGO46tmK.getXPos(), CQHYhGO46tmK.getYPos(), 10);
		if(CQHYhGO46tmK.isMyControlObject())
		{
			CQHYhGO46tmK.sq_StartWrite();
			CQHYhGO46tmK.sq_WriteDword(SKILL_CONTRACTSPACEBYMAGIC);
			CQHYhGO46tmK.sq_WriteDword(1000);
			CQHYhGO46tmK.sq_SendCreatePassiveObjectPacket(24382, 0, 0, 0, 0);
		}
		break;
	}
	CQHYhGO46tmK.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_ContractSpaceByMagic(CQC4PXuSbj)
{
	if(!CQC4PXuSbj) return;
	if(!CQC4PXuSbj.isMyControlObject()) return;
	local CQcZx9ctXowS = CQC4PXuSbj.getSkillSubState();
	switch(CQcZx9ctXowS)
	{
	case 1:
		CQC4PXuSbj.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		local CQAPZb6cj = CQC4PXuSbj.sq_GetIntData(SKILL_CONTRACTSPACEBYMAGIC, 0);
		local CQdywpJCSgi = CQC4PXuSbj.sq_GetIntData(SKILL_CONTRACTSPACEBYMAGIC, 1);
		
		local CQyu5KUO = CQC4PXuSbj.getXPos();
		local CQNUa7feqB = CQC4PXuSbj.getYPos();
		if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_UP, ENUM_SUBKEY_TYPE_ALL))
			CQNUa7feqB = CQC4PXuSbj.getYPos() - CQdywpJCSgi;
		else if(sq_IsKeyDown(OPTION_HOTKEY_MOVE_DOWN, ENUM_SUBKEY_TYPE_ALL))
			CQNUa7feqB = CQC4PXuSbj.getYPos() + CQdywpJCSgi;
		else
		{
			if(CQC4PXuSbj.sq_GetInputDirection(0) == CQC4PXuSbj.getDirection())	
				CQyu5KUO = sq_GetDistancePos(CQC4PXuSbj.getXPos(), CQC4PXuSbj.getDirection(), CQAPZb6cj);
			else
				CQyu5KUO = sq_GetDistancePos(CQC4PXuSbj.getXPos(), CQC4PXuSbj.getDirection(), -CQAPZb6cj);
		}
		CQC4PXuSbj.sq_IntVectClear();
		CQC4PXuSbj.sq_IntVectPush(1);
		CQC4PXuSbj.sq_IntVectPush(CQyu5KUO);
		CQC4PXuSbj.sq_IntVectPush(CQNUa7feqB);
		CQC4PXuSbj.sq_AddSetStatePacket(STATE_CONTRACTSPACEBYMAGIC, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}


function po_setCustomData_ContractSpaceByMagic(CQbkkYC6Ncl3, CQF6EuILx)
{
    local CQgCjHqwaCn = sq_GetCustomAttackInfo(CQbkkYC6Ncl3, 58);
    sq_SetCurrentAttackBonusRate(CQgCjHqwaCn, CQF6EuILx.readDword());
    sq_SetCurrentAttackInfo(CQbkkYC6Ncl3, CQgCjHqwaCn);
	setCurrentAnimationFromCutomIndex(CQbkkYC6Ncl3, 84);
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CONTRACTSPACEBYMAGIC, po_setCustomData_ContractSpaceByMagic);


function po_onEndCurrentAni_ContractSpaceByMagic(CQoSH4gT)
{
    if(CQoSH4gT.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQoSH4gT);
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_CONTRACTSPACEBYMAGIC, po_onEndCurrentAni_ContractSpaceByMagic);
