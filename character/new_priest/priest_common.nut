

 
function setEnableCancelSkill_Priest(ijtKjnkMKrHqFeMzl50, UTB1q4KjFhI)
{
 if(!ijtKjnkMKrHqFeMzl50)
 return false;
 if(!ijtKjnkMKrHqFeMzl50.isMyControlObject())
 return false;
 if(!UTB1q4KjFhI)
 return true;
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(237, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(238, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(239, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(240, UTB1q4KjFhI); 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(ijtKjnkMKrHqFeMzl50, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut") 
 || CNSquirrelAppendage.sq_IsAppendAppendage(ijtKjnkMKrHqFeMzl50, "character/new_priest/appendage/ap_buff_chakraofpassion.nut")) 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(241, UTB1q4KjFhI); 
 if(!ijtKjnkMKrHqFeMzl50.isCarryWeapon()) 
 {
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(242, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(243, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(244, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(245, UTB1q4KjFhI); 
 }
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(246, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(247, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(248, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(249, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(250, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(251, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(132, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(135, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(136, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(137, UTB1q4KjFhI); 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(138, UTB1q4KjFhI); 
 if(!CNSquirrelAppendage.sq_IsAppendAppendage(ijtKjnkMKrHqFeMzl50, "character/new_priest/metamorphosis/ap_metamorphosis.nut")) 
 ijtKjnkMKrHqFeMzl50.setSkillCommandEnable(139, UTB1q4KjFhI); 
 return true;
} 



function onChangeSkillEffect_Priest111(JGCoYm9kBpj6HI20BzjOiDE, RnpNlmREedtzIm, EhEMp1Rqdn7yJuwT3wTP7y)
{
 if(!JGCoYm9kBpj6HI20BzjOiDE) return;
 switch(RnpNlmREedtzIm)
 {
 case 250: 
 local _gUGXlzQafRL = EhEMp1Rqdn7yJuwT3wTP7y.readWord(); 
 switch(_gUGXlzQafRL)
 {
 case 1:
 onAppendAppendage_priest_jupiter(JGCoYm9kBpj6HI20BzjOiDE); 
 break;
 }
 break;
 case 47: 
 local _gUGXlzQafRL = EhEMp1Rqdn7yJuwT3wTP7y.readWord(); 
 switch(_gUGXlzQafRL)
 {
 case 1: 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut")) 
 CNSquirrelAppendage.sq_RemoveAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut"); 
 else if(CNSquirrelAppendage.sq_IsAppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofpassion.nut")) 
 CNSquirrelAppendage.sq_RemoveAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofpassion.nut"); 
 local h2JPoeRQTtPI = JGCoYm9kBpj6HI20BzjOiDE.sq_GetLevelData(RnpNlmREedtzIm, 0, sq_GetSkillLevel(JGCoYm9kBpj6HI20BzjOiDE, RnpNlmREedtzIm)); 
 local MGLrgZMuLhFPpFY4LlZAooi = CNSquirrelAppendage.sq_AppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, JGCoYm9kBpj6HI20BzjOiDE, RnpNlmREedtzIm, true, "character/new_priest/appendage/ap_buff_chakraofpassion.nut", false); 
 MGLrgZMuLhFPpFY4LlZAooi.sq_SetValidTime(h2JPoeRQTtPI); 
 CNSquirrelAppendage.sq_Append(MGLrgZMuLhFPpFY4LlZAooi, JGCoYm9kBpj6HI20BzjOiDE, JGCoYm9kBpj6HI20BzjOiDE, false);
 break;
 }
 break;
 case 48: 
 local _gUGXlzQafRL = EhEMp1Rqdn7yJuwT3wTP7y.readWord(); 
 switch(_gUGXlzQafRL)
 {
 case 1: 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofpassion.nut")) 
 CNSquirrelAppendage.sq_RemoveAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofpassion.nut"); 
 else if(CNSquirrelAppendage.sq_IsAppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut")) 
 CNSquirrelAppendage.sq_RemoveAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut"); 
 local h2JPoeRQTtPI = JGCoYm9kBpj6HI20BzjOiDE.sq_GetLevelData(RnpNlmREedtzIm, 0, sq_GetSkillLevel(JGCoYm9kBpj6HI20BzjOiDE, RnpNlmREedtzIm)); 
 local MGLrgZMuLhFPpFY4LlZAooi = CNSquirrelAppendage.sq_AppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, JGCoYm9kBpj6HI20BzjOiDE, RnpNlmREedtzIm, true, "character/new_priest/appendage/ap_buff_chakraofcalmness.nut", false); 
 MGLrgZMuLhFPpFY4LlZAooi.sq_SetValidTime(h2JPoeRQTtPI); 
 CNSquirrelAppendage.sq_Append(MGLrgZMuLhFPpFY4LlZAooi, JGCoYm9kBpj6HI20BzjOiDE, JGCoYm9kBpj6HI20BzjOiDE, false);
 break;
 }
 break;
 case 139: 
 local _gUGXlzQafRL = EhEMp1Rqdn7yJuwT3wTP7y.readWord(); 
 switch(_gUGXlzQafRL)
 {
 case 1: 
 addAppendAppendage_priest_metamorphosis(JGCoYm9kBpj6HI20BzjOiDE); 
 break;
 case 2: 
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/metamorphosis/ap_metamorphosis.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(JGCoYm9kBpj6HI20BzjOiDE, "character/new_priest/metamorphosis/ap_metamorphosis.nut");
 break;
 }
 break;
 }
} 



function getAttackCancelStartFrameSize_Priest(obj)
{
	local FrameSize = obj.sq_GetAttackCancelStartFrameSize();
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
		FrameSize = 2;
	else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		FrameSize = 2;
	return FrameSize;
} ;

function getAttackCancelStartFrame_Priest(obj, Index)
{
	if(!obj) return null;
	local CancelFrame = 0;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut")
		|| CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
	{
		switch(Index)
		{
		case 0:
			CancelFrame = 7;
			break;
		case 1:
			CancelFrame = 5;
			break;
		}
	}
	else
		CancelFrame = obj.sq_GetAttackCancelStartFrame(Index);
	return CancelFrame;
} ;

function getAttackAni_Priest(obj, index)
{
	if(!obj) return null;
	local AttackAni = obj.sq_GetAttackAni(index);
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
		AttackAni = obj.sq_GetCustomAni(189 + index);
	else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		AttackAni = obj.sq_GetCustomAni(256 + index);

	return AttackAni;
}

function getJumpAttackAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 192);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 255);
		else
			Ani = obj.sq_GetJumpAttackAni();
	}
	return Ani;
} ;

function getJumpAttackInfo_Priest(obj)
{
	if(!obj) return null;
	local AttackInfo = obj.sq_GetJumpAttackInfo();
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut")
		|| CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		AttackInfo = sq_GetCustomAttackInfo(obj, 118);
	return AttackInfo;
} ;

function getDashAttackInfo_Priest(obj)
{
	if(!obj) return null;
	local AttackInfo = obj.sq_GetDashAttackInfo();
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut")
		|| CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		AttackInfo = sq_GetCustomAttackInfo(obj, 119);
	return AttackInfo;
} ;

function getDashAttackAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 193);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 286);
		else
			Ani = obj.sq_GetDashAttackAni();
	}
	return Ani;
} ;


function getStayAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 169);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 262);
		else
			Ani = obj.sq_GetStayAni();
	}
	return Ani;
} ;

function getMoveAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 170);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 263);
		else
			Ani = obj.sq_GetMoveAni();
	}
	return Ani;
} ;

function getSitAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 171);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 264);
		else
			Ani = obj.sq_GetSitAni();
	}
	return Ani;
} ;

function getDamageAni_Priest(obj, Index)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		switch(Index)
		{
		case 0:
			Ani = sq_GetCustomAni(obj, 172);
			break;
		case 1:
			Ani = sq_GetCustomAni(obj, 173);
			break;
		}
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 265 + Index);
		else
			Ani = obj.sq_GetDamageAni(Index);
	}
	return Ani;
} ;

function getDownAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 174);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 267);
		else
			Ani = obj.sq_GetDownAni();
	}
	return Ani;
} ;

function getOverturnAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 175);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 268);
		else
			Ani = obj.sq_GetOverturnAni();
	}
	return Ani;
} ;

function getJumpAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 176);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 269);
		else
			Ani = obj.sq_GetJumpAni();
	}
	return Ani;
} ;

function getRestAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 177);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 270);
		else
			Ani = obj.sq_GetRestAni();
	}
	return Ani;
} ;

function getThrowChargeAni_Priest(obj, Index)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		switch(Index)
		{
		case 0:
			Ani = sq_GetCustomAni(obj, 178);
			break;
		case 1:
			Ani = sq_GetCustomAni(obj, 179);
			break;
		case 2:
			Ani = sq_GetCustomAni(obj, 180);
			break;
		case 3:
			Ani = sq_GetCustomAni(obj, 181);
			break;
		}
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		{
			switch(Index)
			{
			case 0:
				Ani = sq_GetCustomAni(obj, 271);
				break;
			case 1:
				Ani = sq_GetCustomAni(obj, 272);
				break;
			case 2:
				Ani = sq_GetCustomAni(obj, 273);
				break;
			case 3:
				Ani = sq_GetCustomAni(obj, 274);
				break;
			}
		}
		else
			Ani = obj.sq_GetThrowChargeAni(Index);
	}
	return Ani;
} ;

