//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function onEndCurrentAni_po_thief_shared_rogue(obj) {
	if (!obj) return;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());

	switch (type) {
		case 1:
			switch (id) {
				case 0:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 4:
					local state = obj.getVar("state").get_vector(0);
					switch (state) {
						case 10:
							obj.sendStateOnlyPacket(11);
							obj.flushSetStatePacket();
						break;
					}
					break;
				case 5:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 6:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 7:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 8:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 10:
					local chainsawType = obj.getVar("chainsawType").get_vector(0);
					if (obj.isMyControlObject() && chainsawType>=21) {
						removeAni(obj);
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
				case 11:
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
					break;
		}
		break;
	}
}