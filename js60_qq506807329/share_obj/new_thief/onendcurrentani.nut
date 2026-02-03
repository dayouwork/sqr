



 
 
function onEndCurrentAni_po_qq506807329new_thief_24378(obj) {
	if (!obj) return;
	local skill_int = obj.getVar("skill").get_vector(0);
	local subType_int = obj.getVar("subType").get_vector(0);
	local state_int = obj.getVar("state").get_vector(0);
	switch (skill_int) {
		case 226:
			if (!obj.isMyControlObject()) return;
			switch (subType_int) {
				case 1:
					switch (state_int) {
						case PASSIVEOBJ_SUB_STATE_1:
							obj.addSetStatePacket(PASSIVEOBJ_SUB_STATE_3, null, STATE_PRIORITY_AUTO, false, "");
							break;
						default:
							obj.addSetStatePacket(state_int + 1, null, STATE_PRIORITY_AUTO, false, "");
							break;
					}
					break;
			}
			break;
		case 221:
			if (!obj.isMyControlObject()) return;
			switch (subType_int) {
				case 1:
				case 2:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
		case 222:
			if (!obj.isMyControlObject()) return;
			switch (subType_int) {
				case 1:
				case 2:
				case 3:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
		case 225:
			if (!obj.isMyControlObject()) return;
			switch (subType_int) {
				case 1:
				case 2:
				case 3:
					sq_SendDestroyPacketPassiveObject(obj);
					break;
			}
			break;
	}
}


 
