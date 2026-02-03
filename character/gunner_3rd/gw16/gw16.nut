function checkExecutableSkill_GW16(obj)
{
	if (!obj)
		return false;

	
	local isUseSkill = obj.sq_IsUseSkill(SKILL_GW16);

	if (isUseSkill)
	{
		obj.sq_IntVectClear();
		obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(STATE_GW16, STATE_PRIORITY_IGNORE_FORCE, true);
		return true;
	}	

	return false;
}



function checkCommandEnable_GW16(obj)
{
	if (!obj)
		return false;

	return true;

}

function onEndState_GW16(obj, state)
{

}


function onSetState_GW16(obj, state, datas, isResetTimer)
{	
	if (!obj)
		return;


	local substate = obj.sq_GetVectorData(datas, 0);
	obj.setSkillSubState(substate);
	obj.sq_StopMove();
	local ani = null;
	local skilllevel = sq_GetSkillLevel(obj, SKILL_GW16);
	local isMyControlObject = obj.sq_IsMyControlObject();

if( isMyControlObject )
    {
		if(substate == 0)
		{
		ani = obj.getVar().GetAnimationMap("GW16_Ready", "character/gunner/animation/robogw16waldsteinnewready_body.ani"); 
		obj.setCurrentAnimation(ani);
		}else if(substate == 1)
		{
		ani = obj.getVar().GetAnimationMap("GW16_Start", "character/gunner/animation/robogw16waldsteinstart_body.ani"); 
		obj.setCurrentAnimation(ani);
		obj.getVar("Pos").clear_vector();
		obj.getVar("Pos").push_vector( obj.getXPos() );
		obj.getVar("Pos").push_vector( obj.getYPos() );	
		sq_flashScreen(obj,100,1000,200,200, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CONTACT);
		}else if(substate == 2)
		{
		ani = obj.getVar().GetAnimationMap("GW16_AttackA", "character/gunner/animation/robogw16waldsteinattacka_robotbody.ani"); 
		obj.setCurrentAnimation(ani);
		local delay = ani.getDelaySum(false);
		sq_flashScreen(obj,100,delay,300,255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_CONTACT);
	local objectManager = obj.getObjectManager();
	local xPos = objectManager.getFieldXPos(400, ENUM_DRAWLAYER_CONTACT);
	local yPos = objectManager.getFieldYPos(400, 0, ENUM_DRAWLAYER_CONTACT);
	obj.sq_SetCurrentPos(obj, xPos, yPos, 0);
		sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_CONTACT);
		}else if(substate == 3)
		{
		obj.sq_SetCurrentAnimation(CUSTOM_ANI_GW16);
		}
    }
}
function onKeyFrameFlag_GW16(obj,flagIndex)
{
	if(!obj)
		return false;
	local substate = obj.getSkillSubState();
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	local dir = sq_GetDirection(obj);
	local isMyControlObject = obj.sq_IsMyControlObject();
	local ani = obj.sq_GetCurrentAni();

if( isMyControlObject )
    {
		if(flagIndex == 0 )
		{
		sq_SetMyShake(obj,40,300);
		CreateGW16attack(obj);
		obj.sq_PlaySound("R_GN_WALDSTEIN_01");
		return true;
		}else if(flagIndex == 8 )
		{
		sq_SetMyShake(obj,3,400);
		return true;
		}else if(flagIndex == 17 )
		{
		local objectManager = obj.getObjectManager();
		
		if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
		{
			local xPos = objectManager.getFieldXPos(950, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Mechanic_Neo(obj, xPos, yPos)
		}
		if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
		{
			local xPos = objectManager.getFieldXPos(-100, ENUM_DRAWLAYER_COVER);
			local yPos = objectManager.getFieldYPos(0, 0, ENUM_DRAWLAYER_COVER);
			
			create_Gunner_Mechanic_Neo(obj, xPos, yPos)
		}
			//createUIAniWithIDPath(obj,64,"etc/ultimateskillani/gunner_mechanic_neo.ani");
		local delay = ani.getDelaySum(17,55);
		local atkCount = obj.sq_GetIntData(SKILL_GW16 , 1) ;
		obj.setTimeEvent(0,delay / atkCount,atkCount,true);
		obj.sq_PlaySound("R_GN_WALDSTEIN_02");
		return true;
		}else if(flagIndex == 20 )
		{
		sq_SetMyShake(obj,2,1000);
		return true;
		}else if(flagIndex == 55 )
		{
		obj.setTimeEvent(0,10 ,1,false);
		obj.sq_PlaySound("R_GN_WALDSTEIN_03");
		return true;
		}else if(flagIndex == 56 )
		{
		CreateFinishAttack(obj);
		sq_SetMyShake(obj,55,200);
		return true;
		}else if(flagIndex == 61 )
		{

		return true;
		}else if(flagIndex == 64 )
		{
		local delay = ani.getDelaySum(64,83);
		local atkCount = obj.sq_GetIntData(SKILL_GW16 , 3) ;
		obj.setTimeEvent(1,delay / atkCount,atkCount,true);
		return true;
		}else if(flagIndex == 65 )
		{
		return true;
		}else if(flagIndex == 83 )
		{
		obj.setTimeEvent(1,10 ,1,false);
		return true;
		}
    }
	return true;
}

function onTimeEvent_GW16(obj, timeEventIndex, timeEventCount)
{
    if (timeEventIndex == 0)
    {
		CreateEnergyFieldDamage(obj);
    }else if (timeEventIndex == 1)
    {
CreateFinishExplosion(obj);
    }else if (timeEventIndex == 2)
    {

    }

}

function onProc_GW16(obj)
{
	local pAni = obj.sq_GetCurrentAni();
	local frmIndex = obj.sq_GetCurrentFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);

	if(frmIndex >= 0 && frmIndex <= 16)
	{
	local size = 100;
	local sizeRate = size.tofloat()/100.0;
	pAni.setImageRateFromOriginal(sizeRate, sizeRate);
	pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		return true;
	}else if( frmIndex > 16 && frmIndex <= 55)
	{
	local delayT = pAni.getDelaySum(17 ,55);
	local size = sq_GetUniformVelocity(100, 80, currentT,delayT);
	local sizeRate = size.tofloat()/100.0;
	pAni.setImageRateFromOriginal(sizeRate, sizeRate);
	pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		return true;
	}else if(frmIndex > 60 && frmIndex <= 83)
	{
	local delayT = pAni.getDelaySum(61 ,83);
	local size = sq_GetUniformVelocity(100, 130, currentT,delayT);
	local sizeRate = size.tofloat()/100.0;
	pAni.setImageRateFromOriginal(sizeRate, sizeRate);
	pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		return true;
	}else if(frmIndex > 55 && frmIndex <= 60)
	{
	local delayT = pAni.getDelaySum(56 ,60);
	local size = sq_GetUniformVelocity(80, 110, currentT,delayT);
	local sizeRate = size.tofloat()/100.0;
	pAni.setImageRateFromOriginal(sizeRate, sizeRate);
	pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);
		return true;
	}
}

