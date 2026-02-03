PASSIVEOBJ_SUB_STATE_0 <- 6
PASSIVEOBJ_SUB_STATE_1 <- 7
PASSIVEOBJ_SUB_STATE_2 <- 8
PASSIVEOBJ_SUB_STATE_3 <- 9
PASSIVEOBJ_SUB_STATE_4 <- 10
PASSIVEOBJ_SUB_STATE_5 <- 11
PASSIVEOBJ_SUB_STATE_6 <- 12

function setCustomData_po_Thief(obj, receiveData)
{
    if(!obj) return;
    local id = receiveData.readDword();
    local attackBonusRate = receiveData.readDword();
    local pChr = obj.getTopCharacter();
    obj.getVar("id").clear_vector();
    obj.getVar("id").push_vector(id);
    if (id == 5)
	{
        local substate = receiveData.readDword();
        local FirstLoopTime = receiveData.readDword();
        local FirstInterval = receiveData.readDword();
        if(substate == 0)
        {
            local ani = obj.getVar().GetAnimationMap("PhantomstromStart", "passiveobject/chunjie/thief/animation/phantomstrom/sphere/loop_circle_back_normal.ani");
            obj.setCurrentAnimation(ani);
            local attackInfo = sq_GetCustomAttackInfo(obj, 5);
            sq_SetCurrentAttackInfo(obj, attackInfo);
            attackInfo = sq_GetCurrentAttackInfo(obj);
            sq_SetCurrentAttackBonusRate(attackInfo, attackBonusRate);
            sq_SetCurrentAttackeHitStunTime(attackInfo, 0);
            obj.setTimeEvent(0, FirstInterval, 0, true);

        }else if(substate ==1)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/phantomstrom_bead_dodge.ani");
            obj.setCurrentAnimation(ani);
            obj.sq_SetMoveParticle("particle/phantomstrombead1.ptl", 0.0,0.0);    		
        }else if(substate ==2)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/phantomstrom_bead_dodge.ani");
            obj.setCurrentAnimation(ani);  
            obj.sq_SetMoveParticle("particle/phantomstrombead2.ptl", 0.0,0.0);             
        }else if(substate ==3)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/phantomstrom_bead_dodge.ani");
            obj.setCurrentAnimation(ani);    
            obj.sq_SetMoveParticle("particle/phantomstrombead3.ptl", 0.0,0.0);           
        }
        obj.getVar("AttackInfo").clear_vector();
        obj.getVar("AttackInfo").push_vector(FirstLoopTime); 
	}else if( id == 4)
	{
        local SecondattackRate = receiveData.readDword();
        local FinalattackRate = receiveData.readDword();
        local FirstLoopTime = receiveData.readDword();
        local FirstInterval = receiveData.readDword();
        local SecondLoopTime = receiveData.readDword();
        local SecondInterval = receiveData.readDword();
        obj.getVar("state").clear_vector();
        obj.getVar("state").push_vector(PASSIVEOBJ_SUB_STATE_0);
        local pIntVec = sq_GetGlobalIntVector();
        sq_IntVectorClear(pIntVec);
        sq_IntVectorPush(pIntVec, 0);
        obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_0, pIntVec, STATE_PRIORITY_AUTO, false, "");
        obj.getVar("AttackInfo").clear_vector();
        obj.getVar("AttackInfo").push_vector(attackBonusRate);
        obj.getVar("AttackInfo").push_vector(SecondattackRate);
        obj.getVar("AttackInfo").push_vector(FinalattackRate);
        obj.getVar("AttackInfo").push_vector(FirstLoopTime);
        obj.getVar("AttackInfo").push_vector(FirstInterval);
        obj.getVar("AttackInfo").push_vector(SecondLoopTime);
        obj.getVar("AttackInfo").push_vector(SecondInterval);
		obj.getVar("flag01").clear_vector();
		obj.getVar("flag01").push_vector(0);
	}
}


function onKeyFrameFlag_po_Thief(obj,flagIndex)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = obj.getVar("state").get_vector(0);
    if(id == 2 ) 
	{
		if(flagIndex == 2000)
		{
            if (passiveState == PASSIVEOBJ_SUB_STATE_0)
            {
                local pIntVec = sq_GetGlobalIntVector();
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_1, pIntVec, STATE_PRIORITY_AUTO, false, "");
            }else if (passiveState == PASSIVEOBJ_SUB_STATE_1)
            {
                local pIntVec = sq_GetGlobalIntVector();
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_2, pIntVec, STATE_PRIORITY_AUTO, false, "");
            }else if (passiveState == PASSIVEOBJ_SUB_STATE_2)
            {
                local pIntVec = sq_GetGlobalIntVector();
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_3, pIntVec, STATE_PRIORITY_AUTO, false, "");
            }else if (passiveState == PASSIVEOBJ_SUB_STATE_3)
            {
                local pIntVec = sq_GetGlobalIntVector();
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_4, pIntVec, STATE_PRIORITY_AUTO, false, "");
            }else if (passiveState == PASSIVEOBJ_SUB_STATE_4)
            {
                local pIntVec = sq_GetGlobalIntVector();
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_5, pIntVec, STATE_PRIORITY_AUTO, false, "");
	        }
		}
	}

	return true;
}


