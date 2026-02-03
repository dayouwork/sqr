
function sq_AddFunctionName(CQlV6hLpQY5n)
{
	CQlV6hLpQY5n.sq_AddFunctionName("proc", "proc_appendage_Nightfall")
	CQlV6hLpQY5n.sq_AddFunctionName("onStart", "onStart_appendage_Nightfall")
	CQlV6hLpQY5n.sq_AddFunctionName("onEnd", "onEnd_appendage_Nightfall")
	CQlV6hLpQY5n.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Nightfall")
}

function onVaildTimeEnd_appendage_Nightfall(CQsBsqpjGtpTh)
{
	if(!CQsBsqpjGtpTh) return;

	local CQ6FTIb2cC = CQsBsqpjGtpTh.getParent();
	local CQepKVdFsxAN = CQsBsqpjGtpTh.getSource();

	if(!CQepKVdFsxAN || !CQ6FTIb2cC) {
		CQsBsqpjGtpTh.setValid(false);
		return;
	}

}

function proc_appendage_Nightfall(CQXQmfXn2rxJdZ)
{
	if(!CQXQmfXn2rxJdZ)	return;
	local CQxz2UaRtZL = CQXQmfXn2rxJdZ.getParent();
	local CQP9oEjBLTmtM = CQXQmfXn2rxJdZ.getSource();
	if(!CQP9oEjBLTmtM || !CQxz2UaRtZL) {
		CQXQmfXn2rxJdZ.setValid(false);
		return;
	}
	if(CQxz2UaRtZL.getState() != STATE_NIGHTFALL)
		CQXQmfXn2rxJdZ.setValid(false);
	return;
}

function onEnd_appendage_Nightfall(CQ9NgZMyna)
{
	if(!CQ9NgZMyna)	return;
	
	local CQtGo9AYAKyT = CQ9NgZMyna.sq_GetOcularSpectrum("ocularSpectrum");
	if(CQtGo9AYAKyT)
		CQtGo9AYAKyT.endCreateSpectrum();
	
	return;
}

function onStart_appendage_Nightfall(CQBERve86j8zCI)
{
	if(!CQBERve86j8zCI)	return;
	local CQvwDokPoos = CQBERve86j8zCI.getParent();
	
	return;
}

