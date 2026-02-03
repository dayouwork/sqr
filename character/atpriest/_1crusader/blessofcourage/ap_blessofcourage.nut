
function sq_AddFunctionName(CQkflQtf8G)
{
	CQkflQtf8G.sq_AddFunctionName("drawAppend", "drawAppend_appendage_BlessOfCourage")
	CQkflQtf8G.sq_AddFunctionName("proc", "proc_appendage_BlessOfCourage")
	CQkflQtf8G.sq_AddFunctionName("onStart", "onStart_appendage_BlessOfCourage")
	CQkflQtf8G.sq_AddFunctionName("onEnd", "onEnd_appendage_BlessOfCourage")
	CQkflQtf8G.sq_AddFunctionName("isEnd", "isEnd_appendage_BlessOfCourage")
}

function proc_appendage_BlessOfCourage(CQa1LIxVqRyO)
{
    if(!CQa1LIxVqRyO)	return;
    local CQ5JQV5tF = CQa1LIxVqRyO.getParent();
    if(!CQ5JQV5tF)
    {
        CQa1LIxVqRyO.setValid(false);
        return;
    }

    local CQRgfUVW = "character/atpriest/_1crusader/ariaofcourage/ap_ariaofcourage.nut";
    local CQAMwNLCtJGA = 0.0;
    if(CNSquirrelAppendage.sq_IsAppendAppendage(CQ5JQV5tF, CQRgfUVW))
    {
        local CQ8v3adO1WG9 = CNSquirrelAppendage.sq_GetAppendage(CQ5JQV5tF, CQRgfUVW);
        CQAMwNLCtJGA = CQ8v3adO1WG9.getVar().get_vector(0) * 0.01;
    }

    local CQrgpZXe = CQa1LIxVqRyO.getVar("info").get_vector(0) * (1.0 + CQAMwNLCtJGA);
    local CQC3h9a7L8 = CQa1LIxVqRyO.getVar("info").get_vector(1) * (1.0 + CQAMwNLCtJGA);
    local CQcLGbULheeO = CQa1LIxVqRyO.getVar("info").get_vector(2) * (1.0 + CQAMwNLCtJGA);
    local CQAObofaA = CQa1LIxVqRyO.getVar("info").get_vector(3) * (1.0 + CQAMwNLCtJGA);
    local CQdtNKCT6To = CQa1LIxVqRyO.getVar("info").get_vector(4) * (1.0 + CQAMwNLCtJGA);
    local CQyby7r3 = CQa1LIxVqRyO.getVar("info").get_vector(5) * (1.0 + CQAMwNLCtJGA);

    local CQNhdcTHBJ = CQa1LIxVqRyO.sq_getChangeStatus("BlessOfProtection");
    if(!CQNhdcTHBJ)
    {
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 4, false, CQrgpZXe.tointeger() );
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 31, false, CQC3h9a7L8.tointeger() );
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 53, false, CQcLGbULheeO.tointeger() );
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 54, false, CQcLGbULheeO.tointeger() );
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 0, false, CQAObofaA.tointeger());
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 1, false, CQdtNKCT6To.tointeger());
        CQNhdcTHBJ = CQa1LIxVqRyO.sq_AddChangeStatus("BlessOfProtection", CQ5JQV5tF, CQ5JQV5tF, 0, 33, false, -CQyby7r3.tointeger() );
    }
    else if(CQNhdcTHBJ)
    {
        CQNhdcTHBJ.clearParameter();
        CQNhdcTHBJ.addParameter(4, false, CQrgpZXe.tofloat());
        CQNhdcTHBJ.addParameter(31, false, CQC3h9a7L8.tofloat());
        CQNhdcTHBJ.addParameter(35, false, CQcLGbULheeO.tofloat());
        CQNhdcTHBJ.addParameter(54, false, CQcLGbULheeO.tofloat());
        CQNhdcTHBJ.addParameter(0, false, CQAObofaA.tofloat());
        CQNhdcTHBJ.addParameter(1, false, CQdtNKCT6To.tofloat());
        CQNhdcTHBJ.addParameter(33, false, -CQyby7r3.tofloat());
    }
    return;
}

function appendage_onStart_BlessOfCourage(CQbjyu2mlhzR)
{
	
}

function onStart_appendage_BlessOfCourage(CQF59GDgG)
{
	if(!CQF59GDgG)	return;
	local CQgXP4WMdGU = CQF59GDgG.getParent();
	appendage_onStart_BlessOfCourage(CQF59GDgG);
	return;
}

function onEnd_appendage_BlessOfCourage(CQoAxzli)
{
	if(!CQoAxzli)	return;
	
	local CQ2uXWKv2y = CQoAxzli.getParent();
	CQ2uXWKv2y = sq_GetCNRDObjectToActiveObject(CQ2uXWKv2y);
	if(!CQ2uXWKv2y) return;
	
	return;
}

function isEnd_appendage_BlessOfCourage(CQmUwDodvB7Q)
{
	if(!CQmUwDodvB7Q) return false;
	local CQJT52vSO = CQmUwDodvB7Q.getTimer().Get();
	return false;
}

function drawAppend_appendage_BlessOfCourage(CQk7ak8tjWj, CQaV5eZx, CQ5DaPEC78, CQwojNhOqeXS, CQZqHhNzD)
{
	if(!CQk7ak8tjWj) return;
	local CQ8lUqP6 = CQk7ak8tjWj.getParent();
	if(!CQ8lUqP6)
	{
		CQk7ak8tjWj.setValid(false);
		return;
	}
	
	return;
}
