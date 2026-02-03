
function sq_AddFunctionName(CQSQsidah8)
{
	CQSQsidah8.sq_AddFunctionName("proc", "proc_appendage_Punishment")
	CQSQsidah8.sq_AddFunctionName("onStart", "onStart_appendage_Punishment")
	CQSQsidah8.sq_AddFunctionName("onEnd", "onEnd_appendage_Punishment")
	CQSQsidah8.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Punishment")
}

function onVaildTimeEnd_appendage_Punishment(CQfzkHXqAxYq)
{
	if(!CQfzkHXqAxYq) return;

	local CQu9a5a36IXzxs = CQfzkHXqAxYq.getParent();
	local CQMNkxjHm6Q = CQfzkHXqAxYq.getSource();

	if(!CQMNkxjHm6Q || !CQu9a5a36IXzxs) {
		CQfzkHXqAxYq.setValid(false);
		return;
	}

}

function onStart_appendage_Punishment(CQnGJtMoBQ32d)
{
	if(!CQnGJtMoBQ32d)	return;
	local CQGEmFSgza = CQnGJtMoBQ32d.getParent();
	
	return;
}

function proc_appendage_Punishment(CQhw12rMG3dP)
{
	if(!CQhw12rMG3dP)	return;
	local CQpxiTTDdmOi6a = CQhw12rMG3dP.getParent();
	local CQ3dRr2veGl = CQhw12rMG3dP.getSource();
	if(!CQ3dRr2veGl || !CQpxiTTDdmOi6a) {
		CQhw12rMG3dP.setValid(false);
		return;
	}
	
	return;
}

function onEnd_appendage_Punishment(CQqMDAid21Jz7)
{
	if(!CQqMDAid21Jz7)	return;
	CQqMDAid21Jz7.sq_DeleteEffectFront();
	
	local CQKJfMYSvb = CQqMDAid21Jz7.getParent();
	CQKJfMYSvb = sq_GetCNRDObjectToActiveObject(CQKJfMYSvb);
	if(!CQKJfMYSvb) return;
	
	if(!CQKJfMYSvb.isMovablePos(CQKJfMYSvb.getXPos(), CQKJfMYSvb.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQKJfMYSvb,200);
	return;
}
