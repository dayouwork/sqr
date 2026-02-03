
//38   40    0

//38    40    1

//38   127


/*function checkExecutableSkill_ExcelStrike(obj)  
{
	if (!obj) return false;

	local isUseSkill = obj.sq_IsUseSkill(47);
	if (isUseSkill) {

        obj.sq_IntVectClear();
        obj.sq_IntVectPush(40);
        obj.sq_IntVectPush(0);
		obj.sq_AddSetStatePacket(38, STATE_PRIORITY_USER, true);
		return true;
	}
	return false;
}

function checkCommandEnable_ExcelStrike(obj)
{

	return true;
}*/

//the last substate of the excelstrike is 84  intead of 86 if the enemy is grabble

function onAfterSetState_thief_excelstrike(obj, state, datas, isResetTimer)
{
	if(!obj) return;

	local subState = obj.sq_GetVectorData(datas, 0);
	obj.getVar("subState").clear_vector();
	obj.getVar("subState").push_vector(subState);
}

function onProcCon_thief_excelstrike(obj)
{
	if(!obj) return;

	local subState = obj.getVar("subState").get_vector(0);
	local hitEndCount = obj.getVar("hitEndCount").getInt(0);
	local direction=obj.getDirection();
	local charX=sq_GetXPos(obj);
	local currentAni = sq_GetCurrentAnimation(obj);
	local aniFrameIndex = sq_GetAnimationFrameIndex(currentAni);
	local frameNum = sq_GetAniFrameNumber(currentAni, 0);

	switch(subState)
	{
		case 86: //the enemy is not grabable
			if(obj.isMyControlObject() && hitEndCount > 0 && aniFrameIndex>=frameNum-1-3)
			{
					local charX_hitend=300;
					charX_hitend= direction==ENUM_DIRECTION_LEFT ? charX-charX_hitend : charX+charX_hitend;
					
					obj.sq_IntVectClear();
					obj.sq_IntVectPush(0);
					obj.sq_IntVectPush(1-direction);
					obj.sq_IntVectPush(charX_hitend);
					obj.sq_IntVectPush(sq_GetZPos(obj));
					obj.sq_AddSetStatePacket(STATE_EXCELSTRIKEHITEND, STATE_PRIORITY_IGNORE_FORCE, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
		case 84://the enemy is grabable
			local charZ_hitend=200;
			if(obj.isMyControlObject() && hitEndCount > 0 && aniFrameIndex>=frameNum-1-3)
			{
					local charX_hitend=200;
					charX_hitend= direction==ENUM_DIRECTION_LEFT ? charX-charX_hitend : charX+charX_hitend;

					obj.sq_IntVectClear();
					obj.sq_IntVectPush(1);
					obj.sq_IntVectPush(1-direction);
					obj.sq_IntVectPush(charX_hitend);
					obj.sq_IntVectPush(charZ_hitend);
					obj.sq_AddSetStatePacket(STATE_EXCELSTRIKEHITEND, STATE_PRIORITY_IGNORE_FORCE, true);
					obj.sq_PlaySound("R_TF_HITEND");
			}
		break;
	}
}


function onAttack_thief_excelstrike(obj, damager, boundingBox, isStuck){
	if(!obj || !damager) return;

	local subState = obj.getVar("subState").get_vector(0);
	
	switch(subState)
	{
		case 84://the enemy is grabable
			local apPath = "character/thief/1_rogue/excelstrike/ap_excelstrike.nut";
			if (!CNSquirrelAppendage.sq_IsAppendAppendage(damager, apPath)){
				local appendage = CNSquirrelAppendage.sq_AppendAppendage(damager, obj, -1, false, apPath, true);
			}
		break;
	}
}