function sq_AddFunctionName(CQkgfjH)
{
	CQkgfjH.sq_AddFunctionName("proc", "proc_appendage_HookandthrowEx")
	CQkgfjH.sq_AddFunctionName("onEnd", "onEnd_appendage_HookandthrowEx")
}

function proc_appendage_HookandthrowEx(CQa3SQuYO)
{
	if(!CQa3SQuYO) return;
	local CQ5LcOc94FY = CQa3SQuYO.getParent();
	local CQwPCBXA = CQa3SQuYO.getSource();
	if(!CQ5LcOc94FY || !CQwPCBXA) 
	{
		CQa3SQuYO.setValid(false);
		return;
	}
	if(CQ5LcOc94FY.getZPos() == 0)
	{
		local powerRate	= CQa3SQuYO.getVar("info").getInt(0);
		
		sq_BinaryStartWrite();
		sq_BinaryWriteBool(0);	
		sq_BinaryWriteFloat(powerRate.tofloat());	
		sq_BinaryWriteWord(100);	
		sq_BinaryWriteWord(200);	
		sq_BinaryWriteBool(true);
		local CQznCmm = CQwPCBXA.getXPos() > CQ5LcOc94FY.getXPos() ?  CQwPCBXA.getXPos() - CQ5LcOc94FY.getXPos() : CQ5LcOc94FY.getXPos() - CQwPCBXA.getXPos();
		local CQWjraRXF = CQ5LcOc94FY.getYPos() - CQwPCBXA.getYPos();
		if(CQwPCBXA.getDirection() == CQ5LcOc94FY.getDirection())
			CQznCmm = -CQznCmm;
		sq_SendCreatePassiveObjectPacket(CQwPCBXA, 21035, 0, CQznCmm, CQWjraRXF, 0, ENUM_DIRECTION_NEUTRAL);
		CQa3SQuYO.setValid(false);
	}
	return;
}