function getThrowShootAni_Priest(obj, Index)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		switch(Index)
		{
		case 0:
			Ani = sq_GetCustomAni(obj, 182);
			break;
		case 1:
			Ani = sq_GetCustomAni(obj, 183);
			break;
		case 2:
			Ani = sq_GetCustomAni(obj, 184);
			break;
		case 3:
			Ani = sq_GetCustomAni(obj, 185);
			break;
		}
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
		{
			switch(Index)
			{
			case 0:
				Ani = sq_GetCustomAni(obj, 275);
				break;
			case 1:
				Ani = sq_GetCustomAni(obj, 276);
				break;
			case 2:
				Ani = sq_GetCustomAni(obj, 277);
				break;
			case 3:
				Ani = sq_GetCustomAni(obj, 278);
				break;
			}
		}
		else
			Ani = obj.sq_GetThrowShootAni(Index);
	}
	return Ani;
} ;

function getDashAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 186);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 279);
		else
			Ani = obj.sq_GetDashAni();
	}
	return Ani;
} ;

function getGetItemAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 187);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 280);
		else
			Ani = obj.sq_GetGetItemAni();
	}
	return Ani;
} ;

function getBuffAni_Priest(obj)
{
	if(!obj) return null;
	local Ani = null;
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut") == true)
	{
		Ani = sq_GetCustomAni(obj, 188);
	}
	else
	{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
			Ani = sq_GetCustomAni(obj, 281);
		else
			Ani = obj.sq_GetBuffAni();
	}
	return Ani;
} ;


function priest_SetState_2ndPass3Priest(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 226)<1) return;
	local subState = obj.sq_GetVectorData(datas, 0);
	if(state == 48 && subState==1)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/galesmash_smashg.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/galesmash_smashg.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 23 && subState==1)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/giantswing_weaponloopi.ani", 0, 0, 0, 0, 100, 1, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/giantswing_weaponloopi.ani", 0, 0, 0, 0, 100, 1, 1, speed, 0);
			}
		}
	}
	else if(state == 24 && subState==0)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/repeatedsmash_swingrepeat.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/repeatedsmash_swingrepeat.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 8 && subState==0)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/exorcistattack1_attack.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/exorcistattack1_attack.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 8 && subState==1)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/exorcistattack2_attack2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/exorcistattack2_attack2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 58)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/groundcrashsmash_smashf1.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/groundcrashsmash_smashf1.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 49)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/atomicsmash_effecth2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/atomicsmash_effecth2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 35 && subState==2)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/giantswing_homerun.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/giantswing_homerun.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
	else if(state == 38 && subState==3)
	{
		local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
		local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
		
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
		{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/throwweapon_chargethrowh2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
		}
		else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
		{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/throwweapon_chargethrowh2.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
		}
	}
	else if(state == 23 && subState==2)
	{
		if(obj.isMyControlObject())
		{
			local chakraofcalmness = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
			local chakraofpassion = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
			
			if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofcalmness))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/light/giantswing_weaponfinali.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
			else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, chakraofpassion))
			{
			local ani = obj.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			obj.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(obj, "character/priest/effect/animation/chakraofgod/fire/giantswing_weaponfinali.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
			}
		}
	}
}



function setState_Priest(obj, state, datas, isResetTimer)
{
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas); 
	priest_SetState_2ndPass3Priest(obj, state, datas);//
	useRangeBuff_setState(obj, state, datas);//buff
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//
	return;
}

