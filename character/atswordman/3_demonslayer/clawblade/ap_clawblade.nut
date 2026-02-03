
function sq_AddFunctionName(CQltZMf69WxEXc)
{
	CQltZMf69WxEXc.sq_AddFunctionName("proc", "proc_appendage_ClawBlade")
	CQltZMf69WxEXc.sq_AddFunctionName("onStart", "onStart_appendage_ClawBlade")
	CQltZMf69WxEXc.sq_AddFunctionName("onEnd", "onEnd_appendage_ClawBlade")
	CQltZMf69WxEXc.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ClawBlade")
}

function onVaildTimeEnd_appendage_ClawBlade(CQIbQjCsaXL)
{
	if(!CQIbQjCsaXL) return;
	local CQ7h4wsQMlmvC = CQIbQjCsaXL.getParent();
	CQ7h4wsQMlmvC = sq_GetCNRDObjectToActiveObject(CQ7h4wsQMlmvC);
	local CQr4EOmkce = CQIbQjCsaXL.getSource();
	
	if(!CQr4EOmkce || !CQ7h4wsQMlmvC) {
		CQIbQjCsaXL.setValid(false);
		return;
	}
	sq_AddDrawOnlyAniFromParent(CQ7h4wsQMlmvC, "passiveobject/changqing_751675335_new/atswordman/animation/atclawblade/devilswordtech/atclawblade_devilswordtechboom7.ani", 0, 0, CQ7h4wsQMlmvC.getCurrentAnimation() ? sq_GetObjectHeight(CQ7h4wsQMlmvC)/2:20);
	if(CQ7h4wsQMlmvC.isInDamagableState(CQr4EOmkce))
		sq_SendHitObjectPacket(CQr4EOmkce, CQ7h4wsQMlmvC, 0, 0, CQ7h4wsQMlmvC.getCurrentAnimation() ? sq_GetObjectHeight(CQ7h4wsQMlmvC)/2:20);
}

function onEnd_appendage_ClawBlade(CQCZ4BRJKLt5)
{
	if(!CQCZ4BRJKLt5)	return;
	destroyObjectByVar(CQCZ4BRJKLt5, "pool");
	CQCZ4BRJKLt5.sq_DeleteAppendages();
	return;
}

function proc_appendage_ClawBlade(CQcPEgSpgk8VKz)
{
	if(!CQcPEgSpgk8VKz)	return;
	local CQAyhmrUtps = CQcPEgSpgk8VKz.getParent();
	local CQdnGsT25JjEL = CQcPEgSpgk8VKz.getSource();
	if(!CQdnGsT25JjEL || !CQAyhmrUtps) {
		CQcPEgSpgk8VKz.setValid(false);
		return;
	}
	local CQyjnC3FUh = CQcPEgSpgk8VKz.getVar("info").get_vector(0);
	if(IsIntervalATSwordman(CQcPEgSpgk8VKz, CQyjnC3FUh, "interval"))
	{
		if(CQAyhmrUtps.isInDamagableState(CQdnGsT25JjEL))
			sq_SendHitObjectPacket(CQdnGsT25JjEL, CQAyhmrUtps, 0, 0, CQAyhmrUtps.getCurrentAnimation() ? sq_GetObjectHeight(CQAyhmrUtps)/2:20);
	}
	return;
}

function onStart_appendage_ClawBlade(CQN5MdFuVivt)
{
	if(!CQN5MdFuVivt)	return;
	local CQbXuntRlNCnp7 = CQN5MdFuVivt.getParent();
	
	return;
}
