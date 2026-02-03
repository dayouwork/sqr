
//?Y?T????A??nut??????w????C?u?R???w?A?t?~??n??[??i?H?po??
//?@??G?C?t60 QQ506807329   ???{NUT?s?{?g??? ????��?1500?@??C?t?~1000??O??|??j???A?`???? ??p?G????? ?]?? ????~ ??? ??? ???? NPC NPK ??? ?d?? act obj  UI?��{???????A???|?i?H???{?C


 
 
function onEndCurrentAni_po_qq506807329new_atfighter_24375(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	switch (skill_int) {
		case 67:
			if (obj.getState() == 10)
				obj.addSetStatePacket(11, null, STATE_PRIORITY_AUTO, false, "");
			else if (obj.getState() == 11)
				obj.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
			else if (obj.getState() == 12) {
				local pCount = obj.getVar("bonus").get_vector(3);
				if (pCount > 0) {
					obj.getVar("bonus").set_vector(3, pCount - 1);
					obj.addSetStatePacket(12, null, STATE_PRIORITY_AUTO, false, "");
				} else
					obj.addSetStatePacket(13, null, STATE_PRIORITY_AUTO, false, "");
			} else if (obj.getState() == 13) {
				local Path = "passiveobject/chang_qing_skill/atfighter/animation/atspiralgaleforce/forcel_end_15.ani";
				createAnimationPooledEx(obj, Path, 1, false, obj.getXPos(), obj.getYPos(), obj.getZPos(), false);
				sq_SendDestroyPacketPassiveObject(obj);
			}
			break;
		case 223:
			if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
			break;
		case 226:
			if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
			break;
		case 227:
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					local attackInfo = sq_GetCustomAttackInfo(obj, 3);
					sq_SetCurrentAttackBonusRate(attackInfo, obj.getVar().get_vector(0));
					sq_SetCurrentAttackInfo(obj, attackInfo);
					local customData = 10;
					local customData1 = 200;
					obj.getVar().push_timer_vector();
					local sq_var_timer = obj.getVar().get_timer_vector(1);
					sq_var_timer.setParameter(customData1, customData);
					sq_var_timer.resetInstant(0);
					sq_var_timer.setEventOnStart(true);
					break;
				case 2:
					local state = obj.getState();
					switch (state) {
						case 10:
							sq_SendDestroyPacketPassiveObject(obj);
							break;
					}
					break;
			}
			break;
		case 228:
			if (obj.isMyControlObject()) sq_SendDestroyPacketPassiveObject(obj);
			break;
		case 229:
			if (!obj.isMyControlObject()) return;
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					local state = obj.getState();
					if (state != 13)
						obj.addSetStatePacket(state + 1, null, STATE_PRIORITY_AUTO, false, "");
					else
						sq_SendDestroyPacketPassiveObject(obj);
					break;
				case 2:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
		case 230:
			if (!obj.isMyControlObject()) return;
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 2:
				case 3:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
		case 231:
			if (!obj.isMyControlObject()) return;
			local subType_int = obj.getVar("subType").get_vector(0);
			switch (subType_int) {
				case 1:
					if (obj.getState() != 10) break;
					local state_int = obj.getVar("state").get_vector(0);
					if (state_int != 15) {
						local customData2 = state_int + 1;
						obj.getVar("state").set_vector(0, customData2);
						local pIntVec = sq_GetGlobalIntVector();
						sq_IntVectorClear(pIntVec);
						sq_IntVectorPush(pIntVec, customData2);
						obj.addSetStatePacket(10, pIntVec, STATE_PRIORITY_AUTO, false, "");
					} else
						sq_SendDestroyPacketPassiveObject(obj);
					break;
				case 2:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
	}
}


 
