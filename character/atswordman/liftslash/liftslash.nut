
function checkExecutableSkill_LiftSlash(CQHfqKx8xvfP)
{
	if (!CQHfqKx8xvfP) return false;
	
	local CQ42375XJyPu9g = CQHfqKx8xvfP.sq_IsUseSkill(SKILL_LIFTSLASH);
	if (CQ42375XJyPu9g)
	{
		CQHfqKx8xvfP.sq_AddSetStatePacket(STATE_LIFTSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_LiftSlash(CQQKpcJeRVlm4)
{
	if (!CQQKpcJeRVlm4) return false;
	return true;
}

function onSetState_LiftSlash(CQLIhuUlWc, CQlWGGf54WUd, CQIvb4CanXNRMw, CQ7gNzsqPlW)
{
	if(!CQLIhuUlWc) return;
	local CQr3yWmjks6XH = sq_GetSkillLevel(CQLIhuUlWc, SKILL_LIFTSLASH);

	CQLIhuUlWc.sq_StopMove();
	CQLIhuUlWc.sq_SetCurrentAnimation(ATSWORDMAN_ANI_LIFTSLASH);
	ChangQingMagicSword(CQLIhuUlWc, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_LIFTSLASH]);
	BodyCalldaimus(CQLIhuUlWc, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_LIFTSLASH]);
	CQLIhuUlWc.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_LIFTSLASH);
	CQLIhuUlWc.sq_SetCurrentAttackBonusRate(CQLIhuUlWc.sq_GetBonusRateWithPassive(SKILL_LIFTSLASH, STATE_LIFTSLASH, 0,1.0));
	sq_SetCurrentAttacknUpForce(sq_GetCurrentAttackInfo(CQLIhuUlWc), sq_GetLevelData(CQLIhuUlWc, SKILL_LIFTSLASH, 2, CQr3yWmjks6XH));
	
	CQLIhuUlWc.sq_SetStaticMoveInfo(0, 50, 50, false);
	CQLIhuUlWc.sq_SetMoveDirection(CQLIhuUlWc.getDirection(), ENUM_DIRECTION_NEUTRAL);
		
	CQLIhuUlWc.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_LiftSlash(CQCLNDRHiL)
{
	if(!CQCLNDRHiL) return;
	if(!CQCLNDRHiL.isMyControlObject()) return;
	CQCLNDRHiL.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProc_LiftSlash(CQcOy2So8khp)
{
	if(!CQcOy2So8khp) return;
	if(CQcOy2So8khp.sq_GetInputDirection(0) == sq_GetOppositeDirection(CQcOy2So8khp.getDirection()))
		CQcOy2So8khp.sq_SetStaticMoveInfo(0, 0, 0, false);
	else if(CQcOy2So8khp.sq_GetInputDirection(0) == CQcOy2So8khp.getDirection())
		CQcOy2So8khp.sq_SetStaticMoveInfo(0, 80, 80, false);
}

function onAttack_LiftSlash(CQAt9krnQpDwSq, CQdbPeT1G2c, CQyhxA3DchZgD, CQN4XNFysi)
{
	if(!CQAt9krnQpDwSq || CQN4XNFysi)	return false;
	if(!CQdbPeT1G2c.isObjectType(17)) 	return false;
	onAttack_ChangeSword(CQAt9krnQpDwSq, CQdbPeT1G2c, CQyhxA3DchZgD, CQN4XNFysi, false);
	onAttack_ChangeSword(CQAt9krnQpDwSq, CQdbPeT1G2c, CQyhxA3DchZgD, CQN4XNFysi, true);
	return true;
}

function onProcCon_LiftSlash(CQbZehtf2N2X)
{
	if(!CQbZehtf2N2X) return;
	useDrawSwordSkillCount(CQbZehtf2N2X, CQbZehtf2N2X.getCurrentSkillIndex());	
}
