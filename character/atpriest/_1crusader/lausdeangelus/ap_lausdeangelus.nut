
function sq_AddFunctionName(CQokxvUN6s)
{
	CQokxvUN6s.sq_AddFunctionName("drawAppend", "drawAppend_appendage_LausDeAngelus")
	CQokxvUN6s.sq_AddFunctionName("proc", "proc_appendage_LausDeAngelus")
	CQokxvUN6s.sq_AddFunctionName("onStart", "onStart_appendage_LausDeAngelus")
	CQokxvUN6s.sq_AddFunctionName("onEnd", "onEnd_appendage_LausDeAngelus")
	CQokxvUN6s.sq_AddFunctionName("isEnd", "isEnd_appendage_LausDeAngelus")
}

function proc_appendage_LausDeAngelus(CQ26XofSU4ay)
{
	if(!CQ26XofSU4ay)	return;
	local CQmVwJCvS = CQ26XofSU4ay.getParent();
	if(!CQmVwJCvS)
	{
		CQ26XofSU4ay.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_LausDeAngelus(CQJD56I9lED)
{
	if(!CQJD56I9lED)	return;
	local CQ5owcqC = CQJD56I9lED.getParent();
	
	return;
}

function onEnd_appendage_LausDeAngelus(CQwq5ygWNnZM)
{
	if(!CQwq5ygWNnZM)	return;
	
	return;
}

function isEnd_appendage_LausDeAngelus(CQZlaGDze)
{
	if(!CQZlaGDze) return false;
	local CQz8j3WXJM2 = CQZlaGDze.getTimer().Get();
	return false;
}

function drawAppend_appendage_LausDeAngelus(CQOBHllI, CQ8NUW3wOA, CQWG1SF549Ol, CQVEu1tKu, CQYwMk8ECOH)
{
	if(!CQOBHllI) return;
	local CQSxuwZj = CQOBHllI.getParent();
	if(!CQSxuwZj)
	{
		CQOBHllI.setValid(false);
		return;
	}
	if(!sq_IsMyCharacter(CQSxuwZj)) return;
	
	local CQfdfPE2Dz = "passiveobject/changqing_atpriest_ex/animation/atlausdeangelus/lausdeangelusbuffb_00.ani";
	local CQuMSBnG8srS = CQSxuwZj.getVar().GetAnimationMap("1_LausDeAngelus", CQfdfPE2Dz);
	sq_AnimationProc(CQuMSBnG8srS);
	sq_drawCurrentFrame(CQuMSBnG8srS, 400, 10, false);
	return;
}
