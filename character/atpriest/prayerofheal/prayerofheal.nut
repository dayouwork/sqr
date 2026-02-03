
function checkExecutableSkill_PrayerOfHeal(CQsIjuL33x)
{
	if (!CQsIjuL33x) return false;
	if(IsOnDepravitySevenSins(CQsIjuL33x)) return false;
	
	local CQazhtnjVK = CQsIjuL33x.sq_IsUseSkill(SKILL_PRAYEROFHEAL);
	
	if (CQazhtnjVK)
	{
		CQsIjuL33x.sq_AddSetStatePacket(STATE_PRAYEROFHEAL, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_PrayerOfHeal(CQ59GDd2l)
{
	if (!CQ59GDd2l) return false;
	if(IsOnDepravitySevenSins(CQ59GDd2l)) return false;
	return true;
}

function onSetState_PrayerOfHeal(CQwNb2XFGoi, CQZGNTan, CQzEyeUReg, CQOadAfB2uTI)
{
	if(!CQwNb2XFGoi) return;
	CQwNb2XFGoi.sq_StopMove();
	local CQ8eAMAyY = sq_GetSkillLevel(CQwNb2XFGoi, SKILL_PRAYEROFHEAL);

	CQwNb2XFGoi.sq_SetCurrentAnimation(ANI_ATPRIEST_PRAYEROFHEAL_BODY);
	if(IsOnHolyFlame(CQwNb2XFGoi))
		CQwNb2XFGoi.sq_AddStateLayerAnimation(4,CQwNb2XFGoi.sq_CreateCNRDAnimation("atanimation/holyflameweaponeffect/prayerofheal_body.ani"), 0, 0);
	CQwNb2XFGoi.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_PrayerOfHeal(CQWY9heYLdn)
{
	if(!CQWY9heYLdn) return;
	if(!CQWY9heYLdn.isMyControlObject()) return;
	CQWY9heYLdn.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}
