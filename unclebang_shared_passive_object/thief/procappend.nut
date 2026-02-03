//////////////////////////////////////////////////////////////////////////////////////////////////
//									By Uncle Bang
//////////////////////////////////////////////////////////////////////////////////////////////////

function procAppend_po_thief_shared_rogue(obj) {
	if (!obj) return false;

	local type = obj.getVar("type").get_vector(0);
	local id = obj.getVar("id").get_vector(0);
	local x = sq_GetXPos(obj);
	local y = sq_GetYPos(obj);
	local z = sq_GetZPos(obj);
	local parentChr = sq_ObjectToSQRCharacter(obj.getTopCharacter());
	local state = parentChr.sq_GetState();
	local pAni = obj.getCurrentAnimation();
	local frameIndex = sq_GetAnimationFrameIndex(pAni);
	local currentT = sq_GetCurrentTime(pAni);

	switch (type) {
		case 1:
			switch (id) {
			case 4:
				if(obj.sq_GetParentState() == STATE_THIEF_HURRICANE){
					local skill_subState = parentChr.getSkillSubState();
					local hitbleed_level =obj.getVar("hitbleed").get_vector(0);
					if(hitbleed_level>0){
						if(skill_subState==0 && !obj.getVar("stageStart").getBool(0)){
							obj.sendStateOnlyPacket(10);
							obj.flushSetStatePacket();
							obj.getVar("stageStart").setBool(0, true);
						}
					}
					else{
						if(skill_subState==1 && !obj.getVar("stageLoop").getBool(0)){
							obj.sendStateOnlyPacket(11);
							obj.flushSetStatePacket();
							obj.getVar("stageLoop").setBool(0, true);
						}
					}
					if(skill_subState==2 && !obj.getVar("stageEnd").getBool(0)){
						obj.sendStateOnlyPacket(12);
						obj.flushSetStatePacket();
						obj.getVar("stageEnd").setBool(0, true);
					}
					else if(skill_subState==3 && !obj.getVar("stageHitend").getBool(0)){
						obj.sendStateOnlyPacket(13);
						obj.flushSetStatePacket();
						obj.getVar("stageHitend").setBool(0, true);
					}
				}else{
					if (obj.isMyControlObject()) {
						sq_SendDestroyPacketPassiveObject(obj);
					}
				}
				break;
			case 9:
				if (obj.getVar("objDestroy").getBool(0)) {
					sq_SendDestroyPacketPassiveObject(obj);
				}
				break;
			case 10:
				local chainsawType = obj.getVar("chainsawType").get_vector(0);
				if(obj.sq_GetParentState() == STATE_THIEF_CHAINSAW || chainsawType>=21){
					if(obj.sq_GetParentState() == STATE_THIEF_CHAINSAW){
						local skill_subState = parentChr.getSkillSubState();
						local skill_subState_dic={[0]="stageOne",[1]="stageTwo",[2]="stageThree",[3]="stageHitend"}
						local var=skill_subState_dic[skill_subState];
						if(!obj.getVar(var).getBool(0) && chainsawType<21){
							obj.sendStateOnlyPacket(10+skill_subState);
							obj.flushSetStatePacket();
							obj.getVar(var).setBool(0, true);
							return;
						}
					}
					
					local state = obj.getVar("state").get_vector(0);
					switch(state){
						case 10:
							local controlPoints = [
								{x=100,   y=0,  z=80}, 
								{x=100,   y=60,  z=80},  
								{x=100,   y=60,  z=80}, 
								{x=-5,  y=0,  z=80}  
							];
							local totalTime=obj.getVar("totalTime").get_vector(0);
							local chainsaw=obj.getVar("aniobj").get_obj_vector(0);
							if(chainsaw && totalTime>0){
								local chainsawType = obj.getVar("chainsawType").get_vector(0);
								local pAni = chainsawType==21 ? obj.getCurrentAnimation() : parentChr.getCurrentAnimation();
								local currentT = sq_GetCurrentTime(pAni);
								bezierMoving(chainsaw,currentT,totalTime,controlPoints,obj,"Uniform");
							}
						break;
						case 11:
							local controlPoints = [
								{x=-40,  y=40,  z=70},
								{x=180,   y=30,  z=70}, 
								{x=180,   y=-40,  z=70},  
								{x=15,   y=-13,  z=70}
							];
							local totalTime=obj.getVar("totalTime").get_vector(0);
							local chainsaw=obj.getVar("aniobj").get_obj_vector(0);
							if(chainsaw && totalTime>0){
								local chainsawType = obj.getVar("chainsawType").get_vector(0);
								local pAni =chainsawType==22 ? obj.getCurrentAnimation() : parentChr.getCurrentAnimation();
								local currentT = sq_GetCurrentTime(pAni);
								bezierMoving(chainsaw,currentT,totalTime,controlPoints,obj,"Uniform");
							}
						break;
						case 12:
							local controlPoints = [
								{x=80,   y=0,  z=10}, 
								{x=120,   y=0,  z=40},  
								{x=140,   y=0,  z=160}, 
								{x=20,  y=0,  z=180}  
							];
							local totalTime=obj.getVar("totalTime").get_vector(0);
							local chainsaw=obj.getVar("aniobj").get_obj_vector(0);
							if(chainsaw && totalTime>0){
								local pAni = parentChr.getCurrentAnimation();
								local currentT = sq_GetCurrentTime(pAni);
								bezierMoving(chainsaw,currentT,totalTime,controlPoints,obj,"Uniform");
							}
						break;
						case 13:
							local controlPoints = [
								{x=-30,   y=0,  z=130}, 
								{x=180,   y=0,  z=100},  
								{x=140,   y=0,  z=40}, 
								{x=100,  y=0,  z=10}  
							];
							local totalTime=obj.getVar("totalTime").get_vector(0);
							local chainsaw=obj.getVar("aniobj").get_obj_vector(0);
							if(chainsaw && totalTime>0){
								local pAni = parentChr.getCurrentAnimation();
								local currentT = sq_GetCurrentTime(pAni);
								bezierMoving(chainsaw,currentT,totalTime,controlPoints,obj,"Uniform");
							}
						break;
					}
				}else{
					local chainsawType = obj.getVar("chainsawType").get_vector(0);
					if (obj.isMyControlObject() && chainsawType<21) {
						removeAni(obj);
						sq_SendDestroyPacketPassiveObject(obj);
					}
				}
				break;
			}
		break;
	}
}