function Apocalypse(obj)//
{
	if(!obj) return;
	local skill = sq_GetSkill(obj, 222);
	if(!skill.isSealFunction())
	{
		local skillLevel = sq_GetSkillLevel(obj, 222);
		if(skillLevel<=0) return;
		local x = obj.getXPos();
		local y = obj.getYPos();
		local num = obj.getMyPassiveObjectCount(24029);
		for(local i=0;i<num;++i)
		{
			local object = obj.getMyPassiveObject(24029, i);
			if(!object) continue;
			local z = object.getZPos();
			object.setCurrentPos(x, y, z);
				object.setMapFollowType(1);
				object.setMapFollowParent(obj);
		}
	}
}

function thunderbolttalisman(obj)
{
	if(!obj) return;
	local skill = sq_GetSkill(obj, 226);
	if(!skill.isSealFunction())
	{
		local skillLevel = sq_GetSkillLevel(obj, 226);
		if(skillLevel<=0) return;
		local x = obj.getXPos();
		local y = obj.getYPos();
		local num = obj.getMyPassiveObjectCount(24011);
		for(local i=0;i<num;++i)
		{
			local object = obj.getMyPassiveObject(24011, i);
			if(!object) continue;
			local z = object.getZPos();
			object.setCurrentPos(x, y, z);
				object.setMapFollowType(1);
				object.setMapFollowParent(obj);
		}
	}
}

function oppressiontalisman(obj)
{
	if(!obj) return;
	local skill = sq_GetSkill(obj, 226);
	if(!skill.isSealFunction())
	{
		local skillLevel = sq_GetSkillLevel(obj, 226);
		if(skillLevel<=0) return;
		local x = obj.getXPos();
		local y = obj.getYPos();
		local num = obj.getMyPassiveObjectCount(24010);
		for(local i=0;i<num;++i)
		{
			local object = obj.getMyPassiveObject(24010, i);
			if(!object) continue;
			local z = object.getZPos();
			object.setCurrentPos(x, y, z);
				object.setMapFollowType(1);
				object.setMapFollowParent(obj);
		}
	}
}

function procSkill_Priest(obj) {
    if (!obj) return;
    
    if (sq_getGrowType(obj) == 1)
        balanceDefenceInfo(obj);

	if(sq_GetSkillLevel(obj, 253) > 0)
	{
		obj.setSkillCommandEnable(45 , false);
		obj.setSkillCommandEnable(21 , false);
		obj.setSkillCommandEnable(25 , false);
	}
    procSkill_Priest_qumo1(obj); //
    procSkill_Priest_qumo2(obj); //
    procSkill_Priest_qumo3(obj); //
}

function procSkill_Priest_qumo1(obj)
{
	if (sq_getGrowType(obj) == 3) 	//
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_CHAKRAOFGOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(26060);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(26060, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ani als ani
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_Priest_qumo2(obj)
{
	if (sq_getGrowType(obj) == 3) 	//
	{
		local skillLevel = sq_GetSkillLevel(obj, SKILL_CHAKRAOFGOD);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(26061);
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(26061, i);
				if(!object) continue;
				local sizeRate = 100+100;
				sizeRate = sizeRate.tofloat()/100.0;
				local pAni = object.getCurrentAnimation();//ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ani als ani
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}

function procSkill_Priest_qumo3(obj)
{
	if (sq_getGrowType(obj) == 3) 	//
	{
		local skillLevel = sq_GetSkillLevel(obj, 50);
		if(skillLevel > 0)
		{
		       local count = obj.getMyPassiveObjectCount(24014);//OBJ
			for(local i=0;i<count;++i)
			{
				local object = obj.getMyPassiveObject(24014, i);
				if(!object) continue;
			local fanwei = obj.sq_GetIntData(50, 5);
			local sizeRate = fanwei;//sizerate??fanwei
				sizeRate = sizeRate.tofloat()/100.0;//
				local pAni = object.getCurrentAnimation();//ani
			//[basic motion]ani
				pAni.setImageRateFromOriginal(sizeRate, sizeRate);
				pAni.setAutoLayerWorkAnimationAddSizeRate(sizeRate);//ani als ani
			//
				if(!object.getVar("isSetCharacterStand").getBool(0))
				{
					object.getVar("isSetCharacterStand").setBool(0,true);
					sq_SetAttackBoundingBoxSizeRate(pAni, sizeRate, sizeRate, sizeRate);
				}
			}
		}
	}
}




