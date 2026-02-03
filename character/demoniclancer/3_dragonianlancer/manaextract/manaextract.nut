
function checkExecutableSkill_ManaExtract(CQJKcZRP)
{
	if (!CQJKcZRP) return false;
	local CQkIC9VeFG = CQJKcZRP.sq_IsUseSkill(SKILL_MANAEXTRACT);
	
	if (CQkIC9VeFG)
	{
		CreateBuffCutinD(CQJKcZRP,"etc/ultimateskillani/demoniclancer_dragonianlancer_buff_neo.ani");
		CQJKcZRP.sq_AddSetStatePacket(STATE_MANAEXTRACT, STATE_PRIORITY_IGNORE_FORCE, false);
		return true;
	}
	return false;
}

function checkCommandEnable_ManaExtract(CQaWrvI)
{
	if (!CQaWrvI) return false;
	return true;
}
	
function onSetState_ManaExtract(CQ5v7oqZw, CQwgIKga1BV, CQZ3T6BT, CQzLKcW4Lt)
{
	if(!CQ5v7oqZw) return;
	local CQOOqul = sq_GetSkillLevel(CQ5v7oqZw, SKILL_MANAEXTRACT);

	CQ5v7oqZw.sq_StopMove();
	CQ5v7oqZw.sq_SetCurrentAnimation(ANI_9_MANAEXTRACT_BODY);
	CQ5v7oqZw.sq_SetStaticSpeedInfo(0, 0, 0, 1000, 0.0, 0.0);
	local CQ8tKG4my = CQ5v7oqZw.sq_GetDelaySum();
	CQ5v7oqZw.sq_SetStaticSpeedInfo(2, 2,1000, 1000, 1.0, 1.0);
	local CQWbq4Gh6eA = CQ5v7oqZw.sq_GetDelaySum();
	local CQSj2ly1 = CQ8tKG4my.tofloat()/CQWbq4Gh6eA.tofloat()*100.0;
	
	local CQf5oWx = sq_AddDrawOnlyAniFromParent(CQ5v7oqZw, "character/demoniclancer/effect/animation/manaextract/manaextract_casting.ani", 0 ,0 ,0);
	CQf5oWx.getCurrentAnimation().setSpeedRate(CQSj2ly1);
}

function onEndCurrentAni_ManaExtract(CQuXgDZbz)
{
	if(!CQuXgDZbz) return;
	if(!CQuXgDZbz.isMyControlObject()) return;
	sq_BinaryStartWrite();
	sq_SendChangeSkillEffectPacket(CQuXgDZbz, SKILL_MANAEXTRACT);
	CQuXgDZbz.sq_AddSetStatePacket(0, STATE_PRIORITY_IGNORE_FORCE, false);
}

function onChangeSkillEffect_ManaExtract(CQMAF1EMpJM, CQnuvknS, CQGUDedteo)
{
	if(!CQMAF1EMpJM) return;
	if(CQnuvknS != SKILL_MANAEXTRACT) return;
	
	local CQhkvPX = CQMAF1EMpJM.sq_GetSkillLevel(SKILL_MANAEXTRACT);
	local CQp6BNaCv = CQMAF1EMpJM.sq_GetIntData(SKILL_MANAEXTRACT, 0);
	local CQ37thkOOuF = CNSquirrelAppendage.sq_AppendAppendage(CQMAF1EMpJM, CQMAF1EMpJM, SKILL_MANAEXTRACT,false, "character/demoniclancer/3_dragonianlancer/manaextract/ap_manaextract.nut", false);
	CQ37thkOOuF.setAppendCauseSkill(BUFF_CAUSE_SKILL, sq_getJob(CQMAF1EMpJM), SKILL_MANAEXTRACT, CQhkvPX);
	CQ37thkOOuF.sq_SetValidTime(CQp6BNaCv);
	CQ37thkOOuF.setEnableIsBuff(true); 
	CNSquirrelAppendage.sq_Append(CQ37thkOOuF, CQMAF1EMpJM, CQMAF1EMpJM, true);
	CQ37thkOOuF.setBuffIconImage(139);
	
	CQ37thkOOuF.getVar("info").clear_vector();
	CQ37thkOOuF.getVar("info").push_vector(CQMAF1EMpJM.sq_GetLevelData(SKILL_MANAEXTRACT, 0, CQhkvPX)/10);
	
}
