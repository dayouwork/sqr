
function checkExecutableSkill_BlessOfAngel(CQ8bme3Hi)
{
    if (!CQ8bme3Hi) return false;
    if(!removeSkill_BlessOfAngel(CQ8bme3Hi)) return false;
	
    local CQWn2AooVY7 = CQ8bme3Hi.sq_IsUseSkill(SKILL_BLESSOFANGEL);
    if (CQWn2AooVY7)
    {
        CQ8bme3Hi.sq_AddSetStatePacket(STATE_BLESSOFANGEL, STATE_PRIORITY_IGNORE_FORCE, false);
        return true;
    }
    return false;
}

function checkCommandEnable_BlessOfAngel(CQVjoMvn)
{
	if (!CQVjoMvn) return false;
	return true;
}

function onEndCurrentAni_BlessOfAngel(CQY6Rh9MFV)
{
	if(!CQY6Rh9MFV) return;
	if(!CQY6Rh9MFV.isMyControlObject()) return;
	CQY6Rh9MFV.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_BlessOfAngel(CQSCiQZD9xNE, CQdSRIEb, CQyiDVnd15)
{
	if(!CQSCiQZD9xNE) return;
	if(CQdSRIEb != SKILL_BLESSOFANGEL) return;
	local CQFmvRNVYlEn = CQyiDVnd15.readDword();
	
}

function onKeyFrameFlag_BlessOfAngel(CQgTVUPtLag, CQo7Wawc)
{
	if (!CQgTVUPtLag) return false;
	local CQ2V8Xj7yj = sq_GetSkillLevel(CQgTVUPtLag, SKILL_BLESSOFANGEL);
	
	UseSkill_BlessOfAngel(CQgTVUPtLag);
	return true;
}



function po_setCustomData_BlessOfAngel(CQmDW9MO6pZH, CQJo7bAem)
{
	local CQkqIpcTVb2 = CQJo7bAem.readDword();
	local CQallK6L = CQmDW9MO6pZH.getTopCharacter();
	if(!CQallK6L && CQmDW9MO6pZH.isMyControlObject())
	{
		sq_SendDestroyPacketPassiveObject(CQmDW9MO6pZH);
		return;
	}
	
	local CQ58L7JapN = CQJo7bAem.readDword();
	local CQwBQcimdYI8 = CQJo7bAem.readDword();
	local CQZG3uY3e = CQJo7bAem.readDword();
	local CQzEpH7HJCH = CQJo7bAem.readDword();
	local CQOa34sm = CQJo7bAem.readDword();
	local CQ8epzmgOI = CQJo7bAem.readDword();
	CQmDW9MO6pZH.getVar().push_vector(CQ58L7JapN);		
	CQmDW9MO6pZH.getVar().push_vector(100);		
	CQmDW9MO6pZH.getVar().push_vector(CQkqIpcTVb2);		
	CQmDW9MO6pZH.getVar().push_vector(CQJo7bAem.readDword());		
	CQmDW9MO6pZH.getVar().push_vector(CQJo7bAem.readDword());		
	CQmDW9MO6pZH.getVar().push_vector(CQJo7bAem.readDword());		
	CQmDW9MO6pZH.getVar().push_vector(CQJo7bAem.readDword());		
	
	local CQWchtRM45ei = sq_GetObject(CQmDW9MO6pZH, 273, CQ58L7JapN);
	CQWchtRM45ei = sq_GetCNRDObjectToSQRCharacter(CQWchtRM45ei);		
	
	if(!CQWchtRM45ei)
		sq_SendDestroyPacketPassiveObject(CQmDW9MO6pZH);
	else
	{
		CQmDW9MO6pZH.setMapFollowParent(CQWchtRM45ei);
		CQmDW9MO6pZH.setMapFollowType(1);
		
		
		local CQVfFDViu = "character/atpriest/_1crusader/blessofangel/ap_blessofangel.nut";
		local CQY1b2OvCap = CNSquirrelAppendage.sq_AppendAppendage(CQWchtRM45ei, CQallK6L, SKILL_BLESSOFANGEL, false, CQVfFDViu, false);
		if(CQY1b2OvCap)
		{
			CQY1b2OvCap.getVar("info").clear_vector();
			CQY1b2OvCap.getVar("info").push_vector(CQZG3uY3e);
			CQY1b2OvCap.getVar("info").push_vector(CQzEpH7HJCH);
			CQY1b2OvCap.getVar("info").push_vector(CQOa34sm);
			CQY1b2OvCap.sq_SetValidTime(CQwBQcimdYI8);
			CQY1b2OvCap.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_BLESSOFANGEL, CQ8epzmgOI);
			CQY1b2OvCap.setEnableIsBuff(true);
			CNSquirrelAppendage.sq_Append(CQY1b2OvCap, CQWchtRM45ei, CQallK6L, true);
			CQY1b2OvCap.setBuffIconImage(131);
		}
		
		if(CQmDW9MO6pZH.isMyControlObject())
			CQmDW9MO6pZH.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
	}
	
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BLESSOFANGEL, po_setCustomData_BlessOfAngel);


function po_onTimeEvent_BlessOfAngel(CQSJNkQd, CQfsye3SDU, CQurdAFW8pxL)
{
	if(!CQSJNkQd) return false;
	switch(CQfsye3SDU)
	{
	case 0:
		CQSJNkQd.resetHitObjectList();
		break;
	case 1:
		if(CQSJNkQd.isMyControlObject())
			CQSJNkQd.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
		break;
	}
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BLESSOFANGEL,po_onTimeEvent_BlessOfAngel);


function po_onEndCurrentAni_BlessOfAngel(CQGYtNtxE1L)
{
    local CQhR9hzC = CQGYtNtxE1L.getState();
    switch(CQhR9hzC)
    {
    case 12:
        if(CQGYtNtxE1L.isMyControlObject())
            sq_SendDestroyPacketPassiveObject(CQGYtNtxE1L);
        break;
    default:
        if(CQGYtNtxE1L.isMyControlObject())
            CQGYtNtxE1L.addSetStatePacket(CQhR9hzC + 1, null, STATE_PRIORITY_AUTO, false, "");
        break;
    }
}
onEndCurrentAni_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_BLESSOFANGEL, po_onEndCurrentAni_BlessOfAngel);


