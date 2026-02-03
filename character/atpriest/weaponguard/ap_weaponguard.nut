
function sq_AddFunctionName(CQogHVrl3f)
{
	CQogHVrl3f.sq_AddFunctionName("drawAppend", "drawAppend_appendage_WeaponGuard")
	CQogHVrl3f.sq_AddFunctionName("proc", "proc_appendage_WeaponGuard")
	CQogHVrl3f.sq_AddFunctionName("onStart", "onStart_appendage_WeaponGuard")
	CQogHVrl3f.sq_AddFunctionName("onEnd", "onEnd_appendage_WeaponGuard")
	CQogHVrl3f.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_WeaponGuard")
	
}

function getImmuneTypeDamageRate_appendage_WeaponGuard(CQ23nRTLytCM, CQmLMm2aZ, CQJOuaDqU93)
{
	if (!CQ23nRTLytCM)
		return CQmLMm2aZ;
	local CQktfXY3 = CQ23nRTLytCM.getParent();
	
	local CQabud7H7Z = sq_GetCNRDObjectToSQRCharacter(CQktfXY3);
	local CQ5hdbKop6PQ = CQabud7H7Z.sq_GetSkillLevel(SKILL_WEAPONGUARD);
	local CQw4ApohN = sq_GetLevelData(CQabud7H7Z,SKILL_WEAPONGUARD, 2, CQ5hdbKop6PQ)/10;
	local CQZZcLbMxKJ = sq_GetLevelData(CQabud7H7Z,SKILL_WEAPONGUARD, 3, CQ5hdbKop6PQ)/10;
	
	local CQzXC79D = sq_GetCurrentAttackInfo(CQJOuaDqU93);
	local CQOArYObRm = sq_GetAttackType(CQzXC79D);
	if(CQOArYObRm==0)
		CQmLMm2aZ = CQmLMm2aZ - CQw4ApohN;
	else if(CQOArYObRm==1)
		CQmLMm2aZ = CQmLMm2aZ - CQZZcLbMxKJ;

	return CQmLMm2aZ;
}

function proc_appendage_WeaponGuard(CQ8i6uQdWHWS)
{
	if(!CQ8i6uQdWHWS)	return;
	local CQrmsHhS4 = CQ8i6uQdWHWS.getParent();
	if(!CQrmsHhS4)
	{
		CQ8i6uQdWHWS.setValid(false);
		return;
	}
	local CQAT65NtbnaQ = sq_GetCNRDObjectToSQRCharacter(CQrmsHhS4);
	if(CQAT65NtbnaQ.getState() != STATE_WEAPONGUARD)
		CQ8i6uQdWHWS.setValid(false);
	return;
}

function appendage_onStart_WeaponGuard(CQd7szPxX)
{
	
}

function onStart_appendage_WeaponGuard(CQyVktwCkfD)
{
	if(!CQyVktwCkfD)	return;
	local CQNDJF4O = CQyVktwCkfD.getParent();
	appendage_onStart_WeaponGuard(CQyVktwCkfD);
	return;
}

function onEnd_appendage_WeaponGuard(CQbom2Gw8A)
{
	if(!CQbom2Gw8A)	return;
	
	local CQFq2Tu6Q9QS = CQbom2Gw8A.getParent();
	CQFq2Tu6Q9QS = sq_GetCNRDObjectToActiveObject(CQFq2Tu6Q9QS);
	if(!CQFq2Tu6Q9QS) return;
	sq_SimpleMoveToNearMovablePos(CQFq2Tu6Q9QS, 800);
	return;
}

function isEnd_appendage_WeaponGuard(CQgloecLG)
{
	if(!CQgloecLG) return false;
	local CQo8RA6acZu = CQgloecLG.getTimer().Get();
	return false;
}

function drawAppend_appendage_WeaponGuard(CQ2BiMJk, CQmFRhU3gw, CQJpDQfHtKTh, CQkQvOCUZ, CQaxVVsgnmb)
{
	if(!CQ2BiMJk) return;
	local CQ5cWRmG = CQ2BiMJk.getParent();
	if(!CQ5cWRmG)
	{
		CQ2BiMJk.setValid(false);
		return;
	}
	
	return;
}
