
function sq_AddFunctionName(CQTIV8MSWuO)
{
	CQTIV8MSWuO.sq_AddFunctionName("proc", "proc_appendage_SnakeDance")
	CQTIV8MSWuO.sq_AddFunctionName("onStart", "onStart_appendage_SnakeDance")
	CQTIV8MSWuO.sq_AddFunctionName("onEnd", "onEnd_appendage_SnakeDance")
	CQTIV8MSWuO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SnakeDance")
}

function onVaildTimeEnd_appendage_SnakeDance(CQsWWvAtLBTyY)
{
	if(!CQsWWvAtLBTyY) return;

	local CQ6v7iednY = CQsWWvAtLBTyY.getParent();
	local CQegIJTCAPnT = CQsWWvAtLBTyY.getSource();

	if(!CQegIJTCAPnT || !CQ6v7iednY) {
		CQsWWvAtLBTyY.setValid(false);
		return;
	}

}

function proc_appendage_SnakeDance(CQX3l5JOTCB8zx)
{
	if(!CQX3l5JOTCB8zx)	return;
	local CQxLLxixizr = CQX3l5JOTCB8zx.getParent();
	local CQtOQyY6VI6Jx = CQX3l5JOTCB8zx.getSource();
	if(!CQtOQyY6VI6Jx || !CQxLLxixizr) {
		CQX3l5JOTCB8zx.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SnakeDance(CQBt3F7LQZEI)
{
	if(!CQBt3F7LQZEI)	return;
	local CQvbq3KwGTgydD = CQBt3F7LQZEI.getParent();
	
	return;
}

function onEnd_appendage_SnakeDance(CQDh3lokdES)
{
	if(!CQDh3lokdES)	return;
	
	local CQR4prR3s3xTf = CQDh3lokdES.getParent();
	CQR4prR3s3xTf = sq_GetCNRDObjectToActiveObject(CQR4prR3s3xTf);
	if(!CQR4prR3s3xTf) return;
	
	if(!CQR4prR3s3xTf.isMovablePos(CQR4prR3s3xTf.getXPos(), CQR4prR3s3xTf.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQR4prR3s3xTf,200);
	return;
}
