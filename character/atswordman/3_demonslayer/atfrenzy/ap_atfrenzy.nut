
function sq_AddFunctionName(CQPl6LQrmw)
{
	CQPl6LQrmw.sq_AddFunctionName("proc", "proc_appendage_AtFrenzy")
	CQPl6LQrmw.sq_AddFunctionName("onStart", "onStart_appendage_AtFrenzy")
	CQPl6LQrmw.sq_AddFunctionName("onEnd", "onEnd_appendage_AtFrenzy")
	CQPl6LQrmw.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AtFrenzy")
}

function proc_appendage_AtFrenzy(CQ98s7h8DKxU)
{
	if(!CQ98s7h8DKxU)	return;
	local CQtBkYNZ84LTgC = CQ98s7h8DKxU.getParent();
	local CQBFJiPepmm = CQ98s7h8DKxU.getSource();
	if(!CQBFJiPepmm || !CQtBkYNZ84LTgC) {
		CQ98s7h8DKxU.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_AtFrenzy(CQvpmHwlNHMM3)
{
	if(!CQvpmHwlNHMM3)	return;
	CQvpmHwlNHMM3.sq_DeleteEffectFront();
	CQvpmHwlNHMM3.sq_DeleteEffectBack();
	
	local CQiQ25j4egtJ = CQvpmHwlNHMM3.getParent();
	CQiQ25j4egtJ = sq_GetCNRDObjectToActiveObject(CQiQ25j4egtJ);
	if(!CQiQ25j4egtJ) return;
	
	return;
}

function onVaildTimeEnd_appendage_AtFrenzy(CQ1zoxGaJn8O4R)
{
	if(!CQ1zoxGaJn8O4R) return;

	local CQU91tyqRDs = CQ1zoxGaJn8O4R.getParent();
	local CQHNiFxjOfjU5 = CQ1zoxGaJn8O4R.getSource();

	if(!CQHNiFxjOfjU5 || !CQU91tyqRDs) {
		CQ1zoxGaJn8O4R.setValid(false);
		return;
	}
	CQ1zoxGaJn8O4R.sq_DeleteEffectFront();
	CQ1zoxGaJn8O4R.sq_DeleteEffectBack();
}

function onStart_appendage_AtFrenzy(CQjGR36H4t)
{
	if(!CQjGR36H4t)	return;
	local CQEEDTJonAv9 = CQjGR36H4t.getParent();
	
	CQjGR36H4t.sq_AddEffectBack("character/swordman/effect/animation/atfrenzy/loop_loop.ani");
	CQjGR36H4t.sq_AddEffectFront("character/swordman/effect/animation/atfrenzy/loop_up.ani");
	local CQ4wvrinC8CM1M = CQjGR36H4t.getAppendageInfo().getValidTime();
	sq_EffectLayerAppendage(CQEEDTJonAv9, sq_RGB(255, 0, 0), 75, 0, CQ4wvrinC8CM1M == 0 ? 1000000:CQ4wvrinC8CM1M, 0);
	return;
}
