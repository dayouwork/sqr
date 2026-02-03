
function sq_AddFunctionName(CQ9Lzt7C)
{
	CQ9Lzt7C.sq_AddFunctionName("drawAppend", "drawAppend_appendage_DreadfulFlame")
	CQ9Lzt7C.sq_AddFunctionName("proc", "proc_appendage_DreadfulFlame")
	CQ9Lzt7C.sq_AddFunctionName("onStart", "onStart_appendage_DreadfulFlame")
	CQ9Lzt7C.sq_AddFunctionName("onEnd", "onEnd_appendage_DreadfulFlame")
	CQ9Lzt7C.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DreadfulFlame")
}

function onVaildTimeEnd_appendage_DreadfulFlame(CQtPLDKWcX)
{
	if(!CQtPLDKWcX) return;

	local CQByQ2mzKlqy = CQtPLDKWcX.getParent();
	local CQvn4kR6g = CQtPLDKWcX.getSource();

	if(!CQvn4kR6g || !CQByQ2mzKlqy) {
		CQtPLDKWcX.setValid(false);
		return;
	}

}

function proc_appendage_DreadfulFlame(CQDjEeVIt4y)
{
	if(!CQDjEeVIt4y)	return;
	local CQ15jAIw = CQDjEeVIt4y.getParent();
	local CQUXGNqkUpIM = CQDjEeVIt4y.getSource();
	if(!CQ15jAIw || !CQUXGNqkUpIM)
	{
		CQDjEeVIt4y.setValid(false);
		return;
	}
	if(CQUXGNqkUpIM.getState() != STATE_DREADFULFLAME)
		CQDjEeVIt4y.setValid(false);
	return;
}

function onStart_appendage_DreadfulFlame(CQHAnhgKS)
{
	if(!CQHAnhgKS)	return;
	local CQjuGQDElnG = CQHAnhgKS.getParent();
	
	return;
}

function onEnd_appendage_DreadfulFlame(CQEUnItU)
{
	if(!CQEUnItU)	return;
	
	local CQ4kMVz2BN = CQEUnItU.getParent();
	CQ4kMVz2BN = sq_GetCNRDObjectToActiveObject(CQ4kMVz2BN);
	if(!CQ4kMVz2BN) return;
	
	if(!CQ4kMVz2BN.isMovablePos(CQ4kMVz2BN.getXPos(), CQ4kMVz2BN.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ4kMVz2BN,200);
	return;
}

function drawAppend_appendage_DreadfulFlame(CQQ6yf4Gwvel, CQLCdUGuH, CQlVAayRYVo, CQIDcZ9N, CQ7oX9Zy3O)
{
	if(!CQQ6yf4Gwvel) return;
	local CQrQxbEYyXzy = CQQ6yf4Gwvel.getParent();
	if(!CQrQxbEYyXzy)
	{
		CQQ6yf4Gwvel.setValid(false);
		return;
	}
	
	return;
}
