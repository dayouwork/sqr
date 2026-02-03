
function sq_AddFunctionName(CQ7mmSREAas)
{
	CQ7mmSREAas.sq_AddFunctionName("drawAppend", "drawAppend_appendage_PrayForOracle")
	CQ7mmSREAas.sq_AddFunctionName("proc", "proc_appendage_PrayForOracle")
	CQ7mmSREAas.sq_AddFunctionName("onStart", "onStart_appendage_PrayForOracle")
	CQ7mmSREAas.sq_AddFunctionName("onEnd", "onEnd_appendage_PrayForOracle")
	CQ7mmSREAas.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_PrayForOracle")
	CQ7mmSREAas.sq_AddFunctionName("getImmuneTypeDamageRate", "getImmuneTypeDamageRate_appendage_PrayForOracle")
}

function getImmuneTypeDamageRate_appendage_PrayForOracle(CQrT21Vm, CQC8ijI3om, CQcBRwqGBGvU)
{
	if (!CQrT21Vm)
		return CQC8ijI3om;
	if(!CQrT21Vm.getParent())
	{
		CQrT21Vm.setValid(false);
		return;
	}
	local CQAFiPgiw = CQrT21Vm.getVar("info").get_vector(0);
	if(CQAFiPgiw > 100) CQAFiPgiw = 100;
	
	CQC8ijI3om -= CQAFiPgiw;
	
	return CQC8ijI3om;
}

function onVaildTimeEnd_appendage_PrayForOracle(CQdpRBBgGbw)
{
	if(!CQdpRBBgGbw) return;

	local CQyQSgWN = CQdpRBBgGbw.getParent();
	local CQNzYqlusd = CQdpRBBgGbw.getSource();

	if(!CQNzYqlusd || !CQyQSgWN) {
		CQdpRBBgGbw.setValid(false);
		return;
	}

}

function proc_appendage_PrayForOracle(CQb9Vs3v2YfZ)
{
	if(!CQb9Vs3v2YfZ)	return;
	local CQFdWCF9t = CQb9Vs3v2YfZ.getParent();
	if(!CQFdWCF9t)
	{
		CQb9Vs3v2YfZ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_PrayForOracle(CQgM8fyAZ8l)
{
	if(!CQgM8fyAZ8l)	return;
	local CQoHInxW = CQgM8fyAZ8l.getParent();
	appendage_onStart_PrayForOracle(CQgM8fyAZ8l);
	return;
}

function appendage_onStart_PrayForOracle(CQ2a7EZxSI)
{
	local CQmeILEX75NR = CQ2a7EZxSI.getParent();
	CQ2a7EZxSI.sq_DeleteEffectFront();
	CQ2a7EZxSI.sq_AddEffectFront("passiveobject/changqing_751675335_new/atpriest/animation/atprayfororacle/prayfororacle_loopbuff.ani");
	
}

function onEnd_appendage_PrayForOracle(CQJcl8nIq)
{
	if(!CQJcl8nIq)	return;
	
	local CQkfLvdwNa6 = CQJcl8nIq.getParent();
	
	return;
}

function drawAppend_appendage_PrayForOracle(CQa2qiX5, CQ4K3JaKHU, CQlIp6jEfGD, CQIW3xMjr1, CQ7vpAS23bXR)
{
	if(!CQa2qiX5) return;
	local CQrggNrpb = CQa2qiX5.getParent();
	if(!CQrggNrpb)
	{
		CQa2qiX5.setValid(false);
		return;
	}
	
	return;
}