function bezier(t, P0, P1, P2, P3) {
	local u = 1 - t;
	local uu = u * u;
	local uuu = uu * u;
	local tt = t * t;
	local ttt = tt * t;

	//ÝÂ??ß©Øß?ÝÂÕá
	local x = P0.x * uuu + 3 * P1.x * uu * t + 3 * P2.x * u * tt + P3.x * ttt;
	local y = P0.y * uuu + 3 * P1.y * uu * t + 3 * P2.y * u * tt + P3.y * ttt;
	local z = P0.z * uuu + 3 * P1.z * uu * t + 3 * P2.z * u * tt + P3.z * ttt;
	
	//Ú÷üÞ?Íýøú
	return {x = x , y = y , z = z};
}

function bezierMoving(obj,currentT,totalTime,controlPoints,referenceFrame,moveType){
	//??ú°?£º
	//obj£º?ìý?ßÚ
	//currentT£º?îñ??
	//totalTime£º?????
	//controlPoints£ºß²ó­?ßÝ?ÍØ?Íóð¤ïÃ£¬ì¤øú???ìý
	//referenceFrame£º?ÍÅÍ§£¬Íìß²??ìý?åýù»£¬"Map"(ì¤ò¢???ÍÅÍ§?ß©???ìý?ßÚ?ïÒñ¦?)£¬Object(ì¤?ðÎ?ßÚ??ÍÅÍ§?ß©??Ðì?ïÒñ¦?)£¬"None"(Ùé?ÍÅÍ§£¬ó®?ñþ?ß©?Ú÷üÞ?îéñ¦?£¬Üô?ïÒñ¦?)
	//moveType£º??Û°ãÒ£¬Íìß²??ìý?åýù»£¬"Uniform"(?áÜ)£¬"FromFastToSlow"(ë¦öáÓðØ·)£¬"FromSlowToFast"(ë¦Ø·Óðöá)
	if (!obj) return;
	
	//ð«ö¢ÞÌ?Íóð¤ïÃ
	local P0 = controlPoints[0];
	local P1 = controlPoints[1];
	local P2 = controlPoints[2];
	local P3 = controlPoints[3];
	
	//?ß©?îñêÈöÇ
	local pos=null;
	if(currentT >= totalTime)
		pos=P3;
	else if(currentT <= 0)
		pos=P0;
	else if(moveType=="Uniform"){
		local t=currentT.tofloat()/totalTime.tofloat();
		pos=bezier(t, P0, P1, P2, P3);
	}
	else if(moveType=="FromFastToSlow"){
		local t=currentT.tofloat()/totalTime.tofloat();
		t=t*(2-t);
		pos=bezier(t, P0, P1, P2, P3);
	}
	else if(moveType=="FromSlowToFast"){
		local t=currentT.tofloat()/totalTime.tofloat();
		t=t*t;
		pos=bezier(t, P0, P1, P2, P3);
	}
	
	//?öÇ?ßÚñ¦?
	if(referenceFrame=="None")
		return pos;
	else if(referenceFrame=="Map")
		sq_SetCurrentPos(obj,pos.x.tointeger(), pos.y.tointeger(), pos.z.tointeger());
	else if(referenceFrame && referenceFrame.isObjectType(OBJECTTYPE_COLLISION)){
		local dstX=sq_GetDistancePos(sq_GetXPos(referenceFrame),sq_GetDirection(referenceFrame), pos.x.tointeger());
		local dstY=pos.y.tointeger()+sq_GetYPos(referenceFrame);
		local dstZ=pos.z.tointeger()+sq_GetZPos(referenceFrame);
		sq_SetCurrentPos(obj,dstX, dstY, dstZ);
	}
}