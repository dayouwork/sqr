
function sq_AddFunctionName(CQNv4qw)
{
	CQNv4qw.sq_AddFunctionName("proc", "proc_appendage_ChainLance")
	CQNv4qw.sq_AddFunctionName("onStart", "onStart_appendage_ChainLance")
	CQNv4qw.sq_AddFunctionName("onEnd", "onEnd_appendage_ChainLance")
}

function proc_appendage_ChainLance(CQ6XSAYFAn1)
{
	if(!CQ6XSAYFAn1)	return;
	local CQEe5elfAv = CQ6XSAYFAn1.getParent();
	CQEe5elfAv = sq_GetCNRDObjectToActiveObject(CQEe5elfAv);
	local CQgLpfyN = CQ6XSAYFAn1.getSource();
	if(!CQEe5elfAv || !CQgLpfyN)
	{
		CQ6XSAYFAn1.setValid(false);
		return;
	}
	
	if(CQEe5elfAv.getZPos() == 0 && CQ6XSAYFAn1.getVar("info").getBool(0))	
	{
		if(CQgLpfyN.isMyControlObject())
		{
			sq_BinaryStartWrite();
			sq_BinaryWriteBool(0);	
			sq_BinaryWriteFloat(CQ6XSAYFAn1.getVar("infos").get_vector(0).tofloat());	
			sq_BinaryWriteWord(100);	
			sq_BinaryWriteWord(200);	
			local CQoOhUxAPq = true;	
			sq_BinaryWriteBool(CQoOhUxAPq);
			if(!CQoOhUxAPq)
				sq_BinaryWriteDword(sq_GetObjectId(CQEe5elfAv));	
			sq_SendCreatePassiveObjectPacketPos(CQgLpfyN,21035, 0, CQEe5elfAv.getXPos(), CQEe5elfAv.getYPos(), 0);
		}
		
		CQ6XSAYFAn1.setValid(false);
	}
	
	if(CQ6XSAYFAn1.getVar("info").getBool(0)) return;
	
	if(CQgLpfyN.isObjectType(273))
	{
		CQgLpfyN = sq_GetCNRDObjectToSQRCharacter(CQgLpfyN);
		if(CQgLpfyN.getState() != STATE_CHAINLANCE || CQgLpfyN.getSkillSubState() == 1)
			CQ6XSAYFAn1.setValid(false);
	}
	else if(CQgLpfyN.isObjectType(33))
	{
		if(CQgLpfyN.getState() == 11)
			CQ6XSAYFAn1.setValid(false);
	}
	
	return;
}

function onStart_appendage_ChainLance(CQ2tGa5)
{
	if(!CQ2tGa5)	return;
	local CQmbbZH9i = CQ2tGa5.getParent();
	
	return;
}

function onEnd_appendage_ChainLance(CQJhN9uAVUo)
{
	if(!CQJhN9uAVUo)	return;
	
	local CQkjybYr = CQJhN9uAVUo.getParent();
	CQkjybYr = sq_GetCNRDObjectToActiveObject(CQkjybYr);
	if(!CQkjybYr) return;
	
	if(!CQkjybYr.isMovablePos(CQkjybYr.getXPos(), CQkjybYr.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQkjybYr,200);
	return;
}
