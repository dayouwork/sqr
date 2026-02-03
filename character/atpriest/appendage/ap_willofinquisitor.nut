
function sq_AddFunctionName(CQ7NPZSn)
{
	CQ7NPZSn.sq_AddFunctionName("drawAppend", "drawAppend_appendage_WillOfInquisitor")
	CQ7NPZSn.sq_AddFunctionName("proc", "proc_appendage_WillOfInquisitor")
	CQ7NPZSn.sq_AddFunctionName("onStart", "onStart_appendage_WillOfInquisitor")
	CQ7NPZSn.sq_AddFunctionName("onEnd", "onEnd_appendage_WillOfInquisitor")
	CQ7NPZSn.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_WillOfInquisitor")
}

function onVaildTimeEnd_appendage_WillOfInquisitor(CQrGz9cRYM)
{
	if(!CQrGz9cRYM) return;

	local CQCEZb6BLvxR = CQrGz9cRYM.getParent();
	local CQcwwoJyh = CQrGz9cRYM.getSource();

	if(!CQcwwoJyh || !CQCEZb6BLvxR) {
		CQrGz9cRYM.setValid(false);
		return;
	}

}


function proc_appendage_WillOfInquisitor(CQAx5KiYyBq)
{
	if(!CQAx5KiYyBq)	return;
	local CQdda7YV = CQAx5KiYyBq.getParent();
	if(!CQdda7YV)
	{
		CQAx5KiYyBq.setValid(false);
		return;
	}
	CQdda7YV = sq_GetCNRDObjectToActiveObject(CQdda7YV);
	
	if(CQdda7YV.getVar("playBurnobj").get_obj_vector_size() == 0 || CQdda7YV.isDead())
		CQdda7YV.stopSound(202110);
	else
	{
		for(local CQyRjc7PUO = 0; CQyRjc7PUO < CQdda7YV.getVar("playBurnobj").get_obj_vector_size(); CQyRjc7PUO++)
		{
			local CQF2HusrS = CQdda7YV.getVar("playBurnobj").get_obj_vector(CQyRjc7PUO);
			if(!CQF2HusrS)
				CQdda7YV.getVar("playBurnobj").remove_obj_vector(CQF2HusrS);
		}
	}
	return;
}

function appendage_onStart_WillOfInquisitor(CQgKjHq7lzI)
{
	local CQoIH4gZ = CQgKjHq7lzI.getParent();
	CQoIH4gZ = sq_GetCNRDObjectToSQRCharacter(CQoIH4gZ);
	if(!CQoIH4gZ)
	{
		CQgKjHq7lzI.setValid(false);
		return;
	}
	
	
}

function onStart_appendage_WillOfInquisitor(CQ2WUzBsd4)
{
	if(!CQ2WUzBsd4)	return;
	local CQmvMWOTeTvX = CQ2WUzBsd4.getParent();
	appendage_onStart_WillOfInquisitor(CQ2WUzBsd4);
	return;
}

function onEnd_appendage_WillOfInquisitor(CQJguDQ4J)
{
	if(!CQJguDQ4J)	return;
	
	local CQk3f23Jv2e = CQJguDQ4J.getParent();
	CQk3f23Jv2e = sq_GetCNRDObjectToActiveObject(CQk3f23Jv2e);
	if(!CQk3f23Jv2e) return;
	
	if(!CQk3f23Jv2e.isMovablePos(CQk3f23Jv2e.getXPos(), CQk3f23Jv2e.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQk3f23Jv2e,200);
	return;
}

function drawAppend_appendage_WillOfInquisitor(CQaLSkFq, CQ5Odeth4o, CQwtAAz1uMRv, CQZbcN4oC, CQzhChHbmyz)
{
	if(!CQaLSkFq) return;
	local CQO4rQnf = CQaLSkFq.getParent();
	if(!CQO4rQnf)
	{
		CQaLSkFq.setValid(false);
		return;
	}
	
	return;
}
