
function sq_AddFunctionName(appendage){
        appendage.sq_AddFunctionName("onStart", "onStart_appendage_fighter_judo")
        appendage.sq_AddFunctionName("proc", "proc_appendage_fighter_judo")
        appendage.sq_AddFunctionName("onAttackParent", "onAttackParent_appendage_fighter_judo")
}

function onStart_appendage_fighter_judo(appendage){
        if(!appendage) return;

        local parentObj = appendage.getParent();
        local sourceObj = appendage.getSource();
        if(!sourceObj || !parentObj){
                appendage.setValid(false);
                return;
        }    
}

stateTab <- { 
    [38] = function(obj,aniIndex){
        obj.setSkillCommandEnable(63,true);
        if(obj.sq_IsEnterSkill(63) != -1 ){
            ChrSetState(obj,[],39);
        }
    },
    [57] = function(obj,aniIndex){
        if(aniIndex != 3) return;
        if(IsKeyDown("LEFT") && obj.getDirection() == 0 ||
            IsKeyDown("RIGHT") && obj.getDirection() == 1){
            ChrSetState(obj,[],0);
        }
        obj.setSkillCommandEnable(49,true);
        if(obj.sq_IsEnterSkill(49) != -1 && obj.sq_IsUseSkill(49)){
            ChrSetState(obj,[49],22);
        }
        obj.setSkillCommandEnable(9,true);
        if(obj.sq_IsEnterSkill(9) != -1 && obj.sq_IsUseSkill(9)){
            ChrSetState(obj,[9],22);
        }
    },
    [59] = function(obj,aniIndex){
        local timer = obj.getVar("Suplex").get_ct_vector(0);
        if(timer){
            obj.setSkillCommandEnable(62,true);
            obj.setSkillCommandEnable(101,true);
            obj.setSkillCommandEnable(88,true);
            local var = obj.getVar("Suplex");
            if(timer.Get() < 250 && obj.sq_IsEnterSkill(62) != -1 && obj.sq_IsUseSkill(62)){
                ChrSetState(obj,[0,var.get_vector(0),var.get_vector(1),1],37);
                obj.getVar("Suplex").clear_vector();
                obj.getVar("Suplex").clear_ct_vector();
            }else if(timer.Get() < 250 && obj.sq_IsEnterSkill(101) != -1 && obj.sq_IsUseSkill(101)){
                ChrSetState(obj,[80,0,var.get_vector(0),var.get_vector(1),0],64);
                obj.getVar("Suplex").clear_vector();
                obj.getVar("Suplex").clear_ct_vector();
            }else if(obj.sq_IsEnterSkill(88) != -1 && obj.sq_IsUseSkill(88)){
                ChrSetState(obj,[0],58);
                obj.getVar("Suplex").clear_vector();
                obj.getVar("Suplex").clear_ct_vector();
            }else if(timer.Get() > 250){
                obj.getVar("Suplex").clear_vector();
                obj.getVar("Suplex").clear_ct_vector();
            }
        }
    },
    [17] = function(obj,aniIndex){
        SetAppendage(obj,obj,50,AP_HOLD_PATH,GetDefinitegrabTimer(obj),false);
    },
    [6] = function(obj,aniIndex){
        if(CNSquirrelAppendage.sq_IsAppendAppendage(obj,AP_RAPPLING) && sq_GetSkillLevel(obj, SKILL_TURNHELL)){
            obj.setSkillCommandEnable(SKILL_FIGHTER_HURRICANESUPERSUPLEX,true);
            if(obj.sq_IsEnterSkill(SKILL_FIGHTER_HURRICANESUPERSUPLEX) != -1 && obj.sq_IsUseSkill(SKILL_FIGHTER_HURRICANESUPERSUPLEX)){
                ChrSetState(obj,[0],HURRICANETURNHEEL_TURNHILL);
            }
        }
        obj.setSkillCommandEnable(88,true);
        if(obj.sq_IsEnterSkill(88) != -1 && obj.sq_IsUseSkill(88)){
            ChrSetState(obj,[0],58);
        }
    },
    [68] = null,
};


function proc_appendage_fighter_judo(appendage){
    local obj = sq_GetCNRDObjectToSQRCharacter(appendage.getParent());
    if(!obj || sq_getGrowType(obj) < 4) return;
    if(!sq_IsMyControlObject(obj) || sq_IsAiCharacter(obj)) return;
    local state = obj.getState();
    local isGrb = GetData(obj,"Grabable",null,1);
    local timer = obj.getVar("Conn").get_ct_vector(0);
    if((isGrb && state in stateTab)){
        stateTab[state == 68 ? 59 : state](obj,sq_GetCurrentFrameIndex(obj));
    }else if(timer){
        if(timer.Get() < GetData(obj,"WaitTime",0,0)){
            obj.setSkillCommandEnable(CHAINCONNECTION_RAPDI,true);
            local key = (obj.sq_IsEnterSkill(CHAINCONNECTION_RAPDI) != -1);
            if(key && !isGrb && GetData(obj,"Conn",null,0)){
                obj.getVar("Conn").clear_ct_vector();
                ChrSetState(obj,[GetData(obj,"Conn",0,0)],CHAINCONNECTION_RAPDI);
            }
        }else{
            obj.getVar("Conn").clear_ct_vector();
            SetData(obj,[],"Grabable",0,null);
        }
    }
}

