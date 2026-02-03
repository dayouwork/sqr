function checkExecutableSkill_VirtualRush(obj)
{

		local isUseSkill = obj.sq_IsUseSkill(SKILL_VIRTUAL_RUSH);
		if (isUseSkill)
		{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(1);
		obj.sq_AddSetStatePacket(STATE_VIRTUAL_RUSH, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
		}
		return false;
}


function checkCommandEnable_VirtualRush(obj)
{

		return true;

}


function onSetState_VirtualRush(obj, state, datas, isResetTimer)
{


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local isMyControlObject = obj.sq_IsMyControlObject();

	local ani = null;
	local skilllevel = sq_GetSkillLevel(obj, SKILL_VIRTUAL_RUSH);

		if(substate == 0)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_VIRTUAL_RUSH_BODY);
		//createhologramstart_bottom(obj ,250 ,0 ,0 );
		//createhologramstart_front(obj ,250 ,1 ,0);
		//createhologramstart_back(obj ,250 ,-1 ,0);
		obj.sq_PlaySound("GN_VIRTUALRUSH_01");
		}else if(substate == 1)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_VIRTUAL_RUSH_EXP);
		createhologramstart_bottom(obj ,250 ,0 ,0 );
		createhologramstart_front(obj ,250 ,1 ,0);
		createhologramstart_back(obj ,250 ,-1 ,0);
		obj.sq_PlaySound("GN_VIRTUALRUSH_02");
		}else if(substate == 2)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_VIRTUAL_RUSH_EXP2);
		obj.sq_PlaySound("GN_VIRTUALRUSH_03");
createhologramend_front(obj ,250 ,0 ,0);
createhologramend_bottom(obj ,250 ,0 ,0);
createhologramend_back(obj ,250 ,0 ,0);
createhologramd1_end(obj ,230 ,0 ,0 );
createhologramd1_end(obj ,430 ,50 ,0 );
createhologramd1_end(obj ,430 ,0 ,0 );
createhologramd1_end(obj ,430 ,-50 ,0 );
createhologramd1_end(obj ,350 ,50 ,0 );
createhologramd1_end(obj ,350 ,0 ,0 );
createhologramd1_end(obj ,350 ,-50 ,0 );
createhologramez8_end(obj ,230 ,0 ,0 );
createhologramez8_end(obj ,450 ,0 ,0 );
createhologramez8_end(obj ,450 ,-50 ,0 );
createhologramez8_end(obj ,450 ,50 ,0 );
createhologramez8_end(obj ,230 ,-50 ,0 );
createhologramez8_end(obj ,230 ,50 ,0 );
createhologramez8_end(obj ,150 ,50 ,0 );
createhologramez8_end(obj ,150 ,-50 ,0 );
createhologramez8_end(obj ,150 ,30 ,0 );
createhologramez8_end(obj ,190 ,0 ,0 );
		createhologramez8ex_end(obj ,400 ,0 ,0 );
		createhologramsparrowfactory_end(obj ,250 ,-20 ,-10 );
		createhologramsparrow_end(obj ,250 ,-20 ,100 );
		createhologramsparrow_end(obj ,280 ,-20 ,150 );
		createhologramsparrow_end(obj ,220 ,-20 ,100 );
		createhologramsparrow_end(obj ,240 ,20 ,100 );
		createhologramsparrow_end(obj ,200 ,-20 ,100 );
		createhologramt1_end(obj ,230 ,0 ,0 );
		}


}

