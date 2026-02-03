
function sq_AddFunctionName(CQDxFSUg7NdF)
{
	CQDxFSUg7NdF.sq_AddFunctionName("proc", "proc_appendage_ShadowBinding")
	CQDxFSUg7NdF.sq_AddFunctionName("onStart", "onStart_appendage_ShadowBinding")
	CQDxFSUg7NdF.sq_AddFunctionName("onEnd", "onEnd_appendage_ShadowBinding")
	CQDxFSUg7NdF.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ShadowBinding")
}

function onVaildTimeEnd_appendage_ShadowBinding(CQRdv1fMqYOHOw)
{
	if(!CQRdv1fMqYOHOw) return;

	local CQiMBkASFPT = CQRdv1fMqYOHOw.getParent();
	local CQ1Htwevx8Jtt = CQRdv1fMqYOHOw.getSource();

	if(!CQ1Htwevx8Jtt || !CQiMBkASFPT) {
		CQRdv1fMqYOHOw.setValid(false);
		return;
	}

}

function proc_appendage_ShadowBinding(CQUa9Pkdax)
{
	if(!CQUa9Pkdax)	return;
	local CQHePN1ARIBT = CQUa9Pkdax.getParent();
	local CQjY8gSWr5r8wq = CQUa9Pkdax.getSource();
	if(!CQjY8gSWr5r8wq || !CQHePN1ARIBT) {
		CQUa9Pkdax.setValid(false);
		return;
	}
	if(CQUa9Pkdax.getVar("pool").get_obj_vector_size() == 0)
	{
		destroyObjectByVar(CQUa9Pkdax, "pool");
		CQUa9Pkdax.getVar("pool").push_obj_vector(sq_CreateDrawOnlyObject(CQHePN1ARIBT, "character/swordman/effect/animation/atshadowbinding/monster_shadowbinding_monster_back.ani", ENUM_DRAWLAYER_NORMAL, true));
		CQUa9Pkdax.getVar("pool").push_obj_vector(sq_CreateDrawOnlyObject(CQHePN1ARIBT, "character/swordman/effect/animation/atshadowbinding/monster_shadowbinding_monster_front.ani", ENUM_DRAWLAYER_NORMAL, true));
		
	}
	
	if(CQjY8gSWr5r8wq.getState() > 11)
		CQUa9Pkdax.setValid(false);
	return;
}

function onEnd_appendage_ShadowBinding(CQRZ2sEr6g)
{
	if(!CQRZ2sEr6g)	return;
	destroyObjectByVar(CQRZ2sEr6g, "pool");
	local CQPwdkuX6Yvz9C = CQRZ2sEr6g.getParent();
	CQPwdkuX6Yvz9C = sq_GetCNRDObjectToActiveObject(CQPwdkuX6Yvz9C);
	if(!CQPwdkuX6Yvz9C) return;
	
	if(!CQPwdkuX6Yvz9C.isMovablePos(CQPwdkuX6Yvz9C.getXPos(), CQPwdkuX6Yvz9C.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQPwdkuX6Yvz9C,200);
	return;
}


function onStart_appendage_ShadowBinding(CQl3ZCKIP3gI)
{
	if(!CQl3ZCKIP3gI)	return;
	local CQILwfow5UStcP = CQl3ZCKIP3gI.getParent();
	
	return;
}
