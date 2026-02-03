function checkExecutableSkill_highestecheverra(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_highestecheverra);

	if (isUse) {
		obj.sq_IsEnterSkillLastKeyUnits(SKILL_highestecheverra);
		obj.sq_AddSetStatePacket(STATE_highestecheverra , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_highestecheverra(obj)
{
	if (!obj) return false;
	local state = obj.sq_GetState();
	

	if (state == STATE_STAND)
		return true;
		
	if(state == STATE_ATTACK)
	{

	return true;
	}	
	
	
	return true;
}


function onSetState_highestecheverra(obj, state, datas, isResetTimer)
{	
	if(!obj) return;



obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_highestecheverraa_body);
	obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
			SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);



//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}




function onEndCurrentAni_highestecheverra(obj)
{

		obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, true);

}



function onKeyFrameFlag_highestecheverra(obj,flagIndex)
{
	if(!obj)
		return false;


	if (flagIndex == 900)
		{
//		local scene1_farback_00 = "character/mage/effect/animation/highestecheverra/laser/laser_body.ani";
//		image_CreateA(obj,scene1_farback_00,ENUM_DRAWLAYER_BOTTOM,0,-300,0,90,100,0,100,"noto5");//??????
		obj.sq_SetShake(obj,12,1000);//?_??
		local hit =obj.sq_GetIntData(SKILL_highestecheverra,1)
		obj.sq_StartWrite();
		obj.sq_WriteDword(5);	// id
		obj.sq_WriteDword(hit);	// hit
	obj.sq_SendCreatePassiveObjectPacket(24394, 0, 200,-150, 1);

		local Rotate = [-30,-20,-15,-35,-10,-30,-25];
		local laser_body = "character/mage/effect/animation/highestecheverra/laser/laser_body.ani";
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,30,-280,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???1
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,-30,-260,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???2
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,0,-275,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???3
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,15,-290,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???4
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,-15,-310,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???5
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,40,-350,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???6
		image_CreateA(obj,laser_body,ENUM_DRAWLAYER_NORMAL,30,-400,0,Rotate[sq_getRandom(0,6)],100,0,100,"noto5");//???7

//ANI_ROTATE(obj,"character/mage/effect/animation/highestecheverra/laser/laser_body.ani",ENUM_DRAWLAYER_NORMAL,10,-320,0,-40);


local highestecheverra_floorsik ="character/mage/effect/animation/highestecheverra/lasersik/bottom/highestecheverra_floorsik.ani";
			image_CreateA(obj,highestecheverra_floorsik,ENUM_DRAWLAYER_COVER,450,0,0,0,100,0,100,"noto5");//????
			image_CreateA(obj,highestecheverra_floorsik,ENUM_DRAWLAYER_COVER,300,0,0,0,100,0,100,"noto5");//????
			image_CreateA(obj,highestecheverra_floorsik,ENUM_DRAWLAYER_COVER,550,0,0,0,100,0,100,"noto5");//????
//ANI_ROTATE(obj,"character/mage/effect/animation/highestecheverra/laser/laser_body.ani",ENUM_DRAWLAYER_NORMAL,10,-320,0,-40);
//		local highestecheverra_lasersik = "character/mage/effect/animation/highestecheverra/lasersik/laser/highestecheverra_lasersik.ani";
//		image_CreateA(obj,highestecheverra_lasersik,ENUM_DRAWLAYER_NORMAL,70,0,0,0,100,0,100,"noto5");//??????
//	obj.getVar("id").clear_vector();
//	obj.getVar("id").push_vector(id);
		}
		if (flagIndex == 1000)
		{
		obj.sq_SetShake(obj,12,80);//?_??

		obj.sq_StartWrite();
		obj.sq_WriteDword(4);	// id
		obj.sq_WriteDword(0);	// hit
	obj.sq_SendCreatePassiveObjectPacket(24394, 0, 400,0, 1);
}
		return true;
}





function getScrollBasisPos_highestecheverra(obj)
{
	
	if(!obj) return;

	local substate = obj.getSkillSubState();//??????????????SUB????
	if (obj.isMyControlObject())//
	{
		local xPos = obj.getXPos();//?????????????x?????

if (obj.getDirection() == 0) 
			{
		obj.sq_SetCameraScrollPosition(xPos-350, obj.getYPos(), 0);//?????????????????????????????????????????é¡???????Ð²??????????????????????????????
			}
else
		{
		obj.sq_SetCameraScrollPosition(xPos+350, obj.getYPos(), 0);//?????????????????????????????????????????é¡???????Ð²??????????????????????????????
		}


		
		return true;
	}
	
	return false;
}



