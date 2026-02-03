
function checkExecutableSkill_MiracleChine(CQNTXf4PYDv)
{
	if (!CQNTXf4PYDv) return false;
	local CQb7eUHc = CQNTXf4PYDv.sq_IsUseSkill(SKILL_MIRACLECHINE);
	
	if (CQb7eUHc)
	{
		CQNTXf4PYDv.sq_IntVectClear();
		CQNTXf4PYDv.sq_IntVectPush(0);
		CQNTXf4PYDv.sq_AddSetStatePacket(STATE_MIRACLECHINE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_MiracleChine(CQFVXEu8hW)
{
	if (!CQFVXEu8hW) return false;
	return true;
}


function onEndCurrentAni_MiracleChine(CQgDeZcPAPjA)
{
	if(!CQgDeZcPAPjA) return;
	if(!CQgDeZcPAPjA.isMyControlObject()) return;
	local CQoF69Xe6 = CQgDeZcPAPjA.getSkillSubState();
	switch(CQoF69Xe6)
	{
	case 1:
		if(CQgDeZcPAPjA.sq_GetIntData(SKILL_MIRACLECHINE, 14) != 0) CQgDeZcPAPjA.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQgDeZcPAPjA.sq_IntVectClear();
		CQgDeZcPAPjA.sq_IntVectPush(CQoF69Xe6 + 1);
		CQgDeZcPAPjA.sq_AddSetStatePacket(STATE_MIRACLECHINE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}



function po_setState_MiracleChine(CQ2Eavalmev, CQmwkoUZ, CQJxJKfal5)
{
	local CQkdm6CqpQ33 = CQ2Eavalmev.getVar().get_vector(1)/400.0;
	switch(CQmwkoUZ)
	{
	case 10:
		local CQaM1cs4d = CQ2Eavalmev.getVar().GetAnimationMap("10", "passiveobject/changqing_751675335_new/atpriest/animation/atmiracleshine/michael_start_01.ani");
		CQ2Eavalmev.setCurrentAnimation(CQaM1cs4d);
		local CQ5HUukHehf = sq_CreateDrawOnlyObject(CQ2Eavalmev, "passiveobject/changqing_751675335_new/atpriest/animation/atmiracleshine/miracleshinelightarea.ani", 2, true);
		sq_setCurrentAxisPos(CQ5HUukHehf, 2, 0);
		sq_moveWithParent(CQ2Eavalmev, CQ5HUukHehf);
		CQ2Eavalmev.getVar("effect").push_obj_vector(CQ5HUukHehf);
		
		
		CQ2Eavalmev.setTimeEvent(10, 200, CQ2Eavalmev.getVar().get_vector(0)/200 + 1, true);
		break;
	case 11:
		local CQaM1cs4d = CQ2Eavalmev.getVar().GetAnimationMap("11", "passiveobject/changqing_751675335_new/atpriest/animation/atmiracleshine/michael_loop_01.ani");
		CQ2Eavalmev.setCurrentAnimation(CQaM1cs4d);
		break;
	case 12:
		CQ2Eavalmev.stopTimeEvent(10);
		local CQaM1cs4d = CQ2Eavalmev.getVar().GetAnimationMap("12", "passiveobject/changqing_751675335_new/atpriest/animation/atmiracleshine/michael_end_12.ani");
		CQ2Eavalmev.setCurrentAnimation(CQaM1cs4d);
		break;
	}
	
}
setState_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_MIRACLECHINE,po_setState_MiracleChine);


function po_onEndCurrentAni_MiracleChine(CQ8cRlW1O)
{
	local CQWfSWlDjbU = CQ8cRlW1O.getState();
	switch(CQWfSWlDjbU)
	{
	case 10:
		if(CQ8cRlW1O.isMyControlObject())
		   CQ8cRlW1O.addSetStatePacket(CQWfSWlDjbU + 1, null, STATE_PRIORITY_AUTO, false, "");
		break;
	default:
		if(CQ8cRlW1O.isMyControlObject())
			sq_SendDestroyPacketPassiveObject(CQ8cRlW1O);
		break;
	}
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_MIRACLECHINE, po_onEndCurrentAni_MiracleChine);


function po_onKeyFrameFlag_MiracleChine(CQV1YD3b, CQYJV1ofCd)
{
	if(!CQV1YD3b) return false;
	local CQSsWkvSqW6V = CQV1YD3b.getState();
	switch(CQSsWkvSqW6V)
	{
	case 12:
		destroyObjectByVar(CQV1YD3b, "effect");
		return true;
	}
	return true;
}
onKeyFrameFlag_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_MIRACLECHINE,po_onKeyFrameFlag_MiracleChine);


function po_procAppend_MiracleChine(CQfrVe8tD)
{
	local CQuvrPLc87h = CQfrVe8tD.getVar("objType").get_vector(0);
	if(CQuvrPLc87h == 0){
		if(sq_GetObjectTime(CQfrVe8tD) > 700)
			sq_SendDestroyPacketPassiveObject(CQfrVe8tD);
		return;
	}
	local CQMg7NEC = CQfrVe8tD.getState();
	if(CQMg7NEC == 11 && CQfrVe8tD.isMyControlObject()){
		local CQn3IhnOML = CQfrVe8tD.getCurrentAnimation();
		local CQG4lqNer5Zh = CQn3IhnOML.getCurrentTime();
		if(CQG4lqNer5Zh > CQfrVe8tD.getVar().get_vector(0))
			CQfrVe8tD.addSetStatePacket(CQMg7NEC + 1, null, STATE_PRIORITY_AUTO, false, "");
	}
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_MIRACLECHINE,po_procAppend_MiracleChine);








































