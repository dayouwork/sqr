
function sq_AddFunctionName(CQNcQ2wY)
{
	CQNcQ2wY.sq_AddFunctionName("proc", "proc_appendage_DepravitySevenSins")
	CQNcQ2wY.sq_AddFunctionName("onStart", "onStart_appendage_DepravitySevenSins")
	CQNcQ2wY.sq_AddFunctionName("onEnd", "onEnd_appendage_DepravitySevenSins")
	CQNcQ2wY.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_DepravitySevenSins")
}

function appendage_onStart_DepravitySevenSins(CQbf3kkVem)
{
	
}

function onEnd_appendage_DepravitySevenSins(CQF1pe1PJGt5)
{
	if(!CQF1pe1PJGt5)	return;
	local CQgJhPSrv = CQF1pe1PJGt5.getParent();
	CQgJhPSrv = sq_GetCNRDObjectToSQRCharacter(CQgJhPSrv);
	
	CQF1pe1PJGt5.sq_DeleteAppendages();
	
	return;
}


function onVaildTimeEnd_appendage_DepravitySevenSins(CQosGNr7Iys)
{
	if(!CQosGNr7Iys) return;

	local CQ2rnhTZ = CQosGNr7Iys.getParent();
	local CQmYNq2syd = CQosGNr7Iys.getSource();
	local CQJRbIiTXWvY = sq_GetCNRDObjectToSQRCharacter(CQ2rnhTZ);
	if(!CQmYNq2syd || !CQ2rnhTZ) {
		CQosGNr7Iys.setValid(false);
		return;
	}
	
	CQJRbIiTXWvY.sq_SetSoundTagCreatureCommand("PW_CMDPET");
	CQJRbIiTXWvY.sq_SetSoundTagLackMp("R_PW_NOMANA");
	CQJRbIiTXWvY.sq_SetSoundTagCoolTime("R_PW_COOLTIME");
	CQJRbIiTXWvY.sq_SetSoundTagDie("PW_DIE");
	CQJRbIiTXWvY.sq_SetSoundTagThrowItem("R_PW_THROW");
}

function proc_appendage_DepravitySevenSins(CQk2N8Y4m)
{
	if(!CQk2N8Y4m)	return;
	local CQa3yY7aD8w = CQk2N8Y4m.getParent();
	if(!CQa3yY7aD8w || CQa3yY7aD8w.getState() == 5)
	{
		CQk2N8Y4m.setValid(false);
		return;
	}
	if(sq_GetResultState() || sq_GetRewardState())
		CQk2N8Y4m.setValid(false);
	return;
}

function onStart_appendage_DepravitySevenSins(CQ5L9iKq)
{
	if(!CQ5L9iKq)	return;
	local CQwPPJphEL = CQ5L9iKq.getParent();
	appendage_onStart_DepravitySevenSins(CQ5L9iKq);
	return;
}
