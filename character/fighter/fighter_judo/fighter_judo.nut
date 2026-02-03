function onSetState_Judo(obj, state, datas){
	if(!obj || sq_getGrowType(obj) < 4) return true;
	local subState = obj.sq_GetVectorData(datas,0);
	if(sq_GetSkillLevel(obj, SKILL_TURNHELL)){
		local result = SetTurnhillEffect(obj,state,subState);
		if(result == -1) return result;
	}
	return SkillChange(obj,state,datas,subState);
}

function SkillChange(obj,state,datas,subState){
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj,AP_RAPPLING)) return true;
	local cancel = null;
	if(state == 68 && subState == 4){cancel=true;
	}else if(state == 13){
		if(subState == 0){
			local object = GetObjectById(obj,datas,11);
			SetAppendage(object,obj,state,AP_HOLD_PATH,600,true);
		}else{cancel=false;}
	}else if(state == 25){cancel=false;
	}else if(state == 37 && subState){cancel=false;
	}else if(state == STATE_FIGHTER_ELBOWTHROW && subState > 4){cancel=false;
	}else if(state == 6 || state == 17 || state == 38){
		SetData(obj,[],"Grabable",1,true);
	}
	if(cancel != null) SetData(obj,[state],"Grabable",0,cancel);
	return true;
}

function SetTurnhillEffect(obj,state,subState){
	if(state == 58){
		ChrSetState(obj,[0],WILDCANNONSPIKE_TURNHILL);
		return -1;
	}else if(state == 22 && subState == 105){
		ChrSetState(obj,[0],SUPLEXCYCLONEEX_TURNHILL);
		return -1;
	}else if(state == STATE_FIGHTER_HURRICANESUPERSUPLEX){
		ChrSetState(obj,[0],HURRICANETURNHEEL_TURNHILL);
		return -1;
	}
	return true;
}

function GetObjectById(obj,datas,index){
	return sq_GetObjectByObjectId(obj, obj.sq_GetVectorData(datas,index));
}

function ChrSetState(obj,data,state){
	obj.sq_IntVectClear();
	if(data.len() > 0){
		foreach(item in data){
			obj.sq_IntVectPush(item);
		}
	}
	obj.sq_AddSetStatePacket(state,STATE_PRIORITY_IGNORE_FORCE,true);
}


function GetPassSkillRate(obj){
	local skillLevel = sq_GetSkillLevel(obj, 22);
	local rate = 1.0 + (sq_GetLevelData(obj, 22, 1, skillLevel).tofloat() / 100.0) * 0.5;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj,AP_HOLD_PATH)){
		rate += sq_GetLevelData(obj, 50, 1, skillLevel).tofloat() / 100.0;
	}
	return rate;
}

function GetDefinitegrabTimer(obj){
	local skillLevel = sq_GetSkillLevel(obj, 50);
	return sq_GetLevelData(obj, 50, 0, skillLevel);
}

function MoveChr(obj,xPos,zPos,timer,vel,cancel){
	local xMaxPos = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), xPos);
	local xVelocity = sq_GetUniformVelocity(obj.getXPos(), xMaxPos, timer, vel[0]);
	local zVelocity = sq_GetUniformVelocity(obj.getZPos(), zPos, timer, vel[1]);
	local xPos = obj.getXPos();
	local yPos = obj.getYPos();
	local zPos = obj.getZPos();
	if(cancel){
		sq_MoveToNearMovablePos(obj,xVelocity,yPos , zVelocity, xPos, yPos, zVelocity, 20, -1, 3);
	}else{
		sq_MoveToNearMovablePos(obj,xVelocity,yPos , zPos, xPos, yPos, zPos, 20, -1, 3);
	}
}

function IsPassive(object){
    return object.isObjectType(OBJECTTYPE_PASSIVE);
}

function SetAppendage(obj,object,skillId,apPath,existTime,isHold){
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj,apPath))
		CNSquirrelAppendage.sq_RemoveAppendage(obj,apPath)
	local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, object, skillId, false, apPath, true);
	appendage.sq_SetValidTime(existTime);
	if(isHold && appendage){
		sq_HoldAndDelayDie(obj, object, true, false, false, 0, 0, ENUM_DIRECTION_NEUTRAL,appendage);
	}
	return appendage;
}

function SetDataObj(obj,datas,text){
	obj.getVar(text).clear_obj_vector();
	if(datas.len() > 0){
		foreach(item in datas){
			obj.getVar(text).push_obj_vector(item);
		}
	}
}

function SetData(obj,datas,text,index,bol){
    obj.getVar(text).clear_vector();
    if(datas.len() > 0){
        foreach(item in datas){
            obj.getVar(text).push_vector(item);
        }
    }
    if(bol != null) obj.getVar(text).setBool(index,bol);
}

function GetData(obj,text,index,bolIndex){
	if(index != null) return obj.getVar(text).get_vector(index);
	return obj.getVar(text).getBool(bolIndex);
}


