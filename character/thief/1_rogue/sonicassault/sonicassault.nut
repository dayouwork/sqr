//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function onAfterSetState_thief_sonicassault(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);
}



function onProcCon_thief_sonicassault(obj)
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
			if(obj.isMyControlObject() && hitEndCount > 0 && aniFrameIndex>=frameNum-1-3)
			{
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_AddSetStatePacket(STATE_SONICASSAULTHITEND, STATE_PRIORITY_IGNORE_FORCE, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}

function onAttack_thief_sonicassault(obj, damager, boundingBox, isStuck)
{
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if (subState == 0)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_IntVectPush(59);
		obj.sq_AddSetStatePacket(57, STATE_PRIORITY_USER , true);
	}
}
