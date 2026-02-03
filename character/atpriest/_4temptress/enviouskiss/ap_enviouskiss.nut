
function sq_AddFunctionName(CQ6PORJRWVw)
{
	CQ6PORJRWVw.sq_AddFunctionName("proc", "proc_appendage_EnviousKiss")
	CQ6PORJRWVw.sq_AddFunctionName("onStart", "onStart_appendage_EnviousKiss")
	CQ6PORJRWVw.sq_AddFunctionName("onEnd", "onEnd_appendage_EnviousKiss")
	CQ6PORJRWVw.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_EnviousKiss")
}

function onStart_appendage_EnviousKiss(CQeyzmiN)
{
	local CQXnZaYunW = CQeyzmiN.getParent();
	if(!CQXnZaYunW) return;
	appendage_onStart_EnviousKiss(CQeyzmiN);
}

function appendage_onStart_EnviousKiss(CQxkQX7YAXfY)
{
	local CQt6LdKB6 = CQxkQX7YAXfY.getParent();
	if(!CQt6LdKB6) return;
	local CQVCQbmAoelk = CQt6LdKB6.getCurrentAnimation() ? CQt6LdKB6.getObjectHeight()/2:20;
	local CQYS4pRWB = sq_AddDrawOnlyAniFromParent(CQt6LdKB6, "character/priest/effect/animation/atenviouskiss/buffstart_01.ani", 0 , 1, CQVCQbmAoelk);
	sq_moveWithParent(CQt6LdKB6, CQYS4pRWB);
	destroyObjectByVar(CQxkQX7YAXfY, "EnviousKissPool");
	CQxkQX7YAXfY.getVar("EnviousKissPool").push_obj_vector(CQYS4pRWB);
	
	CQxkQX7YAXfY.getVar("zpos").setInt(0, CQVCQbmAoelk);
}

function onVaildTimeEnd_appendage_EnviousKiss(CQSiELV8wkU)
{
	if(!CQSiELV8wkU) return;

	local CQfmh7IX = CQSiELV8wkU.getParent();
	CQfmh7IX = sq_GetCNRDObjectToActiveObject(CQfmh7IX);
	if(!CQfmh7IX) return;
	
	sq_AddDrawOnlyAniFromParent(CQfmh7IX, "character/priest/effect/animation/atenviouskiss/buffend_01.ani", 0 , 1, CQSiELV8wkU.getVar("zpos").getInt(0));
}

function onEnd_appendage_EnviousKiss(CQuTGYqIfJ)
{
	if(!CQuTGYqIfJ)	return;
	destroyObjectByVar(CQuTGYqIfJ, "EnviousKissPool");
	
	local CQM7nihlIh7W = CQuTGYqIfJ.getParent();
	CQM7nihlIh7W = sq_GetCNRDObjectToActiveObject(CQM7nihlIh7W);
	if(!CQM7nihlIh7W) return;
	

	return;
}

function proc_appendage_EnviousKiss(CQnVMHF53)
{
	if(!CQnVMHF53)	return;
	local CQGBn5tKvFh = CQnVMHF53.getParent();
	CQGBn5tKvFh = sq_GetCNRDObjectToActiveObject(CQGBn5tKvFh);
	if(!CQGBn5tKvFh)
	{
		CQnVMHF53.setValid(false);
		return;
	}
	
	local CQhFNzzq = CQnVMHF53.getVar("info").get_vector(0);	
	local CQppyt4jjy = CQnVMHF53.getTimer().Get();
	
	local CQ3QdFG2SVXH = CQnVMHF53.getVar("EnviousKissPool").get_obj_vector(0);
	if(!CQ3QdFG2SVXH) return;
	local CQqzA2yo7 = CQ3QdFG2SVXH.getCurrentAnimation();
	if(!CQqzA2yo7) return;
	if(sq_IsEnd(CQqzA2yo7))
	{
		local CQK9xT9nqW2 = sq_AddDrawOnlyAniFromParent(CQGBn5tKvFh, "character/priest/effect/animation/atenviouskiss/buffloop_01.ani", 0 , 1, CQnVMHF53.getVar("zpos").getInt(0));
		sq_moveWithParent(CQGBn5tKvFh, CQK9xT9nqW2);
		destroyObjectByVar(CQnVMHF53, "EnviousKissPool");
		CQnVMHF53.getVar("EnviousKissPool").push_obj_vector(CQK9xT9nqW2);
	}
	
	if(CQppyt4jjy > CQhFNzzq) return;
	
	return;
}
