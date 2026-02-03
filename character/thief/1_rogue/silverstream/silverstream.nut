//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function onAfterSetState_silverstream(obj, state, datas, isResetTimer)
{	
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);

	switch(subState)
	{
		case 91:
			local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, -1, false, "character/thief/1_rogue/silverstream/ap_silverstream.nut", true);
			if(appendage)
			{
				obj.getVar("hitEndCount").setInt(0, 7);
				local skill_level = sq_GetSkillLevel(obj, 57);
				local change_time = sq_GetLevelData(obj, 57, 0, skill_level);
				appendage.sq_SetValidTime(change_time);
			}
		break;
		case 92:
			local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/silverstream/ap_silverstream.nut");
			appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/silverstream/ap_silverstream.nut");
			if(appendage && appendage.isValid())
			{
				appendage.setValid(false);
			}
		break;
	}
}


function procAppend_silverstream(obj)
{
	if(!obj) return;
	local state = obj.sq_GetState();
	if (state != 121)
	{
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	local change = sq_GetIntData(obj, 57, 43);
	local appendage = CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/thief/1_rogue/silverstream/ap_silverstream.nut");
	appendage = obj.GetSquirrelAppendage("character/thief/1_rogue/silverstream/ap_silverstream.nut");
		if(appendage && appendage.isValid())
		{
			if(hitEndCount < change)
			{
				obj.getVar("hitEndCount").setInt(0, change);
				obj.getVar("appearEffect").setInt(0, 1);
				obj.getVar("appearEffect").setInt(1, 1);
				obj.getVar("appearEffect").setInt(2, 1);
				obj.getVar("appearEffect").setInt(3, 1);
				obj.getVar("appearEffect").setInt(4, 1);
				obj.getVar("appearEffect").setInt(5, 1);
				obj.getVar("appearEffect").setInt(6, 1);
			}
		}
	}
}