function onEndCurrentAni_GW16(obj)
{
	if(!obj)
		return;

	local substate = obj.getSkillSubState();
	local X = obj.getVar("Pos").get_vector(0);
	local Y = obj.getVar("Pos").get_vector(1);

		if(substate == 0)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(1);
			obj.sq_AddSetStatePacket(STATE_GW16,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 1)
		{
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(2);
			obj.sq_AddSetStatePacket(STATE_GW16,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 2)
		{
			sq_ChangeDrawLayer(obj, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, X, Y, 0);
			obj.sq_IntVectClear();
			obj.sq_IntVectPush(3);
			obj.sq_AddSetStatePacket(STATE_GW16,STATE_PRIORITY_IGNORE_FORCE, true);
		}else if(substate == 3)
		{
			obj.sq_AddSetStatePacket(STATE_STAND,STATE_PRIORITY_USER, false);
		}

			return true;
}


function CreateGW16attack(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_GW16 , STATE_GW16, 0, 0.52817);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/gw16/hitdummy1.ani", "passiveobject/new_skill/new_gunner/attackinfo/gw16hit1.atk",true,atk,100,0,0,0);		
}
function CreateEnergyFieldDamage(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_GW16 , STATE_GW16, 1, 0.52817);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/gw16/hitdummy2.ani", "passiveobject/new_skill/new_gunner/attackinfo/gw16hit2.atk",true,atk,100,0,0,0);		
}
function CreateFinishAttack(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_GW16 , STATE_GW16, 2, 0.52817);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/gw16/hitdummy3.ani", "passiveobject/new_skill/new_gunner/attackinfo/gw16hit3.atk",true,atk,100,0,0,0);		
}
function CreateFinishExplosion(obj)
{
	local atk = obj.sq_GetBonusRateWithPassive(SKILL_GW16 , STATE_GW16, 3, 0.52817);
	sq_createAttackObjectWithPath(obj, "passiveobject/new_skill/new_gunner/animation/gw16/hitdummy4.ani", "passiveobject/new_skill/new_gunner/attackinfo/gw16hit4.atk",true,atk,100,0,0,0);		
}
function create_Gunner_Mechanic_Neo(obj, xPos, yPos)
{
	local ani = sq_CreateAnimation("","passiveobject/new_skill/new_gunner/neo/gunner_mechanic_neo.ani");
	local pooledObj = sq_CreatePooledObject(ani, true);
	pooledObj = sq_SetEnumDrawLayer(pooledObj, ENUM_DRAWLAYER_COVER);
	local objectManager = obj.getObjectManager();
	pooledObj.setCurrentPos(xPos ,yPos, 0);
	if (sq_GetDirection(obj) == ENUM_DIRECTION_RIGHT)
	{	
		pooledObj.setCurrentDirection(ENUM_DIRECTION_RIGHT);
	}
	else if (sq_GetDirection(obj) == ENUM_DIRECTION_LEFT)
	{
		pooledObj.setCurrentDirection(ENUM_DIRECTION_LEFT);
	}
	sq_AddObject(obj, pooledObj, 0, false);
}