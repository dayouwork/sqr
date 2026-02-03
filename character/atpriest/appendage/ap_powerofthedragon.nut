
function sq_AddFunctionName(CQzKdqcKk9iR)
{
	CQzKdqcKk9iR.sq_AddFunctionName("proc", "proc_appendage_PowerOfTheDragon")
	CQzKdqcKk9iR.sq_AddFunctionName("onStart", "onStart_appendage_PowerOfTheDragon")
	CQzKdqcKk9iR.sq_AddFunctionName("onEnd", "onEnd_appendage_PowerOfTheDragon")
	CQzKdqcKk9iR.sq_AddFunctionName("onDamageParent", "onDamageParent_appendage_PowerOfThedragon")
}

function onStart_appendage_PowerOfTheDragon(CQOIAIXQD)
{
	if(!CQOIAIXQD)	return;
	local CQ8WcCak8ZO = CQOIAIXQD.getParent();
	CQ8WcCak8ZO = sq_GetCNRDObjectToSQRCharacter(CQ8WcCak8ZO);
	if (!CQ8WcCak8ZO)
	{
		CQOIAIXQD.setValid(false);
		return;
	}
	
	local CQWvPfU2 = CQ8WcCak8ZO.sq_GetSkillLevel(SKILL_POWEROFTHEDRAGON);
	local CQVhxUfpMw = sq_GetLevelData(CQ8WcCak8ZO,SKILL_POWEROFTHEDRAGON, 3, CQWvPfU2);	
	local CQc4XECUcKu = sq_GetLevelData(CQ8WcCak8ZO,SKILL_POWEROFTHEDRAGON, 4, CQWvPfU2);		
	local CQyZeZsgsj = sq_GetLevelData(CQ8WcCak8ZO,SKILL_POWEROFTHEDRAGON, 5, CQWvPfU2);	
	
	CQOIAIXQD.getVar("info").clear_vector();
	CQOIAIXQD.getVar("info").push_vector(CQVhxUfpMw);
	CQOIAIXQD.getVar("info").push_vector(CQc4XECUcKu);
	CQOIAIXQD.getVar("info").push_vector(CQyZeZsgsj);
	
	return;
}

function proc_appendage_PowerOfTheDragon(CQNP69qFgpIR)
{
	if(!CQNP69qFgpIR)	return;
	local CQbyav2ut = CQNP69qFgpIR.getParent();
	if(!CQbyav2ut)
	{
		CQNP69qFgpIR.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_PowerOfTheDragon(CQFnkoDv5gH)
{
	if(!CQFnkoDv5gH)	return;
	
	local CQgjJJWB = CQFnkoDv5gH.getParent();
	CQgjJJWB = sq_GetCNRDObjectToActiveObject(CQgjJJWB);
	if(!CQgjJJWB) return;
	
	return;
}

function onDamageParent_appendage_PowerOfThedragon(CQo5k6lAAN,CQ2XJc3YTfrw, CQmAUyF8o, CQJS1GvXBCp)
{
	if (!CQo5k6lAAN)	return;
	
	local CQkii48r = CQo5k6lAAN.getParent();
	CQkii48r = sq_GetCNRDObjectToSQRCharacter(CQkii48r);
	if (!CQkii48r)
	{
		CQo5k6lAAN.setValid(false);
		return;
	}
	
	local CQamRlLzHr = CQo5k6lAAN.getVar("info").get_vector(2);	
	if(!IsInterval(CQo5k6lAAN, CQamRlLzHr)) return;
	
	local CQ5TDWE5fZxV = "character/atpriest/appendage/ap_powerofthedragondamage.nut";
	local CQw8fSnsI = CNSquirrelAppendage.sq_AppendAppendage(CQkii48r, CQkii48r, SKILL_POWEROFTHEDRAGON, false, CQ5TDWE5fZxV, false);
	if (!CQw8fSnsI) return;
	CQw8fSnsI.sq_SetValidTime(CQo5k6lAAN.getVar("info").get_vector(1));
	CQw8fSnsI.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_POWEROFTHEDRAGON, sq_GetSkillLevel(CQkii48r, SKILL_POWEROFTHEDRAGON));
	CQw8fSnsI.setEnableIsBuff(true);
	CNSquirrelAppendage.sq_Append(CQw8fSnsI, CQkii48r, CQkii48r, true);
	
	CQw8fSnsI.getVar("info").setInt(0, CQo5k6lAAN.getVar("info").get_vector(0));
}

