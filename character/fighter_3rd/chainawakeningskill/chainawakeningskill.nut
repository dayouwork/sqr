function checkExecutableSkill_chainawakeningskill(obj)  
{
	if (!obj) return false;
	local isUse = obj.sq_IsUseSkill(SKILL_chainawakeningskill);

	if (isUse) {
//	dofile("test23.nut");
	local posX = obj.getXPos();
	local posY = obj.getYPos();
	local posZ = obj.getZPos();
	obj.getVar("state").clear_vector();
	obj.getVar("state").push_vector(0);
	sq_flashScreen(obj, 0, 6000, 500, 255, sq_RGB(0,0,0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);

		obj.sq_AddSetStatePacket(STATE_chainawakeningskill , STATE_PRIORITY_USER, false);
		return true;
	}

	return false;
}



function checkCommandEnable_chainawakeningskill(obj)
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


function onSetState_chainawakeningskill(obj, state, datas, isResetTimer)
{	
	if(!obj) return;

local state = obj.getVar("state").get_vector(0);

	if(state == 0)
	{

obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillready_body);

}
	if(state == 1)
	{
obj.setObjectHeight(1000);//????
obj.sq_StopMove();
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillstartbody_body);
			local objectManager = obj.getObjectManager();
			local xPos = objectManager.getFieldXPos(380, ENUM_DRAWLAYER_NORMAL);
			local yPos = objectManager.getFieldYPos(360, 0, ENUM_DRAWLAYER_NORMAL);
			obj.sq_SetCurrentPos(obj, xPos, yPos, 0);

}
	if(state == 2)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillattack01body_body);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_chainawakeningskillfirst);
	local damage = obj.sq_GetBonusRateWithPassive(SKILL_chainawakeningskill , STATE_chainawakeningskill, 1, 1.0);
	obj.sq_SetCurrentAttackBonusRate(damage);


}


	if(state == 3)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillattack02body_body);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_chainawakeningskillfinish);
	local damage = obj.sq_GetBonusRateWithPassive(SKILL_chainawakeningskill , STATE_chainawakeningskill, 2, 1.0);
	obj.sq_SetCurrentAttackBonusRate(damage);
}

	if(state == 4)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillattack03body_body);
	obj.sq_SetCurrentAttackInfo(CUSTOM_ATTACK_chainawakeningskillsecond);
	local damage = obj.sq_GetBonusRateWithPassive(SKILL_chainawakeningskill , STATE_chainawakeningskill, 3, 1.0);
	obj.sq_SetCurrentAttackBonusRate(damage);
}
	if(state == 5)
	{
	obj.sq_SetCurrentAnimation(CUSTOM_ANI_chainawakeningskillend_body);

}
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);

}






