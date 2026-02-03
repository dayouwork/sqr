
function sq_AddFunctionName(appendage){
	appendage.sq_AddFunctionName("proc", "proc_appendage_fighter_raipd")
}

function proc_appendage_fighter_raipd(appendage){
    if(!appendage) return;
    local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj) {
		appendage.setValid(false);
		return;
	}
    local obj = sq_GetCNRDObjectToSQRCharacter(parentObj);
    local frameIndex = obj.getVar("FRAME_INDEX").get_vector(0);
	local SKILL_01,SKILL_DATA;
    if(frameIndex != 1){
        SKILL_01 = [49,87,18,54,81,9,63,89,105,237,238,239];
        SKILL_DATA = [22,[49],57,[0],22,[18],33,[0,54],52,[],22,[9],
                	22,[63],22,[89],22,[105],237,[0],238,[0],239,[0]];
    }else{
		if(CNSquirrelAppendage.sq_IsAppendAppendage(obj,AP_RAPPLING) && 
			sq_GetSkillLevel(obj, SKILL_TURNHELL)){
			SKILL_01 = [62,101,239];
			SKILL_DATA = [37,[1,sq_GetGroup(sourceObj),sq_GetUniqueId(sourceObj),0],
                     64,[80,1,sq_GetGroup(sourceObj),sq_GetUniqueId(sourceObj),0],
					 250,[0]];
		}else{
			SKILL_01 = [62,101];
			SKILL_DATA = [37,[1,sq_GetGroup(sourceObj),sq_GetUniqueId(sourceObj),0],
                     64,[80,1,sq_GetGroup(sourceObj),sq_GetUniqueId(sourceObj),0]];
		}
    }
    for(local i = 0 ; i < SKILL_01.len(); i++){
        SendPackRapid(obj,SKILL_01[i],SKILL_DATA[i*2],SKILL_DATA[i*2+1]);
    }
}

function SendPackRapid(obj,skillID,state,data){
    obj.setSkillCommandEnable(skillID ,true);
	if(obj.sq_IsEnterSkill(skillID) == -1) return;
	if(obj.sq_IsUseSkill(skillID)){
		obj.sq_IntVectClear();
        foreach(item in data){
            obj.sq_IntVectPush(item);
        }
        obj.sq_AddSetStatePacket(state,STATE_PRIORITY_USER,true);
    }
}
