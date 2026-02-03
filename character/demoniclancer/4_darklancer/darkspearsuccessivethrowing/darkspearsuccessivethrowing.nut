
function checkExecutableSkill_DarkSpearSuccessivethrowing(CQQDEsYY)
{
	if (!CQQDEsYY) return false;
	local CQLojC7Brk = CQQDEsYY.sq_IsUseSkill(SKILL_DARKSPEARSUCCESSIVETHROWING);
	
	if (CQLojC7Brk)
	{
		CQQDEsYY.sq_AddSetStatePacket(STATE_DARKSPEARSUCCESSIVETHROWING, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkSpearSuccessivethrowing(CQlqHdK)
{
	if (!CQlqHdK) return false;
	return true;
}

function onSetState_DarkSpearSuccessivethrowing(CQIlUnorb, CQ781Ev8Ph6, CQrBuLVX, CQCFf8IsiF)
{
	if(!CQIlUnorb) return;
	local CQcpSvq = sq_GetSkillLevel(CQIlUnorb, SKILL_DARKSPEARSUCCESSIVETHROWING);

	CQIlUnorb.sq_StopMove();
	CQIlUnorb.sq_PlaySound("DL_DARK_SPEAR_SUCCESSIVE_01");
	CQIlUnorb.sq_SetCurrentAnimation(ANI_9_DARKSPEARSUCCESSIVETHROWINGAB_BODY);
	CQIlUnorb.sq_SetCurrentAttackInfo(ATK_9_DARKSPEARSUCCESSIVETHROWING);
	CQIlUnorb.sq_SetCurrentAttackBonusRate(CQIlUnorb.sq_GetBonusRateWithPassive(SKILL_DARKSPEARSUCCESSIVETHROWING, STATE_DARKSPEARSUCCESSIVETHROWING, 0,1.0));
	
	DemonicLancerSetStaticSpeed(CQIlUnorb);
	if(CQcpSvq > 5)
		sq_SendMessage(CQIlUnorb, OBJECT_MESSAGE_INVINCIBLE, 1, 0);
}

function onEndCurrentAni_DarkSpearSuccessivethrowing(CQyQfig5Qyc)
{
	if(!CQyQfig5Qyc) return;
	if(!CQyQfig5Qyc.isMyControlObject()) return;
	CQyQfig5Qyc.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onEndState_DarkSpearSuccessivethrowing(CQNzSJNJ, CQb9c5Pqx9)
{
	if(!CQNzSJNJ) return;
	destroyObjectByVar(CQNzSJNJ, "DarkSpearSuccessivethrowingPool");
	if(sq_GetSkillLevel(CQNzSJNJ, SKILL_DARKSPEARSUCCESSIVETHROWING) > 5)
		sq_SendMessage(CQNzSJNJ, OBJECT_MESSAGE_INVINCIBLE, 0, 0);
}

function onTimeEvent_DarkSpearSuccessivethrowing(CQFNCxz, CQgGry411, CQoH7FGoWl9)
{
	if(!CQFNCxz) return false;
	CQFNCxz.resetHitObjectList();
	return false;
}

function onAttack_DarkSpearSuccessivethrowing(CQ2ss3yn, CQmrTlx1hL, CQJYsr5, CQkRTSEy6)
{
	if(!CQ2ss3yn || CQkRTSEy6)	return false;
	if(!CQmrTlx1hL.isObjectType(17)) 	return false;
	onAttack_AddEncroach_1(CQ2ss3yn, CQmrTlx1hL, CQJYsr5, CQkRTSEy6, 100);	
	return true;
}


function po_setCustomData_DarkSpearSuccessivethrowing(CQa2K1nfoHV, CQ5KmjfV)
{
	local CQwI2wCPzi = CQa2K1nfoHV.getTopCharacter();
	CQwI2wCPzi = sq_GetCNRDObjectToCharacter(CQwI2wCPzi);
	if(!CQwI2wCPzi) 
	{
		if(CQa2K1nfoHV.isMyControlObject()) sq_SendDestroyPacketPassiveObject(CQa2K1nfoHV);
		return;
	}
	local CQZWoOs = CQ5KmjfV.readDword();
	local CQzvgBm7d = sq_GetIntData(CQwI2wCPzi, SKILL_ENCROACH, 0)*0.001;			
	CQa2K1nfoHV.getVar("encroach0").setInt(0, (CQZWoOs*CQzvgBm7d).tointeger());		
	
	setCurrentAnimationFromCutomIndex(CQa2K1nfoHV, 177);
	local CQOgFg1ZeyA = sq_GetCustomAttackInfo(CQa2K1nfoHV, 123);
	sq_SetCurrentAttackBonusRate(CQOgFg1ZeyA, CQZWoOs);
	sq_SetCurrentAttackInfo(CQa2K1nfoHV, CQOgFg1ZeyA);
}
setCustomData_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSPEARSUCCESSIVETHROWING, po_setCustomData_DarkSpearSuccessivethrowing);


function po_onEndCurrentAni_DarkSpearSuccessivethrowing(CQ83RmSe)
{
	if(CQ83RmSe.isMyControlObject())
		sq_SendDestroyPacketPassiveObject(CQ83RmSe);
}
onEndCurrentAni_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSPEARSUCCESSIVETHROWING, po_onEndCurrentAni_DarkSpearSuccessivethrowing);


function po_onAttack_DarkSpearSuccessivethrowing(CQWLDsrTvx, CQVOvCT, CQftBd2aj, CQubWuDq)
{
	onAttack_AddEncroach_2(CQWLDsrTvx, CQVOvCT, CQftBd2aj, CQubWuDq, CQWLDsrTvx.getVar("encroach0").getInt(0));	
    
    return 0;
}
onAttack_ChangQing_751675335_DemonicLancer_Tab.rawset(SKILL_DARKSPEARSUCCESSIVETHROWING, po_onAttack_DarkSpearSuccessivethrowing);