atkTab <- {
    [24] = function(obj,object){
        local currentTime = sq_GetCurrentTime(sq_GetCurrentAnimation(obj));
        if(currentTime > 3000 && obj.getZPos() == 0)
            ChrSetState(obj,[1,0,250],6);
    },
    [22] = function(obj,object){
        local skillID = obj.getCurrentSkillIndex();
        if(!sq_IsGrabable(obj, object)){
            if(!IsPassive(object)){
                local cancel,data;
                switch(skillID){
                    case 89 : cancel=false;data=[68,skillID];break;
                    case 105 : cancel=false;data=[68,skillID];break;
                    case 49 : cancel=false;data=[skillID];break;
                    case 18 : 
                        SetAppendage(object,obj,SKILL_FIGHTER_ELBOWTHROW ,AP_HOLD_PATH,800,true);
                        break;
                }
                if(data){
                    ChrSetState(obj,data,CHAINCONNECTION_RAPDI);
                    SetDataObj(obj,[object],"Conn");
                    SetData(obj,[0],"Grabable",0,cancel);
                }
            }
        }else{
            SetData(obj,[0],"Grabable",0,true);
        }
    },
    [59] = function(obj,object){
        if(GetData(obj,"Grabable",null,0)){
            local subState = obj.getSkillSubState();
            if(obj.getZPos() > 0)
                SetData(obj,[subState],"Grabable",0,true);
        }else{
            SetData(obj,[10086],"Grabable",0,false);
        }
    },
    [57] = function(obj,object){
        local aniIndex = sq_GetCurrentFrameIndex(obj);
        if(aniIndex == 0 && !sq_IsGrabable(obj, object)){
            ChrSetState(obj,[57],CHAINCONNECTION_RAPDI);
            SetData(obj,[14],"Grabable",0,false);
        }else if(aniIndex == 2){
            SetData(obj,[14],"Grabable",0,true);
        }
        
    },
    [SKILL_FIGHTER_ELBOWTHROW ] = function(obj,object){
        if(!sq_IsGrabable(obj, object) && !IsPassive(object)){
            SetAppendage(object,obj,SKILL_FIGHTER_ELBOWTHROW ,AP_HOLD_PATH,1100,true);
        }else{
            SetData(obj,[0],"Grabable",1,true);
        }
    },
    [-1] = function(obj,object){
        SetData(obj,[sq_GetGroup(object),sq_GetUniqueId(object)],"Suplex",0,null);
        SetData(obj,[],"Grabable",1,true);
        SetTimer(obj,"Suplex");
    },
    [-2] = function(obj,object){
        local state = obj.getState();
        local rapidSubState = "!,13,25,57,237,".find(","+state+",")  ? 0 : 1;
        SetData(obj,[rapidSubState,obj.getXPos(),obj.getZPos()],"Conn",0,true);
        SetData(obj,[],"Grabable",1,false);
        SetDataObj(obj,[object],"Conn");
        SetTimer(obj,"Conn");
        SetData(obj,[GetWaitTime(state)],"WaitTime",0,null);
    },
    [68] = -1
}

function onAttackParent_appendage_fighter_judo(appendage, obj, object, boundingBox, isStuck){
    if(!obj || !object) return;
	local obj = sq_GetCNRDObjectToSQRCharacter(appendage.getParent()); 
	local state = obj.getState();
    if("!,22,24,57,13,37,64,59,68,25,237,25,".find(","+state+",") < 1) return;
    local isGrbVar = obj.getVar("Grabable");
    if(state in atkTab) atkTab[state == 68 ? 59 : state](obj,object);
    if(isGrbVar.get_vector(0) && isGrbVar.getBool(0)){state = -1;}
    else if(isGrbVar.get_vector(0) && !isGrbVar.getBool(0)){state = -2;}
    if(state in atkTab) atkTab[state](obj,object);
}

function IsKeyDown(keyDown){
    local key = -1;
    switch(keyDown){
        case "LEFT" : key = OPTION_HOTKEY_MOVE_LEFT; break;
        case "RIGHT" : key = OPTION_HOTKEY_MOVE_RIGHT;break;
        case "UP" : key = OPTION_HOTKEY_MOVE_UP;break;
        case "DOWN" : key = OPTION_HOTKEY_DOWN;break;
        case "SKILL" : key = OPTION_HOTKEY_SKILL;break;
        case "ATTACK" : key = OPTION_HOTKEY_ATTACK;break;
        case "SKILL2" : key = OPTION_HOTKEY_SKILL2;break;
        case "JUMP" : key = OPTION_HOTKEY_JUMP;break;
    }
    if(key != -1) return sq_IsKeyDown(key,ENUM_SUBKEY_TYPE_ALL);
    return false;
}

function GetWaitTime(state){
    local delay = 300;
    switch(state){
        case 57:delay=650;break;
    }
    return delay;
}

function SetTimer(obj,text){
    obj.getVar(text).clear_ct_vector();
    obj.getVar(text).push_ct_vector();
    local timer =  obj.getVar(text).get_ct_vector(0);
    timer.Reset();
    timer.Start(10000,0);
}