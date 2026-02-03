//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////








function onAfterSetState_thief_verticalspiralex(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);
	if(obj.isMyControlObject() && subState == 3)
		sq_CreateDrawOnlyObject(obj, "character/thief/effect/animation/excelstrikehit4effectscreenline.ani", ENUM_DRAWLAYER_CONTACT, true);
}



function onProcCon_thief_verticalspiralex(obj)
{
	if(!obj) return;

	local subState = obj.getVar("subState").get_vector(0);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);

	if(obj.isMyControlObject() && hitEndCount > 0 && subState > 1 && sq_GetZPos(obj) == 0)
	{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(0);
			obj.sq_AddSetStatePacket(STATE_VERTICALSPIRALEXHITEND, STATE_PRIORITY_IGNORE_FORCE, true);
			obj.sq_PlaySound("R_TF_HITEND");
	}
}