
function sq_AddFunctionName(CQNJoueg)
{
	CQNJoueg.sq_AddFunctionName("drawAppend", "drawAppend_appendage_EssenceOfPhlege")
	CQNJoueg.sq_AddFunctionName("proc", "proc_appendage_EssenceOfPhlege")
	CQNJoueg.sq_AddFunctionName("onStart", "onStart_appendage_EssenceOfPhlege")
	CQNJoueg.sq_AddFunctionName("onEnd", "onEnd_appendage_EssenceOfPhlege")
	CQNJoueg.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EssenceOfPhlege")
}

function proc_appendage_EssenceOfPhlege(CQbKgHkMeH)
{
	if(!CQbKgHkMeH)	return;
	local CQFID41iJ3er = CQbKgHkMeH.getParent();
	local CQgWvzSvR = CQbKgHkMeH.getSource();
	CQgWvzSvR = sq_GetCNRDObjectToSQRCharacter(CQgWvzSvR);
	if(!CQFID41iJ3er || !CQgWvzSvR)
	{
		CQbKgHkMeH.setValid(false);
		return;
	}
	
	local CQovDtcdOFo = CQbKgHkMeH.getVar("info").get_vector(0);
	local CQ2gvD6S = CQbKgHkMeH.getVar("info").get_vector(1);
	local CQk3V2JWnbA8 = CQbKgHkMeH.getVar("info").get_vector(2);
	
	
	if(CQbKgHkMeH.getVar("ani").get_obj_vector_size() == 0)
	{
		local CQaZWTixC = "character/priest/effect/animation/atessenceofphlege/teardebuff_02.ani";
		local CQ4P8eYCT9 = sq_AddDrawOnlyAniFromParent(CQFID41iJ3er, CQaZWTixC, 0, 1, CQk3V2JWnbA8);
		sq_moveWithParent(CQFID41iJ3er, CQ4P8eYCT9);
		CQbKgHkMeH.getVar("ani").push_obj_vector(CQ4P8eYCT9);
	}
	
	
	local CQQyOA7OocUI = "character/atpriest/_2inquisitor/holyflame/ap_holyflametar.nut";		
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQFID41iJ3er, CQQyOA7OocUI)) return
	local CQLnzMIw9 = CNSquirrelAppendage.sq_GetAppendage(CQFID41iJ3er, CQQyOA7OocUI);
	local CQljLhq6w7t = CQLnzMIw9.getVar("damage").getInt(0);			
	local CQI5lQgL = CQLnzMIw9.getVar("info").get_vector(4);		
	CNSquirrelAppendage.sq_RemoveAppendage(CQFID41iJ3er, CQQyOA7OocUI);	
	
	local CQaZWTixC = "character/atpriest/_2inquisitor/essenceofphlege/ap_essenceofphlegeburn.nut";		
	local CQrAQVOks5hM = CNSquirrelAppendage.sq_AppendAppendage(CQFID41iJ3er, CQgWvzSvR, SKILL_HOLYFLAME, false, CQaZWTixC, true);
	CQrAQVOks5hM.getAppendageInfo().setValidTime(CQovDtcdOFo);					
	sq_HoldAndDelayDie(CQFID41iJ3er, CQgWvzSvR, true, true, false, 0, 0, ENUM_DIRECTION_NEUTRAL, CQrAQVOks5hM);
	CQrAQVOks5hM.getVar("info").clear_vector();
	CQrAQVOks5hM.getVar("info").push_vector(CQ2gvD6S);								
	CQrAQVOks5hM.getVar("info").push_vector(CQk3V2JWnbA8);								
	CQrAQVOks5hM.getVar("info").push_vector(CQljLhq6w7t);							
	CQrAQVOks5hM.getVar("info").push_vector(CQI5lQgL);						
	
	CQbKgHkMeH.setValid(false);
	return;
}

function onVaildTimeEnd_appendage_EssenceOfPhlege(CQCu4RQ3g)
{
	if(!CQCu4RQ3g) return;

	local CQcUpU3ptHY = CQCu4RQ3g.getParent();
	local CQAkhaFU = CQCu4RQ3g.getSource();

	if(!CQAkhaFU || !CQcUpU3ptHY) {
		CQCu4RQ3g.setValid(false);
		return;
	}

}

function appendage_onStart_EssenceOfPhlege(CQdTGXtgUU)
{
	
}


function onStart_appendage_EssenceOfPhlege(CQy7nxzGSF3T)
{
	if(!CQy7nxzGSF3T)	return;
	local CQNVGy5ul = CQy7nxzGSF3T.getParent();
	appendage_onStart_EssenceOfPhlege(CQy7nxzGSF3T);
	return;
}

function onEnd_appendage_EssenceOfPhlege(CQbFbFHvpvd)
{
	if(!CQbFbFHvpvd)	return;
	destroyObjectByVar(CQbFbFHvpvd, "ani");
	
	local CQFpN3nN = CQbFbFHvpvd.getParent();
	CQFpN3nN = sq_GetCNRDObjectToActiveObject(CQFpN3nN);
	if(!CQFpN3nN) return;
	
	if(!CQFpN3nN.isMovablePos(CQFpN3nN.getXPos(), CQFpN3nN.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQFpN3nN,200);
	return;
}

function drawAppend_appendage_EssenceOfPhlege(CQgQyldAe9, CQozdrXWJrJA, CQJ9PSa9f, CQkNx1UX, CQaGXjfI3w)
{
	if(!CQgQyldAe9) return;
	local CQ5ExwAzbs6f = CQgQyldAe9.getParent();
	if(!CQ5ExwAzbs6f)
	{
		CQgQyldAe9.setValid(false);
		return;
	}
	
	return;
}
