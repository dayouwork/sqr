
function sq_AddFunctionName(CQF9xOin)
{
	CQF9xOin.sq_AddFunctionName("proc", "proc_appendage_Cintamani")
	CQF9xOin.sq_AddFunctionName("onStart", "onStart_appendage_Cintamani")
	CQF9xOin.sq_AddFunctionName("onEnd", "onEnd_appendage_Cintamani")
	CQF9xOin.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_Cintamani")
}

function onAttackParent_appendage_Cintamani(CQgNXBfRIK, CQmGeRVB2, CQJE6mIyvpz,CQkwsaqY, CQackXg8jg)
{
	if(!CQgNXBfRIK || sq_isPVPMode()) return;
	if(!CQgNXBfRIK.getParent())
	{
		CQgNXBfRIK.setValid(false);
		return;
	}
	if(!CQJE6mIyvpz.isObjectType(17)) return;
	local CQ5fJdBPuuMZ = CQgNXBfRIK.getSource();
	local CQQ1kbOr = sq_GetCNRDObjectToSQRCharacter(CQ5fJdBPuuMZ);
	
	local CQLJJplzqf = sq_GetSkillLevel(CQQ1kbOr, SKILL_CINTAMANI);
	local CQlKmL3ZNtsQ = sq_GetLevelData(CQQ1kbOr, SKILL_CINTAMANI, 2, CQLJJplzqf);		
	local CQII17Fsx = sq_GetSkillLevel(CQQ1kbOr, SKILL_POWEROFTHEDRAGON);	
	if(CQII17Fsx > 0)
		CQlKmL3ZNtsQ -= (CQlKmL3ZNtsQ*sq_GetLevelData(CQQ1kbOr, SKILL_POWEROFTHEDRAGON, 2, CQII17Fsx)*0.01).tointeger();
	
	if(!IsIntervalEx(CQgNXBfRIK, "CintamaniT", CQlKmL3ZNtsQ)) return;		
	
	local CQ7WiYtQaxF = CQQ1kbOr.sq_GetBonusRateWithPassive(SKILL_CINTAMANI, -1, 3, 1.0);	
	
	local CQrvRix4 = CQJE6mIyvpz.getCurrentAnimation() ? sq_GetObjectHeight(CQJE6mIyvpz)/2:40;
	local CQCgDH5JWZ = CQQ1kbOr.getVar("RosaryPassive").get_obj_vector(0);
	CQCgDH5JWZ = sq_GetCNRDObjectToCollisionObject(CQCgDH5JWZ);
	if(!CQCgDH5JWZ) return;
	sq_SendHitObjectPacket(CQCgDH5JWZ, CQJE6mIyvpz, 0, 0, CQrvRix4);
}


function proc_appendage_Cintamani(CQc3v5EpKTwS)
{
	if(!CQc3v5EpKTwS)	return;
	local CQALSznhb = CQc3v5EpKTwS.getParent();
	if(!CQALSznhb)
	{
		CQc3v5EpKTwS.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Cintamani(CQdOYtd1PKi)
{
	if(!CQdOYtd1PKi)	return;
	local CQytVFXo = CQdOYtd1PKi.getParent();
	
	return;
}

function onEnd_appendage_Cintamani(CQNbW2abio)
{
	if(!CQNbW2abio)	return;
	
	local CQbh7TUfV1lh = CQNbW2abio.getParent();
	CQbh7TUfV1lh = sq_GetCNRDObjectToActiveObject(CQbh7TUfV1lh);
	if(!CQbh7TUfV1lh) return;
	
	if(!CQbh7TUfV1lh.isMovablePos(CQbh7TUfV1lh.getXPos(), CQbh7TUfV1lh.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQbh7TUfV1lh,200);
	return;
}
