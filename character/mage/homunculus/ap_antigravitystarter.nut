function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("proc", "proc_appendage_antigravitystarter")
}


function proc_appendage_antigravitystarter ( appendage ) 
{
    if(!appendage) 
    {
    	return;		
    }
    local obj = sq_GetCNRDObjectToSQRCharacter(appendage.getParent());
    local time = obj.sq_GetStateTimer();
    if(time > 1) 
    {
		local size = obj.sq_GetIntData(103, 9);
		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
		sq_BinaryStartWrite();
		sq_BinaryWriteDword(size); //ÍôÌªÛôêÌ
		obj.sq_SendCreatePassiveObjectPacket(23047, 0, 100, 0, 0);
    }
}
