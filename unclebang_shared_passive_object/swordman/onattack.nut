//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////











function onAttack_po_swordman_shared(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;

	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local state = obj.getState();




	switch(id)
	{
		case 25:
			switch(state)
			{
				case 5:
					local Appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, parentChr, -1, false, "character/swordman/zigadvent/ap_zig_soulcutter.nut", true);
					Appendage.sq_SetValidTime(650);
					if(Appendage)
					{
					}
				break;
			}
		break;
	}
}



