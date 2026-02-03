
function sq_AddFunctionName(CQSghJKqvNZW)
{
	CQSghJKqvNZW.sq_AddFunctionName("drawAppend", "drawAppend_appendage_FlowerOfPurification")
	CQSghJKqvNZW.sq_AddFunctionName("proc", "proc_appendage_FlowerOfPurification")
	CQSghJKqvNZW.sq_AddFunctionName("onStart", "onStart_appendage_FlowerOfPurification")
	CQSghJKqvNZW.sq_AddFunctionName("onEnd", "onEnd_appendage_FlowerOfPurification")
	CQSghJKqvNZW.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_FlowerOfPurification")
}

function appendage_onStart_FlowerOfPurification(CQf4F5o4OYQ)
{
	
}

function onVaildTimeEnd_appendage_FlowerOfPurification(CQuZbxvJ)
{
	if(!CQuZbxvJ) return;
	destroyObjectByVar(CQuZbxvJ, "Pool");
	local CQMPNy8oyC = CQuZbxvJ.getParent();
	local CQnybFLhXx9B = CQuZbxvJ.getSource();
	
	if(!CQnybFLhXx9B || !CQMPNy8oyC) {
		CQuZbxvJ.setValid(false);
		return;
	}

}

function proc_appendage_FlowerOfPurification(CQGnB3p1k)
{
	if(!CQGnB3p1k)	return;
	local CQhjtlgDDZT = CQGnB3p1k.getParent();
	CQhjtlgDDZT = sq_GetCNRDObjectToActiveObject(CQhjtlgDDZT);
	local CQp59rNb = CQGnB3p1k.getSource();
	CQp59rNb = sq_GetCNRDObjectToSQRCharacter(CQp59rNb);
	if(!CQhjtlgDDZT || !CQp59rNb)
	{
		CQGnB3p1k.setValid(false);
		return;
	}
	if(CQp59rNb.getState() != STATE_FLOWEROFPURIFICATION)
	{
		CQGnB3p1k.setValid(false);
		return;
	}
	
	local CQ3XPSPfQa = CQGnB3p1k.getVar("info").get_vector(0);
	if(IsInterval(CQGnB3p1k, CQ3XPSPfQa))
	{
		local CQqAxMwDM3Vj = CQp59rNb.getVar("FlowerOfPurificationHit").get_obj_vector(0);
		CQqAxMwDM3Vj = sq_GetCNRDObjectToCollisionObject(CQqAxMwDM3Vj);
		if(CQqAxMwDM3Vj && CQhjtlgDDZT.isInDamagableState(CQqAxMwDM3Vj))
			sq_SendHitObjectPacket(CQqAxMwDM3Vj, CQhjtlgDDZT, 0, 0, 5);
	}
	
	if(CQGnB3p1k.getVar("Pool").get_obj_vector_size() == 0)
	{	
		local CQKuZjjtc = CQhjtlgDDZT.getCurrentAnimation() ? CQhjtlgDDZT.getObjectHeight()/2:20;
		local CQTUwwMcKo5 = "character/priest/effect/animation/atdepravitysevensins/effect/delightflower_nograb_hit_loop.ani";	
		local CQskZOyV = sq_AddDrawOnlyAniFromParent(CQhjtlgDDZT, CQTUwwMcKo5, 0 , 1, CQKuZjjtc);
		sq_moveWithParent(CQhjtlgDDZT, CQskZOyV);
		CQGnB3p1k.getVar("Pool").push_obj_vector(CQskZOyV);
		if(sq_IsGrabable(CQp59rNb, CQhjtlgDDZT))
		{
			local CQ66wBxOtb = [
				"character/priest/effect/animation/atdepravitysevensins/effect/delightflower_wavehitghost_back.ani",
				"character/priest/effect/animation/atdepravitysevensins/effect/delightflower_wavehit01.ani",
				"character/priest/effect/animation/atdepravitysevensins/effect/delightflower_wavehitghost_front.ani",
			];
			foreach(id ,CQTUwwMcKo5 in CQ66wBxOtb)
			{
				CQskZOyV = sq_AddDrawOnlyAniFromParent(CQhjtlgDDZT, CQTUwwMcKo5, 0 , -1 + id, 0);
				sq_moveWithParent(CQhjtlgDDZT, CQskZOyV);
				CQGnB3p1k.getVar("Pool").push_obj_vector(CQskZOyV);
			}
		}
	}
	return;
}

function onEnd_appendage_FlowerOfPurification(CQeC5g5e4uSO)
{
	if(!CQeC5g5e4uSO)	return;
	destroyObjectByVar(CQeC5g5e4uSO, "Pool");
	local CQXDEmH7n = CQeC5g5e4uSO.getParent();
	CQXDEmH7n = sq_GetCNRDObjectToActiveObject(CQXDEmH7n);
	if(!CQXDEmH7n) return;
	
	if(!CQXDEmH7n.isMovablePos(CQXDEmH7n.getXPos(), CQXDEmH7n.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXDEmH7n,200);
	return;
}

function onStart_appendage_FlowerOfPurification(CQxojsiLAYL)
{
	if(!CQxojsiLAYL)	return;
	local CQPpHCYa = CQxojsiLAYL.getParent();
	appendage_onStart_FlowerOfPurification(CQxojsiLAYL);
	return;
}

function drawAppend_appendage_FlowerOfPurification(CQ9QUdCToC, CQtz1ns39zy1, CQD9npmHwI8, CQRNMLRm, CQiGu8VhYT)
{
	if(!CQ9QUdCToC) return;
	local CQ1EfYIMIaGm = CQ9QUdCToC.getParent();
	if(!CQ1EfYIMIaGm)
	{
		CQ9QUdCToC.setValid(false);
		return;
	}
	
	return;
}
