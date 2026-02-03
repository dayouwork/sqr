//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////











function onTimeEvent_po_thief_shared_rogue(obj, timeEventIndex, timeEventCount)
{
	if(!obj) return false;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local state = parentChr.sq_GetState();



	switch(timeEventIndex)
	{
		case 0:
			if(obj.isMyControlObject())
			{
				obj.resetHitObjectList();
			}
		break;
		case 1:
			if(obj.isMyControlObject())
			{
				sq_SendDestroyPacketPassiveObject(obj);
			}
		break;
	}
}