function setState_po_Thief(obj, state, datas)
{
	if(!obj) return;
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = state;
	obj.getVar("state").set_vector(0, passiveState);
    if(id == 4)
    {
        local attackBonusRate = obj.getVar("AttackInfo").get_vector(0);
        local SecondattackRate = obj.getVar("AttackInfo").get_vector(1);
        local FinalattackRate = obj.getVar("AttackInfo").get_vector(2);
        local FirstLoopTime = obj.getVar("AttackInfo").get_vector(3);
        local FirstInterval = obj.getVar("AttackInfo").get_vector(4);
        local SecondLoopTime = obj.getVar("AttackInfo").get_vector(5);
        local SecondInterval = obj.getVar("AttackInfo").get_vector(6);

        if(passiveState == PASSIVEOBJ_SUB_STATE_0)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/character/thief/Animation/Ballacre/attack_cast_phantom_strom.ani");
            obj.setCurrentAnimation(ani);            
        }else if(passiveState == PASSIVEOBJ_SUB_STATE_1)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/bottom.ani");
            obj.setCurrentAnimation(ani);
            local parentObj = obj.getParent();
            local appendage = CNSquirrelAppendage.sq_AppendAppendage(parentObj, obj, SKILL_PHANTOMSTROM, false, "character/thief/phantomstrom/ap_phantomstromsuck.nut", true);

            sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
            local len = (obj.getDirection() == ENUM_DIRECTION_LEFT) ? -100 : 100;
            sq_SetCurrentPos(obj, obj.getXPos() + len, obj.getYPos(), 0);
            local attackBonusRate =sq_GetBonusRateWithPassive(pChr,SKILL_PHANTOMSTROM, STATE_PHANTOMSTROM, 0, 1.0);
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(5);
            sq_BinaryWriteDword(attackBonusRate);
            sq_BinaryWriteDword(0);
            sq_BinaryWriteDword(FirstLoopTime);
            sq_BinaryWriteDword(FirstInterval);
            sq_SendCreatePassiveObjectPacketPos(obj,24341, 0,obj.getXPos(), obj.getYPos(), obj.getZPos() + 120);
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(5);
            sq_BinaryWriteDword(0);
            sq_BinaryWriteDword(1);
            sq_SendCreatePassiveObjectPacketPos(obj,24341, 0,obj.getXPos(), obj.getYPos(), obj.getZPos() + 120);
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(5);
            sq_BinaryWriteDword(0);
            sq_BinaryWriteDword(2);
            sq_SendCreatePassiveObjectPacketPos(obj,24341, 0,obj.getXPos(), obj.getYPos(), obj.getZPos() + 120);
            sq_BinaryStartWrite();
            sq_BinaryWriteDword(5);
            sq_BinaryWriteDword(0);
            sq_BinaryWriteDword(3);
            sq_SendCreatePassiveObjectPacketPos(obj,24341, 0,obj.getXPos(), obj.getYPos(), obj.getZPos() + 120);
        }
        else if(passiveState == PASSIVEOBJ_SUB_STATE_2)
        {
            CreatePhantomStromStartEnd(obj,100, 0, 0, 120);
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/ghost/expstart_back_dodge.ani");
            obj.setCurrentAnimation(ani);  
            sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_BOTTOM);
            sq_SetCurrentPos(obj, obj.getXPos(), obj.getYPos(), 0);
        }
        else if(passiveState == PASSIVEOBJ_SUB_STATE_3)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/chunjie/thief/animation/phantomstrom/ghost/expendfront_normal_back.ani");
            obj.setCurrentAnimation(ani);  
            sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);
            local attackInfo = sq_GetCustomAttackInfo(obj, 6);
            sq_SetCurrentAttackInfo(obj, attackInfo);
            attackInfo = sq_GetCurrentAttackInfo(obj);
            sq_SetCurrentAttackBonusRate(attackInfo, SecondattackRate);
            sq_SetCurrentAttackeHitStunTime(attackInfo, 10);
            obj.setTimeEvent(0, SecondInterval, 0, true);
            print("LoopAttack!!!");
        }
        else if(passiveState == PASSIVEOBJ_SUB_STATE_4)
        {
            local ani = sq_CreateAnimation("" , "passiveobject/character/thief/animation/darkexplosionphantomstrom.ani");
            obj.setCurrentAnimation(ani);
            local attackInfo = sq_GetCustomAttackInfo(obj, 7);
            sq_SetCurrentAttackInfo(obj, attackInfo);
            attackInfo = sq_GetCurrentAttackInfo(obj);
            sq_SetCurrentAttackBonusRate(attackInfo, FinalattackRate);
            CreatePhantomStromedExplosion1(obj, 200, 0, 0, 120);
            CreatePhantomStromedExplosion2(obj, 200, 0, 0, 120);
            CreatePhantomStromedExplosion3(obj, 200, 0, 0, 120);
            CreatePhantomStromedExplosion4(obj, 200, 0, 0, 120);
            sq_SetMyShake(obj,6,500);
            sq_flashScreen(obj, 50, 500, 300, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_NORMAL);
            local parentObj = obj.getParent();
            if (CNSquirrelAppendage.sq_IsAppendAppendage( parentObj, "character/thief/phantomstrom/ap_phantomstromsuck.nut"))
            CNSquirrelAppendage.sq_RemoveAppendage( parentObj, "character/thief/phantomstrom/ap_phantomstromsuck.nut");
        }
    }

}