function onKeyFrameFlag_VirtualRush(obj,flagIndex)
{
	local substate = obj.getSkillSubState();
	local isMyControlObject = obj.sq_IsMyControlObject();

	if(isMyControlObject)
	{
		if(flagIndex == 0)
		{
createhologramloop_front(obj ,250 ,0 ,0);
createhologramloop_bottom(obj ,250 ,0 ,0);
createhologramloop_back(obj ,250 ,0 ,0);
createhologramd1_loop(obj ,230 ,0 ,0 );
createhologramd1_loop(obj ,430 ,50 ,0 );
createhologramd1_loop(obj ,430 ,0 ,0 );
createhologramd1_loop(obj ,430 ,-50 ,0 );
createhologramd1_loop(obj ,350 ,50 ,0 );
createhologramd1_loop(obj ,350 ,0 ,0 );
createhologramd1_loop(obj ,350 ,-50 ,0 );
createhologramez8_loop(obj ,450 ,0 ,0 );
createhologramez8_loop(obj ,450 ,-50 ,0 );
createhologramez8_loop(obj ,450 ,50 ,0 );
createhologramez8_loop(obj ,230 ,0 ,0 );
createhologramez8_loop(obj ,230 ,-50 ,0 );
createhologramez8_loop(obj ,230 ,50 ,0 );
createhologramez8_loop(obj ,150 ,50 ,0 );
createhologramez8_loop(obj ,150 ,-50 ,0 );
createhologramez8_loop(obj ,150 ,30 ,0 );
createhologramez8_loop(obj ,190 ,0 ,0 );
createhologramez8ex_loop(obj ,400 ,0 ,0 );
createhologramsparrowfactory_loop(obj ,250 ,-20 ,-10 );
createhologramsparrow_loop(obj ,250 ,-20 ,100 );
createhologramsparrow_loop(obj ,280 ,-20 ,150 );
createhologramsparrow_loop(obj ,220 ,-20 ,100 );
createhologramsparrow_loop(obj ,240 ,20 ,100 );
createhologramsparrow_loop(obj ,200 ,-20 ,100 );
createhologramt1_loop(obj ,230 ,0 ,0 );
		return true;
		}
	}
}

function onEndCurrentAni_VirtualRush(obj)
{

	local substate = obj.getSkillSubState();

		if(substate == 0)
		{

			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_VIRTUAL_RUSH,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 1)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(STATE_VIRTUAL_RUSH,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 2)
		{
createhologramboom_bottom(obj ,250 ,0 ,0);
createhologramboom_front(obj ,250 ,0 ,0);
Creathologramboom(obj);
setVirtualRush(obj);
			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
		}

	return true;
}

function createhologramt1_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramt1end_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramt1_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramt1loop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramsparrow_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramsparrowend_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramsparrow_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramsparrowloop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}


function createhologramsparrowfactory_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramsparrowfactoryend_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CLOSEBACK);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramsparrowfactory_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramsparrowfactoryloop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_CLOSEBACK);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}


function createhologramez8ex_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8exend_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramez8ex_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8exloop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramez8ex_start(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8exstart_01.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramez8_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8end_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramez8_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8loop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramez8_start(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramez8start_01.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}


function createhologramd1_end(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramd1end_02.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramd1_loop(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramd1loop_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramd1_start(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologram/hologramd1start_01.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}


function createhologramboom_bottom(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramboombottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramboom_front(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramboomfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}


function createhologramend_back(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramendback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramend_bottom(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramendbottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramend_front(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramendfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramloop_back(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramloopback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramloop_bottom(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramloopbottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramloop_front(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramloopfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
    obj.getVar("effectObj").push_obj_vector( pooledObj );
}

function createhologramstart_front(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramstartfront_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramstart_bottom(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramstartbottom_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_BOTTOM);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function createhologramstart_back(obj ,disX ,disY ,disZ)
{
	local ani = sq_CreateAnimation("","character/gunner/effect/animation/virtualrush/hologramstartback_00.ani");
	local pooledObj = sq_CreatePooledObject(ani,true);
	local posX = sq_GetDistancePos(obj.getXPos(), obj.getDirection(), disX);
	pooledObj.setCurrentPos(posX,obj.getYPos() + disY,obj.getZPos() + disZ);
	pooledObj.setCurrentDirection(obj.getDirection());
	sq_AddObject(obj,pooledObj,2,false);
}

function Creathologramboom(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_VIRTUAL_RUSH , STATE_VIRTUAL_RUSH, 0, 0.63454);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/virtualrush/hologramboomfront_00.ani", "passiveobject/new_skill/new_gunner/attackinfo/virtualrushboom.atk",true,atk,100,250,0,0);		
}

function setVirtualRush(obj)
{

    local var = obj.getVar("effectObj");
    local objectsSize = var.get_obj_vector_size();

    for(local i=0;i<objectsSize;++i)
    {
        local effectObj = var.get_obj_vector(i);
        if (effectObj)
        {
            effectObj.setValid(false);
        }
    }

}