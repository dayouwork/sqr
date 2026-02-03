
function checkExecutableSkill_DrillingNeck(CQyyX61)
{
	if (!CQyyX61) return false;
	local CQNnecSFA = CQyyX61.sq_IsUseSkill(SKILL_DRILLINGNECK);
	
	if (CQNnecSFA)
	{
		CQyyX61.sq_IntVectClear();
		CQyyX61.sq_IntVectPush(0);
		CQyyX61.sq_AddSetStatePacket(STATE_DRILLINGNECK, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_DrillingNeck(CQbj6yry6EJ)
{
	if (!CQbj6yry6EJ) return false;
	return true;
}

function onSetState_DrillingNeck(CQF5sGTf, CQgXT4JBBh, CQoAJli, CQ2umWvcE)
{
	if(!CQF5sGTf) return;
	local CQmUJS88fvE = CQF5sGTf.sq_GetVectorData(CQoAJli, 0);
	CQF5sGTf.setSkillSubState(CQmUJS88fvE);
	local CQJkm1LP = sq_GetSkillLevel(CQF5sGTf, SKILL_DRILLINGNECK);

	CQF5sGTf.sq_StopMove();
	CQF5sGTf.sq_SetCurrentAnimation(ANI_9_NEEDLER_BODY);
	CQF5sGTf.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
}

function onEndCurrentAni_DrillingNeck(CQk62kpeKB)
{
	if(!CQk62kpeKB) return;
	if(!CQk62kpeKB.isMyControlObject()) return;
	local CQw8iwglb = CQk62kpeKB.getSkillSubState();
	switch(CQw8iwglb)
	{
	case 0:
		CQk62kpeKB.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQk62kpeKB.sq_IntVectClear();
		CQk62kpeKB.sq_IntVectPush(CQw8iwglb + 1);
		CQk62kpeKB.sq_AddSetStatePacket(STATE_DRILLINGNECK, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