function procAppend_po_Thief(obj)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = obj.getVar("state").get_vector(0);
	local pAni = obj.getCurrentAnimation();
	local frmIndex = sq_GetAnimationFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);
    local pIntVec = sq_GetGlobalIntVector();
	local SqrChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
    if (id == 5)
	{

        if(currentT >= obj.getVar("AttackInfo").get_vector(0))
        {
            obj.stopTimeEvent(0);
	        sq_SendDestroyPacketPassiveObject(obj);
        }

	}else if (id == 4)
	{

        if(passiveState == PASSIVEOBJ_SUB_STATE_3)
        {
            if(currentT >= obj.getVar("AttackInfo").get_vector(5))
            {
                obj.stopTimeEvent(0);
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_4, pIntVec, STATE_PRIORITY_AUTO, false, "");                
            }
        }
        else if(passiveState ==PASSIVEOBJ_SUB_STATE_2)
        {
            if(frmIndex >= 8)
            {
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_3, pIntVec, STATE_PRIORITY_AUTO, false, "");                
            }
        }
        else if(passiveState ==PASSIVEOBJ_SUB_STATE_1)
        {
            if(currentT >= obj.getVar("AttackInfo").get_vector(3))
            {
                sq_IntVectorClear(pIntVec);
                sq_IntVectorPush(pIntVec, 0);
                obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_2, pIntVec, STATE_PRIORITY_AUTO, false, "");                
            }
        }
        else if(passiveState ==PASSIVEOBJ_SUB_STATE_0)
        {
            if (frmIndex >= 14)
            {
                if (obj.getVar("flag01").get_vector(0) == 0)
                {
                    local pIntVec = sq_GetGlobalIntVector();
                    sq_IntVectorClear(pIntVec);
                    sq_IntVectorPush(pIntVec, 0);
                    obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_1, pIntVec, STATE_PRIORITY_AUTO, false, "");
                    obj.getVar("flag01").set_vector( 0, 1);
                }
            }
        }

	}
}


function onTimeEvent_po_Thief(obj, timeEventIndex, timeEventCount)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = obj.getVar("state").get_vector(0);

	if (id == 5)
	{
		if (timeEventIndex == 0)
		{
			obj.resetHitObjectList();
            sq_SetMyShake(obj,2,100);
		}
	}else if (id == 4)
	{
        if(passiveState == PASSIVEOBJ_SUB_STATE_3)
        {
            if (timeEventIndex == 0)
		    {
                obj.resetHitObjectList();
                sq_SetMyShake(obj,2,100);
            }
        }
    }

}


function onEndCurrentAni_po_Thief(obj)
{
	local id = obj.getVar("id").get_vector(0);
	local pChr = obj.getTopCharacter();
	local passiveState = obj.getVar("state").get_vector(0);
	if (id == 4)
	{
        if ( passiveState == PASSIVEOBJ_SUB_STATE_4)
        {
		    sq_SendDestroyPacketPassiveObject(obj);
        }
	}
}

function CreatePhantomStromedExplosion1(obj, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/character/thief/animation/darkexplosionparticle1.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function CreatePhantomStromedExplosion2(obj, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/character/thief/animation/darkexplosionparticle2.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function CreatePhantomStromedExplosion3(obj, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/character/thief/animation/darkexplosionparticle3.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function CreatePhantomStromedExplosion4(obj, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/character/thief/animation/darkexplosionparticle4.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}
function CreatePhantomStromStartEnd(obj, size, disX, disY, disZ)
{
	local ani = sq_CreateAnimation("","passiveobject/chunjie/thief/animation/phantomstrom/sphere/end_circle_back_normal.ani");
	local sizeRate = size.tofloat() / 100.0;
	ani.setImageRateFromOriginal(sizeRate, sizeRate);
	ani.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_NORMAL);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}