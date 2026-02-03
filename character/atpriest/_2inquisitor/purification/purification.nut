
function checkExecutableSkill_Purification(CQQOeq4Yw)
{
	if (!CQQOeq4Yw) return false;
	local CQLt5sGBGWz = false;
	for(local CQ7baCyA = 0; CQ7baCyA < CQQOeq4Yw.getVar("HolyFlameobject").get_obj_vector_size(); CQ7baCyA++)
	{
		local CQrhkY9rs8mK = CQQOeq4Yw.getVar("HolyFlameobject").get_obj_vector(CQ7baCyA);
		if(CQrhkY9rs8mK)
			CQLt5sGBGWz = true;
	}
	if(CQLt5sGBGWz == false && sq_GetIntData(CQQOeq4Yw, SKILL_PURIFICATION, 3) == 0)
	{
		try {sq_sendNotice(G_TXT_GLOABLE_STRING[4], sq_RGBA(255, 255, 255, 255), 0)} catch(ex){print("error!")}
		return false;
	}
	local CQC4auZ8g = CQQOeq4Yw.sq_IsUseSkill(SKILL_PURIFICATION);
	if(CQC4auZ8g)
	{
		CQQOeq4Yw.sq_IntVectClear();
		CQQOeq4Yw.sq_IntVectPush(0);
		CQQOeq4Yw.sq_AddSetStatePacket(STATE_PURIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}
	return false;
}

function checkCommandEnable_Purification(CQcXjHEXtLt)
{
	if (!CQcXjHEXtLt) return false;
	if(CQcXjHEXtLt.getVar("HolyFlameobject").get_obj_vector_size() < 1 && sq_GetIntData(CQcXjHEXtLt, SKILL_PURIFICATION, 3) == 0)
		return false;
	return true;
}

function onTimeEvent_Purification(CQAAH5nI, CQduUzdlUQ, CQyi1tX5SJjd)
{
	if(!CQAAH5nI) return false;
	if(CQAAH5nI.isMyControlObject())
	{
		CQAAH5nI.sq_IntVectClear();
		CQAAH5nI.sq_IntVectPush(1);
		CQAAH5nI.sq_AddSetStatePacket(STATE_PURIFICATION, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	return false;
}

function onEndCurrentAni_Purification(CQNmiFwK7)
{
	if(!CQNmiFwK7) return;
	if(!CQNmiFwK7.isMyControlObject()) return;
	CQNmiFwK7.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_Purification(CQbTf2kqpmY, CQF7ST1j, CQgVfeS2xR)
{
	if(!CQbTf2kqpmY) return;
	if(CQF7ST1j != SKILL_PURIFICATION) return;
	local CQoDSAroHb3o = CQgVfeS2xR.readDword();
	
}


function po_setCustomData_Purification(CQ2oYMTnf, CQmqChJRIdd)
{
	
    local CQJlrQiD = sq_GetCustomAttackInfo(CQ2oYMTnf, 44);
    sq_SetCurrentAttackBonusRate(CQJlrQiD, CQmqChJRIdd.readDword());
    sq_SetCurrentAttackInfo(CQ2oYMTnf, CQJlrQiD);
	CQ2oYMTnf.getVar().push_vector(CQmqChJRIdd.readDword());
	CQ2oYMTnf.getVar().push_vector(CQmqChJRIdd.readDword());
	
	local CQk87OYybP = CQ2oYMTnf.getParent();
	CQk87OYybP = sq_GetCNRDObjectToCharacter(CQk87OYybP);
	if(CQk87OYybP)
	{
		CQk87OYybP.getVar("PurificationPassive").clear_obj_vector();
		CQk87OYybP.getVar("PurificationPassive").push_obj_vector(CQ2oYMTnf);
	}
	if(CQ2oYMTnf.isMyControlObject())	
		CQ2oYMTnf.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, "");
}
setCustomData_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PURIFICATION, po_setCustomData_Purification);


function po_procAppend_Purification(CQaBIV7fX8JX)
{
	if(!CQaBIV7fX8JX.isMyControlObject()) return;	
		
	local CQ5FTRKBk = CQaBIV7fX8JX.getParent();
	CQ5FTRKBk = sq_GetCNRDObjectToCharacter(CQ5FTRKBk);
	if(CQ5FTRKBk)
	{
		local CQwEsmpPiLB = CQaBIV7fX8JX.getState();
		if(CQwEsmpPiLB == 10 && CQ5FTRKBk.getState() != STATE_PURIFICATION)
			sq_SendDestroyPacketPassiveObject(CQaBIV7fX8JX);
	}
	else
		sq_SendDestroyPacketPassiveObject(CQaBIV7fX8JX);
}
procAppend_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PURIFICATION,po_procAppend_Purification);


function po_onTimeEvent_Purification(CQLwTagc, CQ7xKXB8QQ6, CQrdq9OZ)
{
	if(!CQLwTagc) return false;
	sq_SendDestroyPacketPassiveObject(CQLwTagc);
	return false;	
}
onTimeEvent_ChangQing_751675335_ATPriest_Tab.rawset(SKILL_PURIFICATION,po_onTimeEvent_Purification);