function onEndCurrentAni_chainawakeningskill(obj)
{



	local state = obj.getVar("state").get_vector(0);
	if(state == 0){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(1);
		obj.sq_AddSetStatePacket(STATE_chainawakeningskill, STATE_PRIORITY_IGNORE_FORCE, true);
	}

	if(state == 1){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(2);
		obj.sq_AddSetStatePacket(STATE_chainawakeningskill, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 2){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(3);
		obj.sq_AddSetStatePacket(STATE_chainawakeningskill, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 3){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(4);
		obj.sq_AddSetStatePacket(STATE_chainawakeningskill, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 4){
		obj.getVar("state").clear_vector();
		obj.getVar("state").push_vector(5);
		obj.sq_AddSetStatePacket(STATE_chainawakeningskill, STATE_PRIORITY_IGNORE_FORCE, true);
	}
	if(state == 5){
 obj.setObjectHeight( -1);//??????
	obj.sq_AddSetStatePacket(STATE_STAND, STATE_PRIORITY_USER, false);
//		obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
	}


}



function onKeyFrameFlag_chainawakeningskill(obj,flagIndex)
{
	if(!obj)
		return false;
local state = obj.getVar("state").get_vector(0);

			local Ex = 150;
//			local Rotate = [-100,-90,-80,-70,-60,-50,-40,-30,-20,-10,0,10,20,30,40,50,60,70,80,90,100];
			if (obj.getDirection() == 0) 
			{
				Ex = 150;
			}

	if(state == 1){

	if (flagIndex == 0)
		{
				obj.sq_SendCreatePassiveObjectPacket(243161, 0, 120, 1, 0);
		obj.sq_SetShake(obj,12,1000);//???????
//		local hit =obj.sq_GetIntData(SKILL_doublelightningdragon,0)
		obj.sq_StartWrite();
		obj.sq_WriteDword(25);	// id
		obj.sq_WriteDword(0);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394, 0, 0, 0, 0);
//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillstartbottom_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//��̪���





	
}
}
	if(state == 2){

	if (flagIndex == 0)
		{
				obj.sq_SendCreatePassiveObjectPacket(99131, 0, 120, 1, 0);
		obj.sq_SetShake(obj,12,1000);//???????


	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack01front.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//?̪
//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack01background_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//����

}
	if (flagIndex == 7)
		{
//				obj.sq_SendCreatePassiveObjectPacket(99131, 0, 120, 1, 0);
//		obj.sq_SetShake(obj,12,1000);//???????


//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack01front.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//?̪
	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack01background_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//����

}

}

	if(state == 3){

	if (flagIndex == 0)
		{

//				obj.sq_SendCreatePassiveObjectPacket(99131, 0, 120, 1, 0);
		obj.sq_SetShake(obj,12,1000);//???????

	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack02background_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//ޫ�

	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack02body_front.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_COVER,0,0,0,0,100,0,100,"3rd");//ޫ�


	}
		if (flagIndex == 9)
		{

//				obj.sq_SendCreatePassiveObjectPacket(99131, 0, 120, 1, 0);
	local doublelightningdragonsin3back_00 = "etc/ultimateskillani/fighter_striker_neo.ani";
		image_Create(obj,doublelightningdragonsin3back_00,ENUM_DRAWLAYER_COVER,-460,-380,0,0,100,0,100,"3rd");//߲?ء��


	}
}



	if(state == 4){

	if (flagIndex == 0)
		{
//				obj.sq_SendCreatePassiveObjectPacket(24201, 0, 120, 1, 0);
		obj.sq_SetShake(obj,12,1000);//???????

	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack03background_00.ani";
	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//����
//	local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/fighter/animation/chainawakeningskill/chainawakeningskillattack03effectnew_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_BOTTOM,0,0,0,0,100,0,100,"3rd");//����







	}
	if (flagIndex == 5)
		{


				obj.sq_SendCreatePassiveObjectPacket(99129, 0, 120, 1, 0);



	}



	if (flagIndex == 10)
		{

		obj.sq_SetShake(obj,12,1000);//???????


//	local jackohalloweenappear_jackohalloween_02 = "character/fighter/effect/animation/chainawakeningskill/chainawakeningskillattack03effect_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_NORMAL,Ex,-60,0,0,100,0,100,"3rd");//����

		local hit =obj.sq_GetIntData(SKILL_chainawakeningskill,1)
		obj.sq_StartWrite();
		obj.sq_WriteDword(26);	// id
		obj.sq_WriteDword(hit);	// hit
		obj.sq_SendCreatePassiveObjectPacket(24394,0,Ex,-20 ,70);
//	local jackohalloweenappear_jackohalloween_02 = "passiveobject/character/fighter/animation/chainawakeningskill/chainawakeningskillattack03effectnew_00.ani";
//	image_Create(obj,jackohalloweenappear_jackohalloween_02,ENUM_DRAWLAYER_NORMAL,Ex,-60,0,0,100,0,100,"3rd");//����

	}
}


return true;
}





//ENUM_DRAWLAYER_BOTTOM=??
//ENUM_DRAWLAYER_COVER=????
//ENUM_DRAWLAYER_NORMAL????

