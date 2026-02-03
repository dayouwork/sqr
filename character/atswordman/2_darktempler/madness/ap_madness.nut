
function sq_AddFunctionName(CQMYsccstvMit)
{
	CQMYsccstvMit.sq_AddFunctionName("proc", "proc_appendage_Madness")
	CQMYsccstvMit.sq_AddFunctionName("onStart", "onStart_appendage_Madness")
	CQMYsccstvMit.sq_AddFunctionName("onEnd", "onEnd_appendage_Madness")
	CQMYsccstvMit.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_Madness")
}

function onVaildTimeEnd_appendage_Madness(CQnRTu6l5y)
{
	if(!CQnRTu6l5y) return;

	local CQGgKHJ4UB7x = CQnRTu6l5y.getParent();
	local CQh4m4iJVcsfw5 = CQnRTu6l5y.getSource();

	if(!CQh4m4iJVcsfw5 || !CQGgKHJ4UB7x) {
		CQnRTu6l5y.setValid(false);
		return;
	}

}

function proc_appendage_Madness(CQpZ2zfqlOj)
{
	if(!CQpZ2zfqlOj)	return;
	local CQ3PotChoXFZe = CQpZ2zfqlOj.getParent();
	local CQqygDs19z = CQpZ2zfqlOj.getSource();
	if(!CQqygDs19z || !CQ3PotChoXFZe) {
		CQpZ2zfqlOj.setValid(false);
		return;
	}
	
	if(CQpZ2zfqlOj.getVar("pool").get_obj_vector_size() == 0)
	{
		local CQKnD2mowsCi = CQ3PotChoXFZe.getCurrentAnimation() ? sq_GetObjectHeight(CQ3PotChoXFZe)/2:20;
		local CQTjRTRbH4wQq3 = sq_AddDrawOnlyAniFromParent(CQ3PotChoXFZe, "character/swordman/effect/animation/atmadness/hhbot_bot_a.ani", 0, 0, CQKnD2mowsCi);
		sq_moveWithParent(CQ3PotChoXFZe, CQTjRTRbH4wQq3);
		CQpZ2zfqlOj.getVar("pool").push_obj_vector(CQTjRTRbH4wQq3);
		CQTjRTRbH4wQq3 = sq_AddDrawOnlyAniFromParent(CQ3PotChoXFZe, "character/swordman/effect/animation/atmadness/hhtop_top_a.ani", 0, 0, CQKnD2mowsCi);
		sq_moveWithParent(CQ3PotChoXFZe, CQTjRTRbH4wQq3);
		CQpZ2zfqlOj.getVar("pool").push_obj_vector(CQTjRTRbH4wQq3);
	}
	
	return;
}

function onEnd_appendage_Madness(CQe5DeBfYk3xv)
{
	if(!CQe5DeBfYk3xv)	return;
	destroyObjectByVar(CQe5DeBfYk3xv, "pool");
	local CQXXvAWDIE = CQe5DeBfYk3xv.getParent();
	CQXXvAWDIE = sq_GetCNRDObjectToActiveObject(CQXXvAWDIE);
	if(!CQXXvAWDIE) return;
	
	if(!CQXXvAWDIE.isMovablePos(CQXXvAWDIE.getXPos(), CQXXvAWDIE.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQXXvAWDIE,200);
	return;
}

function onStart_appendage_Madness(CQxABNlyh2d2)
{
	if(!CQxABNlyh2d2)	return;
	local CQPuWh3dynPZzx = CQxABNlyh2d2.getParent();
	
	return;
}
