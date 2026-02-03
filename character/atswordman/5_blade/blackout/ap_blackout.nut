
function sq_AddFunctionName(CQxnjbMe1lWO)
{
	CQxnjbMe1lWO.sq_AddFunctionName("proc", "proc_appendage_BlackOut")
	CQxnjbMe1lWO.sq_AddFunctionName("onStart", "onStart_appendage_BlackOut")
	CQxnjbMe1lWO.sq_AddFunctionName("onEnd", "onEnd_appendage_BlackOut")
	CQxnjbMe1lWO.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlackOut")
}

function onVaildTimeEnd_appendage_BlackOut(CQPkHpSTWa6yKg)
{
	if(!CQPkHpSTWa6yKg) return;

	local CQ86UKcLLLa = CQPkHpSTWa6yKg.getParent();
	local CQWC176ahkhl = CQPkHpSTWa6yKg.getSource();

	if(!CQWC176ahkhl || !CQ86UKcLLLa) {
		CQPkHpSTWa6yKg.setValid(false);
		return;
	}

}

function onEnd_appendage_BlackOut(CQVSicJkApD9FS)
{
	if(!CQVSicJkApD9FS)	return;
	destroyObjectByVar(CQVSicJkApD9FS, "Pool");
	local CQYifui351c = CQVSicJkApD9FS.getParent();
	CQYifui351c = sq_GetCNRDObjectToActiveObject(CQYifui351c);
	if(!CQYifui351c) return;
	
	if(!CQYifui351c.isMovablePos(CQYifui351c.getXPos(), CQYifui351c.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQYifui351c,200);
	return;
}

function proc_appendage_BlackOut(CQSmSHYHUhXKp)
{
	if(!CQSmSHYHUhXKp)	return;
	local CQMTY47UVi = CQSmSHYHUhXKp.getParent();
	local CQn7SzsglN2uEh = CQSmSHYHUhXKp.getSource();
	CQn7SzsglN2uEh = sq_GetCNRDObjectToCharacter(CQn7SzsglN2uEh);
	if(!CQn7SzsglN2uEh || !CQMTY47UVi) {
		CQSmSHYHUhXKp.setValid(false);
		return;
	}
	if(CQSmSHYHUhXKp.getVar("Pool").get_obj_vector_size() == 0)
	{
		local CQGVYtmMGYu = CQMTY47UVi.getCurrentAnimation() ? sq_GetObjectHeight(CQMTY47UVi)/2:20;
		local CQhDCDRudy9Qa = sq_CreateDrawOnlyObject(CQMTY47UVi, "character/swordman/effect/animation/atblackout/monsterhold_00.ani", ENUM_DRAWLAYER_NORMAL, false);
		CQhDCDRudy9Qa.setCurrentPos(CQMTY47UVi.getXPos(), CQMTY47UVi.getYPos(), CQMTY47UVi.getZPos() + CQGVYtmMGYu);
		changQingATSwordmanMyAnimationS(CQhDCDRudy9Qa, 0.7);
		sq_moveWithParent(CQMTY47UVi, CQhDCDRudy9Qa);
		destroyObjectByVar(CQSmSHYHUhXKp, "Pool");
		CQSmSHYHUhXKp.getVar("Pool").push_obj_vector(CQhDCDRudy9Qa);
	}
	return;
}

function onStart_appendage_BlackOut(CQpor2BveV)
{
	if(!CQpor2BveV)	return;
	local CQ3p7kOd2xTR = CQpor2BveV.getParent();
	
	return;
}


