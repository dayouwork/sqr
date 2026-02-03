function onAfterSetState_Priest_Willdriver(obj, state, datas, isResetTimer) {
    if (!obj) return;
    
        local appendage = CNSquirrelAppendage.sq_AppendAppendage(obj, obj, 13, true, "character/priest/appendage/ap_willdriver.nut", true);
        appendage.getVar("info").clear_vector();
        appendage.getVar("info").push_vector(obj.sq_GetLevelData(13, 5, sq_GetSkillLevel(obj, 13)));
}

function onEnterFrame_AtomicSmash(CQwH9TFO6SdM4LhLu, CQoNqaH6lozEcS)
{
if(!CQwH9TFO6SdM4LhLu || !CQwH9TFO6SdM4LhLu.isMyControlObject() || sq_GetSkillLevel(CQwH9TFO6SdM4LhLu, 226)<1) return;
if(CQoNqaH6lozEcS == 15)
{
local CQ2G3XuIpMKeklofip = "character/new_priest/appendage/ap_buff_chakraofcalmness.nut";
local CQmEp9cwdbUvYMo = "character/new_priest/appendage/ap_buff_chakraofpassion.nut";
local CQJw2b6TeuNhTrihP = CQwH9TFO6SdM4LhLu.sq_GetLevelData(226, 0, sq_GetSkillLevel(CQwH9TFO6SdM4LhLu, 226))/100.0;
if(CNSquirrelAppendage.sq_IsAppendAppendage(CQwH9TFO6SdM4LhLu, CQ2G3XuIpMKeklofip))
{
			local ani = CQwH9TFO6SdM4LhLu.getCurrentAnimation();
			local delay = ani.getDelaySum(false);
			CQwH9TFO6SdM4LhLu.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local ndelay = ani.getDelaySum(false);
			local speed = delay.tofloat() / ndelay.tofloat();
			locakonhit(CQwH9TFO6SdM4LhLu, "character/priest/effect/animation/chakraofgod/light/atomicsmash_effectfinalc.ani", 0, 0, 0, 0, 100, 0, 1, speed, 0);
}
else if(CNSquirrelAppendage.sq_IsAppendAppendage(CQwH9TFO6SdM4LhLu, CQmEp9cwdbUvYMo))
{
			local aani = CQwH9TFO6SdM4LhLu.getCurrentAnimation();
			local adelay = aani.getDelaySum(false);
			CQwH9TFO6SdM4LhLu.sq_SetStaticSpeedInfo(SPEED_TYPE_ATTACK_SPEED, SPEED_TYPE_ATTACK_SPEED,
				SPEED_VALUE_DEFAULT, SPEED_VALUE_DEFAULT, 1.0, 1.0);
			local andelay = aani.getDelaySum(false);
			local aspeed = adelay.tofloat() / andelay.tofloat();
			locakonhit(CQwH9TFO6SdM4LhLu, "character/priest/effect/animation/chakraofgod/fire/atomicsmash_effectfinalc.ani", 0, 0, 0, 0, 100, 0, 1, aspeed, 0);
}
}
}


function onSetState_BlueDragon(CQ7ItHqiXIYt91W, CQrW94gRm5Xn4WWwy, CQCvtzBNDTQTdj, CQcg9tWSzE285SsY)
{
 if (!CQ7ItHqiXIYt91W || sq_GetSkillLevel(CQ7ItHqiXIYt91W, 169)<1) return;
 CQ7ItHqiXIYt91W.sq_SetStaticSpeedInfo(2, 2, 1000, 1000, 1.0, 10.0); 
}

function onEndCurrentAni_priest_buff(iAnfghuKaFIXQ_yC)
{
 if(!iAnfghuKaFIXQ_yC) return;
 if(!iAnfghuKaFIXQ_yC.sq_IsMyControlObject()) return;
 local pjhdk2lzeA7Q5eMeO = iAnfghuKaFIXQ_yC.getBuffSkillIndex(); 
 switch(pjhdk2lzeA7Q5eMeO)
 {
 case 47: 
 case 48: 
 sq_BinaryStartWrite();
 sq_BinaryWriteWord(1);
 sq_SendChangeSkillEffectPacket(iAnfghuKaFIXQ_yC, pjhdk2lzeA7Q5eMeO); 
 break;
 }
} 


function onAfterSetState_Priest_Throw(obj, state, datas, isResetTimer)
{
	local skillIndex = obj.getThrowIndex();
	switch(skillIndex)
	{
	case 112:
		if(obj.getThrowState() == 1)
			SetState_DivineFlash(obj, state, datas, isResetTimer)
		break;
	case 45:
		if(obj.getThrowState() == 1)
			SetState_DivineFlash(obj, state, datas, isResetTimer)
		break;
	}
}
