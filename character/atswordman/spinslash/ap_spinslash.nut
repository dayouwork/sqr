
function sq_AddFunctionName(CQegtYuTzGyDxI)
{
	CQegtYuTzGyDxI.sq_AddFunctionName("proc", "proc_appendage_SpinSlash")
	CQegtYuTzGyDxI.sq_AddFunctionName("onStart", "onStart_appendage_SpinSlash")
	CQegtYuTzGyDxI.sq_AddFunctionName("onEnd", "onEnd_appendage_SpinSlash")
	CQegtYuTzGyDxI.sq_AddFunctionName("onDamageParent", "onDamageParent_appendage_SpinSlash")
}

function onDamageParent_appendage_SpinSlash(appendage ,attacker, boundingBox, isStuck) 
{
	if (!appendage) return;
	local parentObj = appendage.getParent();
	parentObj = sq_GetCNRDObjectToSQRCharacter(parentObj);

	if (!parentObj) {
		appendage.setValid(false);
		return;
	}
	
	if(!parentObj.isMyControlObject()) return;
	parentObj.getVar("SpinSlashInfo").clear_vector();
	if(attacker.isObjectType(17))
	{
		parentObj.getVar("SpinSlashInfo").push_vector(sq_GetGroup(attacker));
		parentObj.getVar("SpinSlashInfo").push_vector(sq_GetUniqueId(attacker));
	}
}


function proc_appendage_SpinSlash(CQBh5DCiPCV)
{
	if(!CQBh5DCiPCV)	return;
	local CQv4Q2sb5zeD7 = CQBh5DCiPCV.getParent();
	local CQiZ4TmMie4E = CQBh5DCiPCV.getSource();
	if(!CQiZ4TmMie4E || !CQv4Q2sb5zeD7) {
		CQBh5DCiPCV.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_SpinSlash(CQ1PEe2SCLoe8V)
{
	if(!CQ1PEe2SCLoe8V)	return;
	local CQUyjADtTTf = CQ1PEe2SCLoe8V.getParent();
	
	return;
}

function onEnd_appendage_SpinSlash(CQHnHNWdFEAhB)
{
	if(!CQHnHNWdFEAhB)	return;
	
	local CQjmnhlC9J = CQHnHNWdFEAhB.getParent();
	CQjmnhlC9J = sq_GetCNRDObjectToActiveObject(CQjmnhlC9J);
	if(!CQjmnhlC9J) return;
	
	if(!CQjmnhlC9J.isMovablePos(CQjmnhlC9J.getXPos(), CQjmnhlC9J.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQjmnhlC9J,200);
	return;
}
