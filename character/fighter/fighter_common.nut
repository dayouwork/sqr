
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C


 
function setEnableCancelSkill_Fighter(Eu2sIHKskIpQpfSgd, a2RdJFMnQsYHvMbnHt)
{
 if(!Eu2sIHKskIpQpfSgd)
 return false;
 
 if(!Eu2sIHKskIpQpfSgd.isMyControlObject())
 return false;
 if(!a2RdJFMnQsYHvMbnHt)
 return true;
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(225, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(226, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(227, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(228, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(229, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(230, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(231, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(232, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(233, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(234, a2RdJFMnQsYHvMbnHt); 
 if (CNSquirrelAppendage.sq_IsAppendAppendage(Eu2sIHKskIpQpfSgd, "character/fighter/poisonsnake/ap_poisonsnake.nut") == false)
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(235, a2RdJFMnQsYHvMbnHt); 
 if (CNSquirrelAppendage.sq_IsAppendAppendage(Eu2sIHKskIpQpfSgd, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(236, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(237, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(238, a2RdJFMnQsYHvMbnHt); 
 Eu2sIHKskIpQpfSgd.setSkillCommandEnable(239, a2RdJFMnQsYHvMbnHt); 
 return true;
} 



function onChangeSkillEffect_Fighter111(FEiaZWB1pfOemFzlGreiKJx, ZK_zWOKX5ecWfHRV6w3kcf, pPPxeed4C7jz1WxjQ)
{
 if(!FEiaZWB1pfOemFzlGreiKJx) return;
 switch(ZK_zWOKX5ecWfHRV6w3kcf)
 {
 case 235: 
 local J7diZ5_WiqUD3dzsG = pPPxeed4C7jz1WxjQ.readWord(); 
 switch(J7diZ5_WiqUD3dzsG)
 {
 case 1:
 onAppendApEff_qq506807329_fighter_poisonsnake(FEiaZWB1pfOemFzlGreiKJx); 
 break;
 }
 break;
 }
} 

function getAttackCancelStartFrameSize_Fighter(FEiaZWB1pfOemFzlGreiKJx)
{
 local ZK_zWOKX5ecWfHRV6w3kcf = FEiaZWB1pfOemFzlGreiKJx.sq_GetAttackCancelStartFrameSize();
 if(CNSquirrelAppendage.sq_IsAppendAppendage(FEiaZWB1pfOemFzlGreiKJx, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 ZK_zWOKX5ecWfHRV6w3kcf = 4;
 return ZK_zWOKX5ecWfHRV6w3kcf;
} 

function getAttackCancelStartFrame_Fighter(vFInKSM_e9eeZN, pPTghDb5k9ECXxE3)
{
 if(!vFInKSM_e9eeZN) return null;
 local mFeKimOrnaLLWJS = 0;
 if(CNSquirrelAppendage.sq_IsAppendAppendage(vFInKSM_e9eeZN, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 {
 switch(pPTghDb5k9ECXxE3)
 {
 case 0:mFeKimOrnaLLWJS = 3; break;
 case 1:mFeKimOrnaLLWJS = 3; break;
 case 2:mFeKimOrnaLLWJS = 3; break;
 case 3:mFeKimOrnaLLWJS = 3; break;
 }
 }
 else
 mFeKimOrnaLLWJS = vFInKSM_e9eeZN.sq_GetAttackCancelStartFrame(pPTghDb5k9ECXxE3);
 return mFeKimOrnaLLWJS;
} 

function getAttackAni_Fighter(vFInKSM_e9eeZN, pPTghDb5k9ECXxE3)
{
 if(!vFInKSM_e9eeZN) return null;
 local mFeKimOrnaLLWJS = vFInKSM_e9eeZN.sq_GetAttackAni(pPTghDb5k9ECXxE3);
 if(CNSquirrelAppendage.sq_IsAppendAppendage(vFInKSM_e9eeZN, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 mFeKimOrnaLLWJS = vFInKSM_e9eeZN.sq_GetCustomAni(130 + pPTghDb5k9ECXxE3);
 return mFeKimOrnaLLWJS;
} 

function getDashAttackAni_Fighter(LiXaNxcKArX)
{
 if(!LiXaNxcKArX) return null;
 local AxJx13egl4aCFce2n = LiXaNxcKArX.sq_GetDashAttackAni();
 if(CNSquirrelAppendage.sq_IsAppendAppendage(LiXaNxcKArX, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 AxJx13egl4aCFce2n = sq_GetCustomAni(LiXaNxcKArX, 135);
 return AxJx13egl4aCFce2n;
} 

function getJumpAttackAni_Fighter(LiXaNxcKArX)
{
 if(!LiXaNxcKArX) return null;
 local AxJx13egl4aCFce2n = LiXaNxcKArX.sq_GetJumpAttackAni();
 if(CNSquirrelAppendage.sq_IsAppendAppendage(LiXaNxcKArX, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 AxJx13egl4aCFce2n = LiXaNxcKArX.sq_GetCustomAni(136);
 return AxJx13egl4aCFce2n;
} 

function getDefaultAttackInfo_Fighter(ElpnBTbJT_hv0UHrV, cvfDCz5u7ll3tGuEb)
{
 if(!ElpnBTbJT_hv0UHrV) return null;
 local cLp0q4frXfyFVwYdS = ElpnBTbJT_hv0UHrV.sq_GetDefaultAttackInfo(cvfDCz5u7ll3tGuEb);
 if(CNSquirrelAppendage.sq_IsAppendAppendage(ElpnBTbJT_hv0UHrV, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 {
 cLp0q4frXfyFVwYdS = sq_GetCustomAttackInfo(ElpnBTbJT_hv0UHrV, 72+ cvfDCz5u7ll3tGuEb); 
 sq_SetCurrentAttackBonusRate(cLp0q4frXfyFVwYdS, ElpnBTbJT_hv0UHrV.sq_GetBonusRateWithPassive(235, STATE_ATTACK, 2+ cvfDCz5u7ll3tGuEb, 1.0)); 
 }
 return cLp0q4frXfyFVwYdS;
} 

function getDashAttackInfo_Fighter(sTPDVHmHbFXvsZHBLCWToz)
{
 if(!sTPDVHmHbFXvsZHBLCWToz) return null;
 local ef11ZaNkyYetFpEho = sTPDVHmHbFXvsZHBLCWToz.sq_GetDashAttackInfo();
 if(CNSquirrelAppendage.sq_IsAppendAppendage(sTPDVHmHbFXvsZHBLCWToz, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 {
 ef11ZaNkyYetFpEho = sq_GetCustomAttackInfo(sTPDVHmHbFXvsZHBLCWToz, 77);
 sq_SetCurrentAttackBonusRate(ef11ZaNkyYetFpEho, sTPDVHmHbFXvsZHBLCWToz.sq_GetBonusRateWithPassive(235, STATE_DASH_ATTACK, 7, 1.0)); 
 }
 return ef11ZaNkyYetFpEho;
} 

function getJumpAttackInfo_Fighter(sTPDVHmHbFXvsZHBLCWToz)
{
 if(!sTPDVHmHbFXvsZHBLCWToz) return null;
 local ef11ZaNkyYetFpEho = sTPDVHmHbFXvsZHBLCWToz.sq_GetJumpAttackInfo();
 if(CNSquirrelAppendage.sq_IsAppendAppendage(sTPDVHmHbFXvsZHBLCWToz, "character/fighter/poisonsnake/ap_poisonsnake.nut") == true)
 {
 ef11ZaNkyYetFpEho = sq_GetCustomAttackInfo(sTPDVHmHbFXvsZHBLCWToz, 78);
 sq_SetCurrentAttackBonusRate(ef11ZaNkyYetFpEho, sTPDVHmHbFXvsZHBLCWToz.sq_GetBonusRateWithPassive(235, STATE_JUMP_ATTACK, 8, 1.0)); 
 }
 return ef11ZaNkyYetFpEho;
} 

function addSetStatePacket_Fighter(obj, state, datas)
{
	if(!obj) return;
	onSetState_Judo(obj, state, datas);//��Գ�������
	fighter_Strike_addSetStatePacket1(obj, state, datas);//ߤ�����
	fighter_Strike_addSetStatePacket2(obj, state, datas);//ߤ�����
	fighter_judo_addSetStatePacket(obj, state, datas);//��Գ���
	fighter_StreetFighter_addSetStatePacket(obj, state, datas);//Ը�����
	return;
}


function setState_Fighter(obj, state, datas, isResetTimer)
{
	if(!obj) return;
	//OutSubState(obj, state, datas);
	//PrintOutSubstate(obj, state, datas); 
	setState_dragonslayerlaser(obj, state, datas, isResetTimer);//��ף��ͯأ��
	useRangeBuff_setState(obj, state, datas);//����BUFF
	return;
}


function fighter_StreetFighter_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 123)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
		switch(state)
		{

			case 45:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(157, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 46:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(158, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 31:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(159, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 62:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(160, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	return;
}

function fighter_Strike_addSetStatePacket1(obj, state, datas)
{
	if(!obj) return;
		switch(state)
		{
			case 65:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(150, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	return;
}


function fighter_Strike_addSetStatePacket2(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 125)<1) return;
		switch(state)
		{
			case 42:
				if(obj.isMyControlObject())
				{
					obj.sq_StartWrite();
					obj.sq_WriteDword(104);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, 0, 0, 0);
				 }
			break;
			case 21:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(151, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 29:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(152, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 54:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(153, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
			case 53:
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(154, STATE_PRIORITY_IGNORE_FORCE, true)
			break;
		}
	return;
}

function fighter_judo_addSetStatePacket(obj, state, datas)
{
	if(sq_GetSkillLevel(obj, 240)<1) return;
		local SubState = obj.sq_GetVectorData(datas, 0);
		switch(state)
		{
			case 52:
					obj.sq_StartWrite();
					obj.sq_WriteDword(205);
					sq_SendCreatePassiveObjectPacket(obj, 24333, 0, -150, 0, 0, sq_GetOppositeDirection(obj.getDirection()));
			break;
			case 22:
					if(SubState == 18)
					{
					obj.sq_IntVectClear()
					obj.sq_IntVectPush(0)
					obj.sq_AddSetStatePacket(156, STATE_PRIORITY_IGNORE_FORCE, true)
					}
			break;
			case 237:
					if(SubState == 5)
					{
					obj.sq_StartWrite();
					obj.sq_WriteDword(211);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, 100, 0, 0);
					}
			break;
			case 237:
					if(SubState == 5)
					{
					obj.sq_StartWrite();
					obj.sq_WriteDword(211);
					obj.sq_SendCreatePassiveObjectPacket(24333, 0, 100, 0, 0);
					}
			break;
			case 238:
					if(SubState == 2)
					{
					obj.sq_StartWrite();
					obj.sq_WriteDword(214);
					sq_SendCreatePassiveObjectPacket(obj, 24333, 0, -100, 0, 0, sq_GetOppositeDirection(obj.getDirection()));
					}
			break;
		}
	return;
}

function procAppend_Fighter_illusionbomb(obj)
{
	if(!obj) return;
	if(obj.isMyControlObject() && obj.sq_IsEnterSkill(69) != -1)
	{
		local object = sq_FindTarget(obj, 0, 1000, 1000, 500);
		local skill_level = sq_GetSkillLevel(obj, 138);
		if(object && skill_level >0)
		{
			local xpos = object.getXPos();
			local ypos = object.getYPos();
			sq_BinaryStartWrite();
			sq_BinaryWriteDword(1);
			sq_BinaryWriteDword(xpos);
			sq_BinaryWriteDword(ypos);
			local group = sq_GetGroup(object);
			local uniqueId = sq_GetUniqueId(object);
			sq_BinaryWriteDword(group);
			sq_BinaryWriteDword(uniqueId);
			sq_SendChangeSkillEffectPacket(obj, 69);
		}
	}
}


function onChangeSkillEffect_Fighter_illusionbomb(obj, skillIndex, reciveData)
{
	if(!obj) return;
	switch (skillIndex)
	{
		case 69:
			local type = reciveData.readDword();
			switch (type)
			{
				case 1:
					local xpos = reciveData.readDword();
					local ypos = reciveData.readDword();
					local passiveobject = sq_getJob(obj) == ENUM_CHARACTERJOB_FIGHTER ? 60040 : 60066;
					local ObjectManager = obj.getObjectManager();
					local ObjectNumber = ObjectManager.getCollisionObjectNumber();
					for(local i = 0; i < ObjectNumber; i++)
					{
						local object = ObjectManager.getCollisionObject(i);
						if(!object.isObjectType(OBJECTTYPE_MONSTER)
						|| obj.isEnemy(object)
						|| object.getCollisionObjectIndex() != passiveobject)continue;
						local activeObject = sq_GetCNRDObjectToActiveObject(object); 
						if(activeObject && !activeObject.isDead() && activeObject.getState() != STATE_DIE)
						{
							sq_BinaryStartWrite();
							sq_BinaryWriteDword(4);
							sq_BinaryWriteDword(xpos + i * sq_getRandom(-3, 3));
							sq_BinaryWriteDword(ypos + i * sq_getRandom(-1, 1));
							sq_SendCreatePassiveObjectPacketPos(obj, 24333, 0, object.getXPos() , object.getYPos(), 0);
							activeObject.sendDestroyPacket(true);
						}
					}
				break;
			}
		break;
	}
}