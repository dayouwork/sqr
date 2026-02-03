function onSetState_hurricaneturnheel(obj,state,datas,isResetTimer){
	if(!obj) return;
	local subState = obj.sq_GetVectorData(datas,0);
	obj.setSkillSubState(subState);
	obj.sq_StopMove();
	obj.sq_ZStop();
	switch(subState){
		case 0 :
			obj.sq_SetCurrentAnimation(HURRICANETURNHEEL_ANI_JUMP);
			break;
        case 1 :
			obj.sq_SetCurrentAnimation(HURRICANETURNHEEL_ANI_KIKC);
            obj.sq_SetCurrentAttackInfo(HURRICANETURNHEEL_ACK_KIKC);
            local rate = obj.sq_GetPowerWithPassive(SKILL_FIGHTER_HURRICANESUPERSUPLEX, -1, 2, -1, 1.0);
            obj.sq_SetCurrentAttackPower(rate);
            obj.getVar("TURNHEEL").setBool(0,true);
			break;
        case 2 :
			obj.sq_SetCurrentAnimation(HURRICANETURNHEEL_ANI_UP);
            local wavePath = "character/fighter/effect/animation/hurricanesupersuplex/turnheel/windbottom.ani";
            CreateAni(obj,wavePath,obj.getXPos(), obj.getYPos(),0,1.0);
			break;
        case 3 :
			obj.sq_SetCurrentAnimation(HURRICANETURNHEEL_ANI_DOWN);
            local windPath = "character/fighter/effect/animation/hurricanesupersuplex/turnheel/turndownwind_00.ani";
            CreateAni(obj,windPath,obj.getXPos(), obj.getYPos(),obj.getZPos(),1.0);
			break;
        case 4 :
            obj.sq_PlaySound("FT_WC_SPIKE_FIN");
            obj.sq_PlaySound("WC_SPIKE_CRASH");
            local rate = GetPassSkillRate(obj);
            local rate = obj.sq_GetPowerWithPassive(SKILL_FIGHTER_HURRICANESUPERSUPLEX, -1, 3, -1, rate);
            obj.sq_StartWrite();
            obj.sq_WriteDword(rate);
			obj.sq_SetCurrentAnimation(HURRICANETURNHEEL_ANI_FINISH);
            obj.sq_SendCreatePassiveObjectPacket(HURRICANETURNHEEL_PASSIVEOBJ,0,0,0,0);
            sq_SetMyShake(obj,20,350);
			break;

	}
}

function onEndCurrentAni_hurricaneturnheel(obj){
	if(!obj) return;
    local subState = obj.getSkillSubState();
    switch(subState){
        case 0 :
            ChrSetState(obj,[1],HURRICANETURNHEEL_TURNHILL);
            break;
        case 2 :
            ChrSetState(obj,[3],HURRICANETURNHEEL_TURNHILL);
            break;
        case 4 :
            local Var = obj.getVar("TURNHEEL");
            for(local i = 0 ; i < Var.get_obj_vector_size(); i++){
                local ani = Var.get_obj_vector(i);
                if(ani) ani.setValid(false);
            }
            obj.getVar("TURNHEEL").clear_obj_vector(); 
            sq_SimpleMoveToNearMovablePos(obj, 200);
            ChrSetState(obj,[],0);
            break;
    }
}

function onProc_hurricaneturnheel(obj){
	if(!obj) return;
    local subState = obj.getSkillSubState();
    local ani = sq_GetCurrentAnimation(obj);
    local currentTime = sq_GetCurrentTime(ani);
    local stopTime = sq_GetDelaySum(ani);
    local aniIndex = sq_GetCurrentFrameIndex(obj);
    switch(subState){
        case 0 :
            MoveChr(obj,8,85,currentTime,[stopTime,stopTime],true);
            break;
        case 1 :
            local xDis = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), 1);
            local xVelity = sq_GetUniformVelocity(obj.getXPos(),xDis, currentTime, stopTime); 
            local zVelity = sq_GetAccel(obj.getZPos(), 0, currentTime, stopTime, false);
            sq_MoveToNearMovablePos(obj,xVelity,obj.getYPos(),zVelity,obj.getXPos(),obj.getYPos(),zVelity, 20, -1, 3);
            if(obj.getZPos() == 0) ChrSetState(obj,[],0);
            break;
        case 2 :
            if(aniIndex < 4){
                local stopTime = ani.getDelaySum(0, 3);
                local zVelity = sq_GetUniformVelocity(obj.getZPos(),350, currentTime, stopTime); 
                obj.setCurrentPos(obj.getXPos(), obj.getYPos(),zVelity);
            }
            break;
        case 3 :
            local zVelity = sq_GetUniformVelocity(obj.getZPos(),0, currentTime, stopTime); 
            obj.setCurrentPos(obj.getXPos(), obj.getYPos(),zVelity);
            if(obj.getZPos() < 80){
                local ani = obj.getVar("TURNHEEL").get_obj_vector(0);
                if(ani) ani.setValid(false);
            }
            if(obj.getZPos() == 0) ChrSetState(obj,[4],HURRICANETURNHEEL_TURNHILL);
            break;
    }
}

function onAttack_hurricaneturnheel(obj,damager,boundingBox,isStuck){
    if(!obj) return;
    local subState = obj.getSkillSubState();
    if(subState == 1 && obj.getVar("TURNHEEL").getBool(0)){
        obj.getVar("TURNHEEL").clear_obj_vector(); 
        sq_SetMyShake(obj,12,150);
        obj.sq_PlaySound("FT_SKYSTEP");
        obj.sq_PlaySound("FINALHEAVEN_01");
        local objects = obj.getObjectManager();
        local xPos = objects.getFieldXPos(770, ENUM_DRAWLAYER_NORMAL);
        local yPos = objects.getFieldYPos(563, 0, ENUM_DRAWLAYER_NORMAL);
        local backPath = "character/fighter/effect/animation/hurricanesupersuplex/turnheel/backgroundcosmos_00.ani";
        CreateAni(obj,backPath,xPos,yPos,0,1.0);
        for(local i = 0 ; i < objects.getCollisionObjectNumber() ; i++){
            local object = objects.getCollisionObject(i);
            if(object.isInDamagableState(obj) && !sq_IsFixture(object) && sq_IsHoldable(obj, object)){
                local disPos = sq_GetDistance(obj.getXPos(), obj.getYPos(), object.getXPos(), object.getYPos(), true);
                if(disPos < 261){
                    local appendage = SetAppendage(object,obj,HURRICANETURNHEEL_TURNHILL,AP_HOLD_PATH,500,false);
                    sq_MoveToAppendage(object, obj, obj, 0, 0, -obj.getZPos(), 350, true, appendage);
                }
            }
        }
        obj.getVar("TURNHEEL").setBool(0,false);
        ChrSetState(obj,[2],HURRICANETURNHEEL_TURNHILL);
    }
}

function CreateAni(obj,path,xPos,yPos,zPos,size){
    local ani = sq_CreateAnimation("", path);
    ani.resize(size);
    local PooledObj = sq_CreatePooledObject(ani, false); 
    sq_SetCurrentDirection(PooledObj, ENUM_DIRECTION_RIGHT); 
    PooledObj.setCurrentPos(xPos, yPos,zPos);
    PooledObj = sq_SetEnumDrawLayer(PooledObj, ENUM_DRAWLAYER_BOTTOM);
    sq_AddObject(obj, PooledObj, OBJECTTYPE_DRAWONLY, true);
    obj.getVar("TURNHEEL").push_obj_vector(PooledObj);
}