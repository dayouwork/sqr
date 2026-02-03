
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStartMap", "onStartMap_appendage_virtualrush")
}


function sq_AddEffect(appendage)
{
}

function onStartMap_appendage_virtualrush(appendage)
{
	if(!appendage)
	{
		return;
	}
	local obj = appendage.getParent();
	obj.getVar("vtlexppointmark").set_vector(0, obj.getXPos());
	obj.getVar("vtlexppointmark").set_vector(1, obj.getYPos());
	local count = obj.getMyPassiveObjectCount(24240);
	for( local i = 0; i < count; ++i)
	{
		local object = obj.getMyPassiveObject(24240, i);
		if(object)
		{
			local state = object.getVar("state").get_vector(0);
			/*if(state == 12)
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 0);
				object.addSetStatePacket(0, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}*/
			if(state == 124)
			{
				/*local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 2);
				object.addSetStatePacket(121, pIntVec, STATE_PRIORITY_AUTO, false, "");*/
				local als1 = AddaAni_Als(object, "", "character/gunner/effect/animation/virtualrush/hologramloopbottom_00.ani", 0, 0, 0, 0, 100, 1.0, 2, 1);
				local als2 = AddaAni_Als(object, "", "character/gunner/effect/animation/virtualrush/hologramloopfront_00.ani", 0, 0, 0, 0, 100, 1.0, 1, 1);
				object.getVar("loop").clear_obj_vector();
				object.getVar("loop").push_obj_vector(als1);
				object.getVar("loop").push_obj_vector(als2);
			}
			/*if(state == 240)
			{
				local pIntVec = sq_GetGlobalIntVector();
				sq_IntVectorClear(pIntVec);
				sq_IntVectorPush(pIntVec, 2);
				object.addSetStatePacket(240, pIntVec, STATE_PRIORITY_AUTO, false, "");
			}*/
		}
	}
}