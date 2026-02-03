
function sq_AddFunctionName(CQVlRhmAC5Ptmj)
{
	CQVlRhmAC5Ptmj.sq_AddFunctionName("proc", "proc_appendage_BudClimb")
	CQVlRhmAC5Ptmj.sq_AddFunctionName("onStart", "onStart_appendage_BudClimb")
	CQVlRhmAC5Ptmj.sq_AddFunctionName("onEnd", "onEnd_appendage_BudClimb")
	CQVlRhmAC5Ptmj.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BudClimb")
}

function onVaildTimeEnd_appendage_BudClimb(CQY8DQgcqQl)
{
	if(!CQY8DQgcqQl) return;

	local CQSBYIB8FJKTT = CQY8DQgcqQl.getParent();
	local CQMFVVOP93 = CQY8DQgcqQl.getSource();

	if(!CQMFVVOP93 || !CQSBYIB8FJKTT) {
		CQY8DQgcqQl.setValid(false);
		return;
	}

}

function proc_appendage_BudClimb(CQnpWYQeEUNNlI)
{
	if(!CQnpWYQeEUNNlI)	return;
	local CQGQVi3lMGW = CQnpWYQeEUNNlI.getParent();
	local CQhzWJFZcR7Lz = CQnpWYQeEUNNlI.getSource();
	if(!CQhzWJFZcR7Lz || !CQGQVi3lMGW) {
		CQnpWYQeEUNNlI.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_BudClimb(CQp975taKb)
{
	if(!CQp975taKb)	return;
	local CQ3NIxzqgShi = CQp975taKb.getParent();
	
	return;
}

function onEnd_appendage_BudClimb(CQqGly44PdDqkw)
{
	if(!CQqGly44PdDqkw)	return;
	
	local CQKHLFGJ5WY = CQqGly44PdDqkw.getParent();
	CQKHLFGJ5WY = sq_GetCNRDObjectToActiveObject(CQKHLFGJ5WY);
	if(!CQKHLFGJ5WY) return;
	
	if(!CQKHLFGJ5WY.isMovablePos(CQKHLFGJ5WY.getXPos(), CQKHLFGJ5WY.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQKHLFGJ5WY,200);
	return;
}
