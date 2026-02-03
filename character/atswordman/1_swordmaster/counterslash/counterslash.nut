
function checkExecutableSkill_CounterSlash(CQpIQrV4srRW)
{
	if (!CQpIQrV4srRW) return false;
	local CQzmgxTRoNcgN = CQpIQrV4srRW.sq_IsUseSkill(SKILL_COUNTERSLASH);
	
	if (CQzmgxTRoNcgN)
	{
		CQpIQrV4srRW.sq_AddSetStatePacket(STATE_COUNTERSLASH, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_CounterSlash(CQUHmTTnCWI56)
{
	if (!CQUHmTTnCWI56) return false;
	return false;
}

function onSetState_CounterSlash(CQICQMayodEcD, CQkz2sVYk2wX4, CQa9oXIBih, CQ5NgdqAVoio)
{
	if(!CQICQMayodEcD) return;
	CQICQMayodEcD.sq_StopMove();
	CQICQMayodEcD.sq_SetCurrentAnimation(ATSWORDMAN_ANI_COUNTERSLASH);
	ChangQingMagicSword(CQICQMayodEcD, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[ATSWORDMAN_ANI_COUNTERSLASH]);
	CQICQMayodEcD.sq_SetCurrentAttackInfo(ATSWORDMAN_ATK_COUNTERSLASH);
	CQICQMayodEcD.sq_SetCurrentAttackBonusRate(CQICQMayodEcD.sq_GetBonusRateWithPassive(SKILL_COUNTERSLASH, STATE_COUNTERSLASH, 0,1.0));
		
	CQICQMayodEcD.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_CounterSlash(CQwGFn2WQMdwMf)
{
	if(!CQwGFn2WQMdwMf) return;
	if(!CQwGFn2WQMdwMf.isMyControlObject()) return;
	CQwGFn2WQMdwMf.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onKeyFrameFlag_CounterSlash(CQZEvpD8GvP, CQzwBLWXcylRH)
{
	if (!CQZEvpD8GvP) return false;
	CQZEvpD8GvP.resetHitObjectList();
	return true;
}

function onProcCon_CounterSlash(CQWxt8lrsB)
{
	if(!CQWxt8lrsB) return;
	useDrawSwordSkillCount(CQWxt8lrsB, CQWxt8lrsB.getCurrentSkillIndex());	
}
