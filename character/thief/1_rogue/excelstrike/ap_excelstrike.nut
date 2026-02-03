
function sq_AddFunctionName(appendage)
{
	appendage.sq_AddFunctionName("onStart", "onStart_appendage_thief_excelstrike_hitend")
	appendage.sq_AddFunctionName("proc", "proc_appendage_thief_excelstrike_hitend")
	appendage.sq_AddFunctionName("onEnd", "onEnd_appendage_thief_excelstrike_hitend")
}



function sq_AddEffect(appendage)
{

}



function onStart_appendage_thief_excelstrike_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
}


function proc_appendage_thief_excelstrike_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	parentObj = sq_GetCNRDObjectToActiveObject(parentObj);
	sourceObj = sq_GetCNRDObjectToSQRCharacter(sourceObj);
	if(!sourceObj || !parentObj || parentObj.isDead() || sourceObj.isDead())
	{
		appendage.setValid(false);
		return;
	}
	
	local zOffest=70;
	local direction = sourceObj.getVar("excelstrikeDirec").get_vector(0);
	local xOffest=direction==ENUM_DIRECTION_LEFT?-70:70;
	local xStart = sourceObj.getVar("excelstrikeXStart").get_vector(0);
	local xDist = sourceObj.getVar("excelstrikeXDist").get_vector(0)+xOffest;
	local zDist = sourceObj.getVar("excelstrikeZDist").get_vector(0)+zOffest;
	local movetime=sourceObj.getVar("excelstrikeEMovetime").get_vector(0);
	local halfXDist=direction==ENUM_DIRECTION_LEFT? xDist-150:xDist+150;
	
	if(sourceObj.getVar("excelstrikeHitend").getBool(0) && !appendage.getVar("StartTimeSet").getBool(0)){
		local startTime= appendage.getTimer().Get();
		appendage.getVar("StartTime").clear_vector();
		appendage.getVar("StartTime").push_vector(startTime);
		appendage.getVar("excelstrikeZStart").clear_vector();
		appendage.getVar("excelstrikeZStart").push_vector(parentObj.getZPos());
		appendage.getVar("StartTimeSet").setBool(0,true)
	}
	local currentT= appendage.getTimer().Get()-appendage.getVar("StartTime").get_vector(0);
	local zStart = appendage.getVar("excelstrikeZStart").get_vector(0);
	if(sourceObj.getVar("excelstrikeHitend").getBool(0) && currentT<=movetime/3){
		if (parentObj.isObjectType(OBJECTTYPE_ACTIVE) && sq_IsHoldable(sourceObj, parentObj) && sq_IsGrabable(sourceObj, parentObj) && !sq_IsFixture(parentObj)){
			local zAccel = sq_GetUniformVelocity(zStart, 0, currentT, movetime/3);
			sq_MoveToNearMovablePos(parentObj,  xStart, sq_GetYPos(parentObj), zAccel, sq_GetXPos(parentObj), sq_GetYPos(parentObj), sq_GetZPos(parentObj), 20, -1, 3);
		}
	}
	else if(sourceObj.getVar("excelstrikeHitend").getBool(0) && currentT<=movetime){
		if (parentObj.isObjectType(OBJECTTYPE_ACTIVE) && sq_IsHoldable(sourceObj, parentObj) && sq_IsGrabable(sourceObj, parentObj) && !sq_IsFixture(parentObj)){
			local xAccel = sq_GetUniformVelocity( xStart,xDist, currentT-movetime/3, movetime*2/3);
			local zAccel = sq_GetUniformVelocity(0, 200, currentT-movetime/3, movetime*2/3);
			sq_MoveToNearMovablePos(parentObj, xAccel, sq_GetYPos(sourceObj), zAccel, sq_GetXPos(parentObj), sq_GetYPos(parentObj), sq_GetZPos(parentObj), 20, -1, 3);
			appendage.getVar("excelstrikeDown").setBool(0,true);
		}
	}
	else if(appendage.getVar("excelstrikeDown").getBool(0) && currentT<=movetime+200){
		if (parentObj.isObjectType(OBJECTTYPE_ACTIVE) && sq_IsHoldable(sourceObj, parentObj) && sq_IsGrabable(sourceObj, parentObj) && !sq_IsFixture(parentObj)){
			local xAccel = sq_GetUniformVelocity(xDist,halfXDist, currentT-movetime, 200);
			local zAccel = sq_GetUniformVelocity(200, 0, currentT-movetime, 200);
			sq_MoveToNearMovablePos(parentObj, xAccel, sq_GetYPos(parentObj), zAccel, sq_GetXPos(parentObj), sq_GetYPos(parentObj), sq_GetZPos(parentObj), 20, -1, 3);
		}
	}
	else if(appendage.getVar("excelstrikeDown").getBool(0) && currentT<movetime+500 && sq_GetZPos(parentObj)==0){
		als_ani(parentObj, "character/thief/effect/animation/excelstrikehithelandingbreak.ani", 0, -1, 0, 0, parentObj.getObjectHeight(), 0, 0, 1.0);
		appendage.getVar("excelstrikeDown").setBool(0,false);
		appendage.setValid(false);
		return;
	}
	else if(currentT>movetime+500){
		appendage.setValid(false);
		return;
	}
}



function onEnd_appendage_thief_excelstrike_hitend(appendage)
{
	if(!appendage) return;

	local parentObj = appendage.getParent();
	local sourceObj = appendage.getSource();
	if(!sourceObj || !parentObj)
	{
		appendage.setValid(false);
		return;
	}
}
