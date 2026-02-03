
function checkExecutableSkill_DarkSlash(CQpw62AJIk)
{
	if (!CQpw62AJIk) return false;
	local CQfkhDsjOhPS2E = CQpw62AJIk.sq_IsUseSkill(SKILL_DARKSLASH);
	
	if (CQfkhDsjOhPS2E)
	{
		CQpw62AJIk.sq_IntVectClear();
		CQpw62AJIk.sq_IntVectPush(0);
		CQpw62AJIk.sq_AddSetStatePacket(STATE_DARKSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DarkSlash(CQPpBQ82YXtd)
{
	if (!CQPpBQ82YXtd) return false;
	return true;
}

function onSetState_DarkSlash(CQ9QWIIpIz81jm, CQtz8VQn3ss, CQB9WfhRyLjOk, CQvN8UNFZk)
{
	if(!CQ9QWIIpIz81jm) return;
	local CQDGOaPyjEvm = CQ9QWIIpIz81jm.sq_GetVectorData(CQB9WfhRyLjOk, 0);
	CQ9QWIIpIz81jm.setSkillSubState(CQDGOaPyjEvm);
	local CQRElZwYS2ClRj = sq_GetSkillLevel(CQ9QWIIpIz81jm, SKILL_DARKSLASH);

	CQ9QWIIpIz81jm.sq_StopMove();
	
	CQ9QWIIpIz81jm.sq_SetCurrentAnimation(CQDGOaPyjEvm == 0 ? ATSWORDMAN_ANI_DARKSLASH1:ATSWORDMAN_ANI_DARKSLASH2);
	ChangQingMagicSword(CQ9QWIIpIz81jm, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQDGOaPyjEvm == 0 ? ATSWORDMAN_ANI_DARKSLASH1:ATSWORDMAN_ANI_DARKSLASH2]);
	BodyCalldaimus(CQ9QWIIpIz81jm, CHANGEMAGICSWORDMAN_ANIMATIONTABLE[CQDGOaPyjEvm == 0 ? ATSWORDMAN_ANI_DARKSLASH1:ATSWORDMAN_ANI_DARKSLASH2]);
	CQ9QWIIpIz81jm.sq_SetCurrentAttackInfo(CQDGOaPyjEvm == 0 ? ATSWORDMAN_ATK_DARKSLASH1:ATSWORDMAN_ATK_DARKSLASH2);
	CQ9QWIIpIz81jm.sq_SetCurrentAttackBonusRate(CQ9QWIIpIz81jm.sq_GetBonusRateWithPassive(SKILL_DARKSLASH, STATE_DARKSLASH, 0,1.0));
	
	CQ9QWIIpIz81jm.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DarkSlash(CQiwL94B7hw)
{
	if(!CQiwL94B7hw) return;
	if(!CQiwL94B7hw.isMyControlObject()) return;
	local CQ1xQbGPpi31g = CQiwL94B7hw.getSkillSubState();
	switch(CQ1xQbGPpi31g)
	{
	case 1:
		CQiwL94B7hw.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQiwL94B7hw.sq_IntVectClear();
		CQiwL94B7hw.sq_IntVectPush(CQ1xQbGPpi31g + 1);
		CQiwL94B7hw.sq_AddSetStatePacket(STATE_DARKSLASH, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onProcCon_DarkSlash(CQUd4oyrNM)
{
	if(!CQUd4oyrNM) return;
	useDrawSwordSkillCount(CQUd4oyrNM, CQUd4oyrNM.getCurrentSkillIndex());	
}
