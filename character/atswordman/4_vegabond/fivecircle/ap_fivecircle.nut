
function sq_AddFunctionName(CQ3uciXjmnp)
{
	CQ3uciXjmnp.sq_AddFunctionName("proc", "proc_appendage_FiveCircle")
	CQ3uciXjmnp.sq_AddFunctionName("onStart", "onStart_appendage_FiveCircle")
	CQ3uciXjmnp.sq_AddFunctionName("onEnd", "onEnd_appendage_FiveCircle")
	CQ3uciXjmnp.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FiveCircle")
}

function onVaildTimeEnd_appendage_FiveCircle(CQqUCJaJDiRRF)
{
	if(!CQqUCJaJDiRRF) return;

	local CQKkc6UpzN = CQqUCJaJDiRRF.getParent();
	local CQT6CxMnEYxX = CQqUCJaJDiRRF.getSource();

	if(!CQT6CxMnEYxX || !CQKkc6UpzN) {
		CQqUCJaJDiRRF.setValid(false);
		return;
	}

}

function proc_appendage_FiveCircle(CQsCeyA1fALSP2)
{
	if(!CQsCeyA1fALSP2)	return;
	local CQ6D6GeFrVm = CQsCeyA1fALSP2.getParent();
	local CQeos3kuKx1wA = CQsCeyA1fALSP2.getSource();
	if(!CQeos3kuKx1wA || !CQ6D6GeFrVm) {
		CQsCeyA1fALSP2.setValid(false);
		return;
	}
	
	return;
}


function onStart_appendage_FiveCircle(CQXqTl2fbI)
{
	if(!CQXqTl2fbI)	return;
	local CQxlKrDBP68g = CQXqTl2fbI.getParent();
	
	CQXqTl2fbI.sq_AddEffectFront("character/swordman/effect/animation/atfivecircle/buffeffect/buff_back_1.ani");
	CQXqTl2fbI.sq_AddEffectBack("character/swordman/effect/animation/atfivecircle/buffeffect/buff_front_1.ani");
	return;
}

function onEnd_appendage_FiveCircle(CQP8mSYA5ls4sG)
{
	if(!CQP8mSYA5ls4sG)	return;
	CQP8mSYA5ls4sG.sq_DeleteEffectFront();
	CQP8mSYA5ls4sG.sq_DeleteEffectBack();
	
	local CQ9BJ17cuaj = CQP8mSYA5ls4sG.getParent();
	CQ9BJ17cuaj = sq_GetCNRDObjectToActiveObject(CQ9BJ17cuaj);
	if(!CQ9BJ17cuaj) return;
	
	return;
}

