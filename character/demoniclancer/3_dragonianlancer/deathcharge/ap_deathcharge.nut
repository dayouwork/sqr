
function sq_AddFunctionName(CQIFqLCJlI)
{
	CQIFqLCJlI.sq_AddFunctionName("proc", "proc_appendage_DeathCharge")
	CQIFqLCJlI.sq_AddFunctionName("onStart", "onStart_appendage_DeathCharge")
	CQIFqLCJlI.sq_AddFunctionName("onEnd", "onEnd_appendage_DeathCharge")
}

function onStart_appendage_DeathCharge(CQ7p38s)
{
	if(!CQ7p38s)	return;
	local CQrQqYmUd = CQ7p38s.getParent();
	
	return;
}

function proc_appendage_DeathCharge(CQCz3iR1eJ4)
{
	if(!CQCz3iR1eJ4)	return;
	local CQc9pJVF = CQCz3iR1eJ4.getParent();
	local CQAMg5ruYU = CQCz3iR1eJ4.getSource();
	CQAMg5ruYU = sq_GetCNRDObjectToSQRCharacter(CQAMg5ruYU);
	if(!CQc9pJVF || !CQAMg5ruYU)
	{
		CQCz3iR1eJ4.setValid(false);
		return;
	}
	local CQdHFxl = CQCz3iR1eJ4.getTimer().Get();
	if(CQCz3iR1eJ4.getVar("pool").get_obj_vector_size() == 0 && CQdHFxl > 200)
	{
		local CQyaby3Bh = CQc9pJVF.getCurrentAnimation() ? sq_GetHeightObject(CQc9pJVF)/2:20;
		local CQNeNFFAyb3 = "passiveobject/changqing_751675335_new/demoniclancer/animation/deathcharge/holdingaddloop_01.ani";
		local CQbcb3tc = sq_AddDrawOnlyAniFromParent(CQc9pJVF, CQNeNFFAyb3, 0 ,0 , CQyaby3Bh);
		sq_moveWithParent(CQc9pJVF, CQbcb3tc);
		destroyObjectByVar(CQCz3iR1eJ4, "pool");
		CQCz3iR1eJ4.getVar("pool").push_obj_vector(CQbcb3tc);
	}
	
	if(CQAMg5ruYU.getState() != STATE_DEATHCHARGE)
		CQCz3iR1eJ4.setValid(false);
	return;
}

function onEnd_appendage_DeathCharge(CQFfBTz8md)
{
	if(!CQFfBTz8md)	return;
	
	local CQ21trL = CQFfBTz8md.getParent();
	CQ21trL = sq_GetCNRDObjectToActiveObject(CQ21trL);
	if(!CQ21trL) return;
	destroyObjectByVar(CQFfBTz8md, "pool");
	if(!CQ21trL.isMovablePos(CQ21trL.getXPos(), CQ21trL.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQ21trL,200);
	return;
}
