
function sq_AddFunctionName(CQhNok8kp7Yo)
{
	CQhNok8kp7Yo.sq_AddFunctionName("proc", "proc_appendage_Greed")
	CQhNok8kp7Yo.sq_AddFunctionName("onStart", "onStart_appendage_Greed")
	CQhNok8kp7Yo.sq_AddFunctionName("onEnd", "onEnd_appendage_Greed")
	CQhNok8kp7Yo.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_Greed")
}

function onAttackParent_appendage_Greed(CQtq6HX4, CQBle5aJl1, CQv86xm, CQDBstRhd, CQRFTFV1wBE)
{
	if(!CQtq6HX4) return;
	local CQipJ2ID = CQtq6HX4.getParent();
	CQv86xm = sq_GetCNRDObjectToActiveObject(CQv86xm);
	if(!CQipJ2ID || !CQv86xm || CQRFTFV1wBE) return;
	local CQ1QmTTbYt = CQtq6HX4.getVar("info").get_vector(0);

	if (sq_getRandom(0, 99) > CQ1QmTTbYt || CQv86xm.getVar("GreedBuff").getBool(0) || CQv86xm.getHp() > 0) return; 
    CQv86xm.getVar("GreedBuff").setBool(0, true);

	if(CQipJ2ID.isMyControlObject())
	{
        print("create")
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(SKILL_GREED);
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(4));	
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(1));	
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(2));	
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(3));	
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(5));	
		sq_BinaryWriteDword(CQtq6HX4.getVar("info").get_vector(6));	
		sq_SendCreatePassiveObjectPacketPos(CQipJ2ID, 24381, 0, CQv86xm.getXPos(), CQv86xm.getYPos(), 0);
	}
}


function proc_appendage_Greed(CQwa9fFNCFJQ)
{
	if(!CQwa9fFNCFJQ)	return;
	local CQZeOUtuqfncOV = CQwa9fFNCFJQ.getParent();
	local CQzczaxYDvN = CQwa9fFNCFJQ.getSource();
	if(!CQzczaxYDvN || !CQZeOUtuqfncOV) {
		CQwa9fFNCFJQ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_Greed(CQOYZZ598AW3P)
{
	if(!CQOYZZ598AW3P)	return;
	local CQ8Rw9HAE9 = CQOYZZ598AW3P.getParent();
	
	return;
}

function onEnd_appendage_Greed(CQW25vnrMrEV)
{
	if(!CQW25vnrMrEV)	return;
	
	local CQVLEodzcOgFaX = CQW25vnrMrEV.getParent();
	CQVLEodzcOgFaX = sq_GetCNRDObjectToActiveObject(CQVLEodzcOgFaX);
	if(!CQVLEodzcOgFaX) return;
	
	if(!CQVLEodzcOgFaX.isMovablePos(CQVLEodzcOgFaX.getXPos(), CQVLEodzcOgFaX.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQVLEodzcOgFaX,200);
	return;
}
