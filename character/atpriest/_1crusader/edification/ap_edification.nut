
function sq_AddFunctionName(CQ25pqD1s)
{
	CQ25pqD1s.sq_AddFunctionName("proc", "proc_appendage_Edification")
	CQ25pqD1s.sq_AddFunctionName("onStart", "onStart_appendage_Edification")
	CQ25pqD1s.sq_AddFunctionName("onEnd", "onEnd_appendage_Edification")
	CQ25pqD1s.sq_AddFunctionName("onStartMap", "onStartMap_appendage_Edification")
}

function onStartMap_appendage_Edification(CQmC2sWi26b)
{
	if(!CQmC2sWi26b)
		return;
	local CQHSoClb = CQmC2sWi26b.getParent();
	if(CQmC2sWi26b.getVar("info").get_vector(1) == 0)
		CQmC2sWi26b.setValid(false);
}

function proc_appendage_Edification(CQjigf3fL)
{
	if(!CQjigf3fL)	return;
	local CQEmFnFSh44 = CQjigf3fL.getParent();
	if(!CQEmFnFSh44)
	{
		CQjigf3fL.setValid(false);
		return;
	}
	
	return;
}

function appendage_onStart_Edification(CQ4TbEbt)
{
    CQ4TbEbt.sq_DeleteEffectFront();
    local CQQ7BL9c6G = "character/priest/effect/animation/atedification/edification_buff_loop_wind.ani";
    CQ4TbEbt.sq_AddEffectFront(CQQ7BL9c6G);
	
	local CQLVt8ZVm2Ax = CQ4TbEbt.getParent();
	CQLVt8ZVm2Ax = sq_GetCNRDObjectToActiveObject(CQLVt8ZVm2Ax);
	if(!CQLVt8ZVm2Ax) return;
	local CQlD9vEOB = CQ4TbEbt.getVar("info").get_vector(0);
    local CQIotinezDL = CQ4TbEbt.sq_getChangeStatus("Edification");
    if(!CQIotinezDL)
        CQIotinezDL = CQ4TbEbt.sq_AddChangeStatus("Edification", CQLVt8ZVm2Ax, CQLVt8ZVm2Ax, 0, 11, false, CQlD9vEOB);
    else
    {
        CQIotinezDL.clearParameter();
        CQIotinezDL.addParameter(11, false, CQlD9vEOB.tofloat());
    }
}


function onStart_appendage_Edification(CQ7q8Jd7)
{
	if(!CQ7q8Jd7)	return;
	local CQrlO6PLfv = CQ7q8Jd7.getParent();
	appendage_onStart_Edification(CQ7q8Jd7);
	return;
}

function onEnd_appendage_Edification(CQWo5Do8sEz)
{
	if(!CQWo5Do8sEz)	return;
	
	local CQScovYqPW = CQWo5Do8sEz.getParent();
	CQScovYqPW = sq_GetCNRDObjectToActiveObject(CQScovYqPW);
	if(!CQScovYqPW) return;
	
	return;
}
