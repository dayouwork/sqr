
function sq_AddFunctionName(CQ84xuV878L)
{
	CQ84xuV878L.sq_AddFunctionName("proc", "proc_appendage_AtAutoGuard")
	CQ84xuV878L.sq_AddFunctionName("onStart", "onStart_appendage_AtAutoGuard")
	CQ84xuV878L.sq_AddFunctionName("onEnd", "onEnd_appendage_AtAutoGuard")
	CQ84xuV878L.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_AtAutoGuard")
}

function onVaildTimeEnd_appendage_AtAutoGuard(CQWZXHIOmxmzg)
{
	if(!CQWZXHIOmxmzg) return;

	local CQVPe5qeDO = CQWZXHIOmxmzg.getParent();
	local CQYy5z2lz6t2 = CQWZXHIOmxmzg.getSource();

	if(!CQYy5z2lz6t2 || !CQVPe5qeDO) {
		CQWZXHIOmxmzg.setValid(false);
		return;
	}

}

function proc_appendage_AtAutoGuard(CQSnatDLEQ8L9L)
{
	if(!CQSnatDLEQ8L9L)	return;
	local CQfj5FWafas = CQSnatDLEQ8L9L.getParent();
	local CQu5a2lqr4jid = CQSnatDLEQ8L9L.getSource();
	if(!CQu5a2lqr4jid || !CQfj5FWafas) {
		CQSnatDLEQ8L9L.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_AtAutoGuard(CQMXjT34Km)
{
	if(!CQMXjT34Km)	return;
	local CQnSHrGHbGYw = CQMXjT34Km.getParent();
	
	return;
}

function onEnd_appendage_AtAutoGuard(CQFiUAboP2CY6J)
{
	if(!CQFiUAboP2CY6J)	return;
	
	local CQgo1M9h5n = CQFiUAboP2CY6J.getParent();
	CQgo1M9h5n = sq_GetCNRDObjectToActiveObject(CQgo1M9h5n);
	if(!CQgo1M9h5n) return;
	
	if(!CQgo1M9h5n.isMovablePos(CQgo1M9h5n.getXPos(), CQgo1M9h5n.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQgo1M9h5n,200);
	return;
}
