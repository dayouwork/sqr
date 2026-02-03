//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function onAfterSetState_thief_verticalspiral(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);
}



function onProcCon_thief_verticalspiral(obj)
{
	if(!obj) return;

	local subState = obj.getVar("subState").get_vector(0);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	local currentAni = sq_GetCurrentAnimation(obj);
	local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
	local frameNum = sq_GetAniFrameNumber(currentAni, 0);

	switch(subState)
	{
		case 3:
			if(obj.isMyControlObject() && hitEndCount > 0)
			{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(STATE_VERTICALSPIRALHITEND, STATE_PRIORITY_IGNORE_FORCE, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}


