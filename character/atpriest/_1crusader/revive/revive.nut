

function checkExecutableSkill_Revive(CQyUaaZpZW1)
{
	if (!CQyUaaZpZW1) return false;
	local CQNkkXQU = false;
	for(local CQb6JdhRSz = 0; CQb6JdhRSz < CQyUaaZpZW1.getVar("revivePlayer").get_obj_vector_size(); CQb6JdhRSz++)
	{
		local CQFCmbNF7sIY = CQyUaaZpZW1.getVar("revivePlayer").get_obj_vector(CQb6JdhRSz);
		if(CQFCmbNF7sIY && CNSquirrelAppendage.sq_IsAppendAppendage(CQFCmbNF7sIY, "character/atpriest/_1crusader/revive/ap_revivewait.nut"))
			CQNkkXQU = true;
	}
	if(!CQNkkXQU)
	{
		try {sq_sendNotice(G_TXT_GLOABLE_STRING[2], sq_RGBA(255, 255, 255, 255), 0);} catch(ex){print("sq_sendNotice error!")}
		return false;
	}
	if(CQyUaaZpZW1.getVar("reviveCount").get_vector(0) < 1)
	{
		try {sq_sendNotice(G_TXT_GLOABLE_STRING[3], sq_RGBA(255, 255, 255, 255), 0);} catch(ex){print("sq_sendNotice error!")}
		return false;
	}
	
	local CQgS1pPup = CQyUaaZpZW1.sq_IsUseSkill(SKILL_REVIVE);
	if (CQgS1pPup)
	{
		CQyUaaZpZW1.sq_IntVectClear();
		CQyUaaZpZW1.sq_IntVectPush(0);
		CQyUaaZpZW1.sq_AddSetStatePacket(STATE_REVIVE, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Revive(CQoiULwYNTG)
{
	if (!CQoiULwYNTG) return false;
	for(local CQ2m17jB = 0; CQ2m17jB < CQoiULwYNTG.getVar("revivePlayer").get_obj_vector_size(); CQ2m17jB++)
	{
		local CQmTiYGAH2 = CQoiULwYNTG.getVar("revivePlayer").get_obj_vector(CQ2m17jB);
		if(CQmTiYGAH2 && CNSquirrelAppendage.sq_IsAppendAppendage(CQmTiYGAH2, "character/atpriest/_1crusader/revive/ap_revivewait.nut"))
			return true;
	}	
	return false;
}

function onEndCurrentAni_Revive(CQJ7RiucfjeH)
{
	if(!CQJ7RiucfjeH) return;
	if(!CQJ7RiucfjeH.isMyControlObject()) return;
	local CQk9SHc8I = CQJ7RiucfjeH.getSkillSubState();
	switch(CQk9SHc8I)
	{
	case 1:
		CQJ7RiucfjeH.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
		break;
	default:
		CQJ7RiucfjeH.sq_IntVectClear();
		CQJ7RiucfjeH.sq_IntVectPush(CQk9SHc8I + 1);
		CQJ7RiucfjeH.sq_AddSetStatePacket(STATE_REVIVE, STATE_PRIORITY_IGNORE_FORCE, true);
		break;
	}
}

function onChangeSkillEffect_Revive(CQaNY56X3Mo, CQ5GVzJe, CQwEWtilXu)
{
	if(!CQaNY56X3Mo) return;
	if(CQ5GVzJe != SKILL_REVIVE) return;
	local CQZwVFf5kBz7 = CQwEWtilXu.readDword();
	
}

function onKeyFrameFlag_Revive(CQzxr2Csi, CQOd7Tsq8OU)
{
	if (!CQzxr2Csi) return false;
	local CQ8MIrmj = sq_GetSkillLevel(CQzxr2Csi, SKILL_REVIVE);
	switch(CQOd7Tsq8OU)
	{
	case 402:
		if(CQzxr2Csi.isMyControlObject())
			sq_flashScreen(CQzxr2Csi,0, 0, 300, 153, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);	
		return true;
	}
	return true;
}
