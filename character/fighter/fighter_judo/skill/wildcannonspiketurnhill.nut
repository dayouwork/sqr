function onSetState_wildcannonspiketurnhill(obj,state,datas,isResetTimer){
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas,0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();
	switch(subState){
        case 0:
			obj.sq_SetCurrentAnimation(WILDCANNONSPIKE_ANI_CAST);
			break;
		case 1:
			obj.getVar("ISMOVE").clear_vector();
			obj.getVar("ISMOVE").push_vector(obj.getZPos());
			obj.sq_SetCurrentAnimation(WILDCANNONSPIKE_ANI_FLY);
			break;
		case 2:
			local rate = GetPassSkillRate(obj);
			local rate = obj.sq_GetPowerWithPassive(88,58,6,-1,rate * 2);
			obj.sq_SetCurrentAnimation(WILDCANNONSPIKE_ANI_HIT);
			obj.sq_StartWrite();
			obj.sq_WriteDword(rate);
			obj.sq_SendCreatePassiveObjectPacket(WILDCANNONSPIKE_PASSIVEOBJ,0,0,0,0);
			sq_SetMyShake(obj, 14, 250);
			sq_setFullScreenEffect(obj,"Character/Priest/Effect/Animation/execution/grabEx/finish.ani");
			break;
	}
	obj.sq_SetStaticSpeedInfo(2,2,SPEED_VALUE_DEFAULT,SPEED_VALUE_DEFAULT,1.0,1.0);
}

function onEndCurrentAni_wildcannonspiketurnhill(obj){
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if(subState < 2){
		ChrSetState(obj,[subState + 1],WILDCANNONSPIKE_TURNHILL);
		return;
	}
	ChrSetState(obj,[],0);
}

function onProc_wildcannonspiketurnhill(obj){
	if(!obj) return;
	if(obj.getSkillSubState() == 1){
		if(obj.getZPos() == 0)
			ChrSetState(obj,[2],WILDCANNONSPIKE_TURNHILL);
		MoveChr(obj,obj.getVar("ISMOVE").get_vector(0) / 3,0,obj.sq_GetStateTimer(),[150,120],true);
	}
}
