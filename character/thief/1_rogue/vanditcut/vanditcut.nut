

function onAfterSetState_thief_vanditcut(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(0);
	
}



function onProcCon_thief_vanditcut(obj)
{
	if(!obj) return;

	local subState = obj.getVar("subState").get_vector(0);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);

	switch(subState)
	{
		case 0:
			if(obj.isMyControlObject() && hitEndCount > 0)
			{
					obj.getVar("vanditcutHitend").clear_vector();
					obj.getVar("vanditcutHitend").push_vector(hitEndCount);
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(23);
					obj.sq_AddSetStatePacket(32, STATE_PRIORITY_IGNORE_FORCE, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}