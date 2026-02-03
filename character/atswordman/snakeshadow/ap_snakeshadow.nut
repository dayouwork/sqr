
function sq_AddFunctionName(CQhWU6UsUP)
{
	CQhWU6UsUP.sq_AddFunctionName("proc", "proc_appendage_SnakeShadow")
	CQhWU6UsUP.sq_AddFunctionName("onStart", "onStart_appendage_SnakeShadow")
	CQhWU6UsUP.sq_AddFunctionName("onEnd", "onEnd_appendage_SnakeShadow")
	CQhWU6UsUP.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_SnakeShadow")
}

function onVaildTimeEnd_appendage_SnakeShadow(CQpv1cfqVVta)
{
	if(!CQpv1cfqVVta) return;

	local CQ3giyC4lx7W2D = CQpv1cfqVVta.getParent();
	local CQq31GsJpIs = CQpv1cfqVVta.getSource();

	if(!CQq31GsJpIs || !CQ3giyC4lx7W2D) {
		CQpv1cfqVVta.setValid(false);
		return;
	}

}

function proc_appendage_SnakeShadow(CQsLijmod5)
{
	if(!CQsLijmod5)	return;
	local CQ6OfQghelF7 = CQsLijmod5.getParent();
	local CQetSOD1JaYB44 = CQsLijmod5.getSource();
	if(!CQetSOD1JaYB44 || !CQ6OfQghelF7) {
		CQsLijmod5.setValid(false);
		return;
	}
	
	local CQXbYVWFv3X = CQsLijmod5.getTimer().Get();
	if(CQXbYVWFv3X < 50 || CQXbYVWFv3X > 100) return;
	if(CQ6OfQghelF7.getState() != 3 && CQ6OfQghelF7.getState() != 4)
	{
		CQsLijmod5.setValid(false);
		return;
	}
	
	local CQxhVRlbOUwKZ = sq_GetShuttleValue(CQsLijmod5.getVar("info").get_vector(0), CQsLijmod5.getVar("info").get_vector(1), CQXbYVWFv3X, 100);
	local CQP4Wm3fjp = sq_GetShuttleValue(CQsLijmod5.getVar("info").get_vector(2), CQsLijmod5.getVar("info").get_vector(3), CQXbYVWFv3X, 100);
	sq_SetCurrentPos(CQ6OfQghelF7, CQxhVRlbOUwKZ, CQP4Wm3fjp, CQ6OfQghelF7.getZPos());
	return;
}

function onStart_appendage_SnakeShadow(CQ9X7aFBu1iy)
{
	if(!CQ9X7aFBu1iy)	return;
	local CQtArXttXbdmH2 = CQ9X7aFBu1iy.getParent();
	
	return;
}

function onEnd_appendage_SnakeShadow(CQBu7d8cmDP)
{
	if(!CQBu7d8cmDP)	return;
	
	local CQviIbL8DNl9J = CQBu7d8cmDP.getParent();
	CQviIbL8DNl9J = sq_GetCNRDObjectToActiveObject(CQviIbL8DNl9J);
	if(!CQviIbL8DNl9J) return;
	
	if(!CQviIbL8DNl9J.isMovablePos(CQviIbL8DNl9J.getXPos(), CQviIbL8DNl9J.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQviIbL8DNl9J,200);
	return;
}
