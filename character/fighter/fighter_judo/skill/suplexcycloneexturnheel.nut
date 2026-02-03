function onSetState_suplexcycloneexturnheel(obj,state,datas,isResetTimer){
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas,0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();
	switch(subState){
        case 0:
			if(obj.getState() != 6){
				obj.getVar("ISMOVE").setBool(0,true);
				obj.sq_SetCurrentAnimation(SUPLEXCYCLONEEX_ANI_READY);
			}else{
				obj.getVar("ISMOVE").setBool(0,false);
				obj.sq_SetCurrentAnimation(SUPLEXCYCLONEEX_ANI_JUMP);
			}
			obj.getVar().setBool(0,false);
			obj.sq_SetCurrentAttackInfo(SUPLEXCYCLONEEX_ACK_DOWN);
			break;
		case 1:
			obj.sq_SetCurrentAnimation(SUPLEXCYCLONEEX_ANI_DOWN);
			break;
		case 2:
			local rate = GetPassSkillRate(obj);
			local rate = obj.sq_GetPowerWithPassive(105,68,4,-1,rate * 3);
			obj.sq_SetCurrentAnimation(SUPLEXCYCLONEEX_ANI_FINISH);
			obj.sq_StartWrite();
			obj.sq_WriteDword(rate);
			obj.sq_SendCreatePassiveObjectPacket(SUPLEXCYCLONEEX_PASSIVEOBJ,0,0,0,0);
			sq_SetMyShake(obj, 8, 250);
			break;
	}
	obj.sq_SetStaticSpeedInfo(2,2,SPEED_VALUE_DEFAULT,SPEED_VALUE_DEFAULT,1.0,1.0);
}


function onEndCurrentAni_suplexcycloneexturnheel(obj){
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if(subState < 2){
		ChrSetState(obj,[subState + 1],SUPLEXCYCLONEEX_TURNHILL);
		return;
	}
	ChrSetState(obj,[1,0,obj.getZPos()],6);
}

function onAttack_suplexcycloneexturnheel(obj,damager,boundingBox,isStuck){
	if(!obj) return;
	if(!damager.isObjectType(OBJECTTYPE_ACTIVE)) return;
	if(obj.getSkillSubState() == 1 && !obj.getVar().getBool(0))
		obj.getVar().setBool(0, true);
}

function onProc_suplexcycloneexturnheel(obj){
	local substate = obj.getSkillSubState();
	local aniIndex = sq_GetCurrentFrameIndex(obj);
	local cancel = true;
	switch(substate){
		case 0:
			if(obj.getVar("ISMOVE").getBool(0)){
				if(aniIndex < 2) cancel = false;
				MoveChr(obj,5,120,obj.sq_GetStateTimer(),[300,300],cancel);
			}
			break;
		case 1:
			if(obj.getVar().getBool(0))
				ChrSetState(obj,[2],SUPLEXCYCLONEEX_TURNHILL);
			MoveChr(obj,13,9,obj.sq_GetStateTimer(),[300,300],cancel);
			break;
		case 2:
			if(aniIndex == 4) sq_setCurrentAxisPos(obj, 2, obj.getZPos() + 8);
			break;
	}
}
