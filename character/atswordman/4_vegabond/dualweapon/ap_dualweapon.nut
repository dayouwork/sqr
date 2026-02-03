
function sq_AddFunctionName(CQGy2D3spmdSt)
{
	CQGy2D3spmdSt.sq_AddFunctionName("proc", "proc_appendage_DualWeapon")
	CQGy2D3spmdSt.sq_AddFunctionName("onStart", "onStart_appendage_DualWeapon")
	CQGy2D3spmdSt.sq_AddFunctionName("onEnd", "onEnd_appendage_DualWeapon")
	CQGy2D3spmdSt.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_DualWeapon")
}

function onAttackParent_appendage_DualWeapon(CQhuo2oTNp, CQpUgTv4e1Tw, CQ3kDe8JJnJcet, CQq6vAZmvDn, CQsCBNEhON)
{
	if(!CQhuo2oTNp) return;
	local CQ6Svhn13YrX = CQhuo2oTNp.getParent();
	if(!CQ6Svhn13YrX || !CQ3kDe8JJnJcet) return;
	local CQeiBQNiyA6SY1 = CQhuo2oTNp.getVar("info").get_vector(0);
	if(CQeiBQNiyA6SY1 == 3) return;
	
	sq_sendSetActiveStatusPacket(CQ3kDe8JJnJcet, CQ6Svhn13YrX, CQhuo2oTNp.getVar("info").get_vector(2), 
	CQhuo2oTNp.getVar("info").get_vector(4).tofloat(), CQhuo2oTNp.getVar("info").get_vector(3), false, 
	CQhuo2oTNp.getVar("info").get_vector(5), CQhuo2oTNp.getVar("info").get_vector(6));
	
}


function proc_appendage_DualWeapon(CQXmWIPbX8E)
{
	if(!CQXmWIPbX8E)	return;
	local CQxT8Vwfkxgav = CQXmWIPbX8E.getParent();
	local CQP7ORjSDI = CQXmWIPbX8E.getSource();
	if(!CQP7ORjSDI || !CQxT8Vwfkxgav) {
		CQXmWIPbX8E.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_DualWeapon(CQ9VzUMt86xv)
{
	if(!CQ9VzUMt86xv)	return;
	local CQtDLaAdEQZjzF = CQ9VzUMt86xv.getParent();
	
	return;
}

function onEnd_appendage_DualWeapon(CQBpQXxVMaq)
{
	if(!CQBpQXxVMaq)	return;
	
	local CQvQL96Oc31V9 = CQBpQXxVMaq.getParent();
	CQvQL96Oc31V9 = sq_GetCNRDObjectToActiveObject(CQvQL96Oc31V9);
	if(!CQvQL96Oc31V9) return;
	
	if(!CQvQL96Oc31V9.isMovablePos(CQvQL96Oc31V9.getXPos(), CQvQL96Oc31V9.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQvQL96Oc31V9,200);
	return;
}
