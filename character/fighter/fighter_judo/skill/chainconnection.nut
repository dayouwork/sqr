
function onSetState_chainconnection(obj,state,datas,isResetTimer){
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas,0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();
	obj.getVar("FRAME_INDEX").clear_vector();
	obj.getVar("FRAME_INDEX").push_vector(subState);
	local object = obj.getVar("Conn").get_obj_vector(0);
	switch(subState){
        case 0 :
			obj.sq_SetCurrentAnimation(CONNECTION_ANI_KNUCKLE);
			obj.sq_SetCurrentAttackInfo(CONNECTION_ACK_KNUCKLE);
			break;
		case 1 :
			obj.setSkillCommandEnable(CHAINCONNECTION_RAPDI,true);
			obj.sq_SetCurrentAnimation(CONNECTION_ANI_TACKLE);
			obj.sq_SetCurrentAttackInfo(CONNECTION_ACK_TACKLE);
			local ani = sq_GetCustomAni(obj, CONNECTION_ANI_TACKLE);
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,ani.getDelaySum(0, 6),true);
			SetAppendage(obj,object,CHAINCONNECTION_RAPDI,AP_RAIPD_PATH,obj.sq_GetDelaySum()/2,false);
			break;
		case 2 :
			obj.sq_SetCurrentAnimation(CONNECTION_ANI_SAULT);
			obj.sq_SetCurrentAttackInfo(CONNECTION_ACK_SAULT);
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,obj.sq_GetDelaySum(),true);
			break;
		case 49 :
			obj.sq_SetCurrentAnimation(THROWENEMY_ANI_HOLD);
			local delTime = sq_GetLevelData(obj, subState, 3, sq_GetSkillLevel(obj, subState)) / 2;
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,delTime,true);
			break;
		case 68 :
			obj.getVar("FRAME_INDEX").push_vector(obj.sq_GetVectorData(datas,1));
			obj.sq_SetCurrentAnimation(SUPLEXCYCLONE_ANI_GRABCANNON);
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,obj.sq_GetDelaySum(),true);
			break;
		case 57 :
			obj.sq_SetCurrentAnimation(68);
			local delTime = obj.sq_GetDelaySum() + sq_GetDelaySum(sq_GetCustomAni(obj, 69));
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,delTime,true);
			break
	}
	obj.sq_SetStaticSpeedInfo(2,2,SPEED_VALUE_DEFAULT,SPEED_VALUE_DEFAULT,1.0,1.0);
}

function onEndCurrentAni_chainconnection(obj){
	if(!obj) return;
	local subState = obj.getSkillSubState();
	if(subState < 9){
		ChrSetState(obj,[],0);
	}else if(subState == 57){
		ChrSetState(obj,[2],subState);
	}else{
		local object = obj.getVar("Conn").get_obj_vector(0);
		local state = obj.getVar("FRAME_INDEX").get_vector(1);
		ChrSetState(obj,[state==89?2:5,sq_GetObjectId(object),sq_GetDirection(obj)],state==89?59:68);
	}
}

function onProc_chainconnection(obj){
	if(!obj) return;
	local subState = obj.getSkillSubState();
	local aniIndex = sq_GetCurrentFrameIndex(obj);
	local getVar = obj.getVar("Conn");
	local object = getVar.get_obj_vector(0);
	local xPos = getVar.get_vector(1);
	switch(subState){
		case 1 :
			obj.getVar("isEnter").setBool(0,false);
			local ani = sq_GetCurrentAnimation(obj);
			local zPos = getVar.get_vector(2);
			local currentTime = sq_GetCurrentTime(ani);
			local xDiff=0,delTime=0;
			if(sq_IsKeyDown(OPTION_HOTKEY_SKILL2,ENUM_SUBKEY_TYPE_ALL) && aniIndex > 4 && aniIndex < 8){
				obj.getVar("isEnter").setBool(0,true);
			}
			if(aniIndex < 2){
				local xPos = sq_GetDistancePos(xPos, obj.getDirection(), -30);
				sq_SetCurrentPos(obj,xPos,obj.getYPos(),zPos);
			}else if(aniIndex < 5){return;
			}else if(aniIndex < 8){
				if(aniIndex == 5) sq_SetMyShake(obj,4,160);
				delTime = ani.getDelaySum(5, 7);
				MoveChr(obj,-7,zPos + 20,currentTime,[delTime,delTime],true);
			}else if(aniIndex < 13){
				delTime = ani.getDelaySum(8, 12);
				MoveChr(obj,-2,0,currentTime,[delTime,delTime],true);
				}
			if(obj.getVar("isEnter").getBool(0)){
				ChrSetState(obj,[2],CHAINCONNECTION_RAPDI);
			}
			break;
		case 2 :
			if(aniIndex > 1 && obj.getVar("isEnter").getBool(0)){
				xPos += -(obj.getDirection() * 2 - 1) * 50
				sq_SetCurrentPos(obj,xPos,obj.getYPos(),0);
				createAnimationPooledObject(obj,CHAIN_ANI_02,true,xPos,obj.getYPos(),obj.getZPos());
				sq_flashScreen(obj,0,0,160,153,sq_RGB(255,255,255),GRAPHICEFFECT_NONE,ENUM_DRAWLAYER_BOTTOM)
				sq_SetMyShake(obj,4,240);
				SetAppendage(obj,object,CHAINCONNECTION_RAPDI,AP_RAIPD_PATH,obj.sq_GetDelaySum(),false);
				obj.getVar("isEnter").setBool(0,false);
			}
			break;
		case 68 :
			if(aniIndex == 7 || aniIndex == 14) sq_SetMyShake(obj,4,120);
			if(aniIndex == 21) sq_SetMyShake(obj,2,120);
			if(aniIndex == 25 || aniIndex == 30 || aniIndex == 34) sq_SetMyShake(obj,1,50);
			local state = obj.getVar("FRAME_INDEX").get_vector(1);
			if(aniIndex < 30){
				obj.setSkillCommandEnable(state,true);
				if(obj.sq_IsEnterSkill(state) != -1){
					ChrSetState(obj,[state==89?2:5,sq_GetObjectId(object),sq_GetDirection(obj)],state==89?59:68);
				}
			}else{
				obj.setSkillCommandEnable(state,false);
			}
			break;
		case 49 :
			obj.setSkillCommandEnable(subState,true);
			local cancel = false;
			if(!CNSquirrelAppendage.sq_IsAppendAppendage(object,AP_HOLD_PATH)) cancel = true;
			if(obj.sq_IsEnterSkill(subState) != -1) cancel = true;
			if(cancel){
				local xDir = sq_GetOppositeDirection(sq_GetDirection(obj));
				local data = [0,0,55,0,700,1,3,3,1000,2500,-1,sq_GetObjectId(object),subState,xDir];
				ChrSetState(obj,data,STATE_THROW);
                SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,500,true);
			}
	}
}

function onAttack_chainconnection(obj,object,boundingBox,isStuck){
	if(!obj || !object) return;
	local subState = obj.getSkillSubState();
	switch(subState){
		case 0 :
			sq_SetMyShake(obj,2,300);
			createAnimationPooledObject(obj,CHAIN_ANI_01,true,sq_GetCenterXPos(boundingBox),obj.getYPos(),sq_GetCenterZPos(boundingBox));
			SetAppendage(object,obj,CHAINCONNECTION_RAPDI,AP_HOLD_PATH,sq_GetDelaySum(sq_GetCurrentAnimation(obj)) + 150,true);
			SetAppendage(obj,object,CHAINCONNECTION_RAPDI,AP_RAIPD_PATH,obj.sq_GetDelaySum(),false);
	}
}
