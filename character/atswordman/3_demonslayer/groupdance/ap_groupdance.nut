
function sq_AddFunctionName(CQZWgTBP6Ab7)
{
	CQZWgTBP6Ab7.sq_AddFunctionName("proc", "proc_appendage_GroupDance")
	CQZWgTBP6Ab7.sq_AddFunctionName("onStart", "onStart_appendage_GroupDance")
	CQZWgTBP6Ab7.sq_AddFunctionName("onEnd", "onEnd_appendage_GroupDance")
	CQZWgTBP6Ab7.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_GroupDance")
}

function onVaildTimeEnd_appendage_GroupDance(CQzvFrOem8VBE5)
{
	if(!CQzvFrOem8VBE5) return;

	local CQOgbAQlBre = CQzvFrOem8VBE5.getParent();
	local CQ83BMhZzO5sa = CQzvFrOem8VBE5.getSource();

	if(!CQ83BMhZzO5sa || !CQOgbAQlBre) {
		CQzvFrOem8VBE5.setValid(false);
		return;
	}

}

function proc_appendage_GroupDance(CQWZtjFsE6)
{
	if(!CQWZtjFsE6)	return;
	local CQVPBQyqfQRb = CQWZtjFsE6.getParent();
	local CQYytOx4rKAki3 = CQWZtjFsE6.getSource();
	if(!CQYytOx4rKAki3 || !CQVPBQyqfQRb) {
		CQWZtjFsE6.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_GroupDance(CQSn9V5JK4x)
{
	if(!CQSn9V5JK4x)	return;
	local CQfjORHmbmLBm = CQSn9V5JK4x.getParent();
	
	return;
}

function onEnd_appendage_GroupDance(CQu5zmuhOG)
{
	if(!CQu5zmuhOG)	return;
	
	local CQMXZad142Ms = CQu5zmuhOG.getParent();
	CQMXZad142Ms = sq_GetCNRDObjectToActiveObject(CQMXZad142Ms);
	if(!CQMXZad142Ms) return;
	
	if(!CQMXZad142Ms.isMovablePos(CQMXZad142Ms.getXPos(), CQMXZad142Ms.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQMXZad142Ms,200);
	return;
}
