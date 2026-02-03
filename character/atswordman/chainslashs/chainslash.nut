
function checkExecutableSkill_AtChainSlash(CQtbAB52XB)
{
	if (!CQtbAB52XB) return false;
	local CQBhcgEGkc2g = CQtbAB52XB.sq_IsUseSkill(SKILL_CHAINSLASH);
	
	if (CQBhcgEGkc2g)
	{
		CQtbAB52XB.sq_IntVectClear();
		CQtbAB52XB.sq_IntVectPush(0);
		CQtbAB52XB.sq_IntVectPush(CQtbAB52XB.sq_GetInputDirection(0) != 4 ? CQtbAB52XB.sq_GetInputDirection(0):CQtbAB52XB.getDirection());
		CQtbAB52XB.sq_IntVectPush(CQtbAB52XB.sq_GetLevelData(SKILL_CHAINSLASH, 2, sq_GetSkillLevel(CQtbAB52XB, SKILL_CHAINSLASH)) + (sq_GetSkillLevel(CQtbAB52XB, SKILL_CHAINSLASHEX) > 0 ? 1:0));	
		CQtbAB52XB.sq_AddSetStatePacket(STATE_CHAINSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_AtChainSlash(CQY4CmnUDWujO)
{
	if (!CQY4CmnUDWujO) return false;
	return true;
}

function onSetState_AtChainSlash(CQSZrsdR8X, CQfP7CXNQzIB, CQuyedauMskGEh, CQMn6nUvcLH)
{
	if(!CQSZrsdR8X) return;
	CQSZrsdR8X.sq_StopMove();
	local CQnjsEM9KkbWa = CQSZrsdR8X.sq_GetVectorData(CQuyedauMskGEh, 0);
	CQSZrsdR8X.setSkillSubState(CQnjsEM9KkbWa);
	CQSZrsdR8X.setDirection(CQSZrsdR8X.sq_GetVectorData(CQuyedauMskGEh, 1));							
	CQSZrsdR8X.getVar("ChainSlashNum").setInt(0, CQSZrsdR8X.sq_GetVectorData(CQuyedauMskGEh, 2));		
	
	CQSZrsdR8X.sq_SetCurrentAnimation(ATSWORDMAN_ANI_CHAINSLASH01_BODY + CQnjsEM9KkbWa);
	ChangQingMagicSword(CQSZrsdR8X, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_CHAINSLASH01_BODY + CQnjsEM9KkbWa]);
	BodyCalldaimus(CQSZrsdR8X, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_CHAINSLASH01_BODY + CQnjsEM9KkbWa]);
	CQSZrsdR8X.sq_SetCurrentAttackInfo(CQSZrsdR8X.sq_GetVectorData(CQuyedauMskGEh, 2) == 1 ? ATSWORDMAN_ATK_CHAINSLASH2:ATSWORDMAN_ATK_CHAINSLASH1);
	CQSZrsdR8X.sq_SetCurrentAttackBonusRate(CQSZrsdR8X.sq_GetBonusRateWithPassive(SKILL_CHAINSLASH, STATE_CHAINSLASH, 0,1.0));
	CQSZrsdR8X.sq_SetMoveDirection(CQSZrsdR8X.getDirection(), ENUM_DIRECTION_NEUTRAL);
	CQSZrsdR8X.sq_SetStaticMoveInfo(0, 600, 600, false, -400, true);
	CQSZrsdR8X.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	
	if(sq_GetSkillLevel(CQSZrsdR8X, SKILL_HEAVYSWORDMASTERY) > 0 && CQSZrsdR8X.getWeaponSubType() == 3)	
		sq_SendMessage(CQSZrsdR8X, OBJECT_MESSAGE_SUPERARMOR, 1, 0);
}

function onEndState_AtChainSlash(CQG5TLAAgE, CQhXJ8eWtJek)
{
	if(!CQG5TLAAgE) return;
	if(CQhXJ8eWtJek != STATE_CHAINSLASH && sq_GetSkillLevel(CQG5TLAAgE, SKILL_HEAVYSWORDMASTERY) > 0 && CQG5TLAAgE.getWeaponSubType() == 3)
		sq_SendMessage(CQG5TLAAgE, OBJECT_MESSAGE_SUPERARMOR, 0, 0);
}

function onEndCurrentAni_AtChainSlash(CQqCmvTz4h5)
{
	if(!CQqCmvTz4h5) return;
	if(!CQqCmvTz4h5.isMyControlObject()) return;
	CQqCmvTz4h5.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onProcCon_AtChainSlash(CQKS2i2XnipBr)
{
	if(!CQKS2i2XnipBr) return;
	useDrawSwordSkillCount(CQKS2i2XnipBr, CQKS2i2XnipBr.getCurrentSkillIndex());	
	local CQTioJDIAM = CQKS2i2XnipBr.getSkillSubState();
	local CQsm25YQTRAs = CQKS2i2XnipBr.getVar("ChainSlashNum").getInt(0);
	if(CQsm25YQTRAs < 2 || sq_GetCurrentFrameIndex(CQKS2i2XnipBr) < 4) return;
	
	CQKS2i2XnipBr.setSkillCommandEnable(SKILL_CHAINSLASH, true);		
	local CQ6lix75oyzWqQ = CQKS2i2XnipBr.sq_IsEnterSkill(SKILL_CHAINSLASH);
	sq_SetKeyxEnable(CQKS2i2XnipBr, E_SKILL_COMMAND, true);
	if(sq_IsEnterCommand(CQKS2i2XnipBr, E_SKILL_COMMAND) || CQ6lix75oyzWqQ != -1)
	{
		local CQe8RAKKBVL = CQTioJDIAM + 1;
		if(CQTioJDIAM == 4) CQe8RAKKBVL = 0;
		CQKS2i2XnipBr.sq_IntVectClear();
		CQKS2i2XnipBr.sq_IntVectPush(CQsm25YQTRAs == 2 ? 5:CQe8RAKKBVL);
		CQKS2i2XnipBr.sq_IntVectPush(CQKS2i2XnipBr.sq_GetInputDirection(0) != 4 ? CQKS2i2XnipBr.sq_GetInputDirection(0):CQKS2i2XnipBr.getDirection());
		CQKS2i2XnipBr.sq_IntVectPush(CQsm25YQTRAs - 1);
		CQKS2i2XnipBr.sq_AddSetStatePacket(STATE_CHAINSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	
}
