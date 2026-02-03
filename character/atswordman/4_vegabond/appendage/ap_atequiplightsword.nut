
function sq_AddFunctionName(CQGtAoEXL5)
{
	CQGtAoEXL5.sq_AddFunctionName("proc", "proc_appendage_ATEquipLightSword")
	CQGtAoEXL5.sq_AddFunctionName("onStart", "onStart_appendage_ATEquipLightSword")
	CQGtAoEXL5.sq_AddFunctionName("onEnd", "onEnd_appendage_ATEquipLightSword")
	CQGtAoEXL5.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ATEquipLightSword")
}

function onVaildTimeEnd_appendage_ATEquipLightSword(CQhbcKhrhQIY)
{
	if(!CQhbcKhrhQIY) return;

	local CQphC7NzAJkhDP = CQhbcKhrhQIY.getParent();
	local CQ34ecP563H = CQhbcKhrhQIY.getSource();

	if(!CQ34ecP563H || !CQphC7NzAJkhDP) {
		CQhbcKhrhQIY.setValid(false);
		return;
	}

}

function proc_appendage_ATEquipLightSword(CQqZXuwsmUbCo)
{
	if(!CQqZXuwsmUbCo)	return;
	local CQKPeHjQBG = CQqZXuwsmUbCo.getParent();
	local CQTy641jzRsH = CQqZXuwsmUbCo.getSource();
	if(!CQTy641jzRsH || !CQKPeHjQBG) {
		CQqZXuwsmUbCo.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ATEquipLightSword(CQsuszuJpbjstI)
{
	if(!CQsuszuJpbjstI)	return;
	local CQ6UkWcpdDG = CQsuszuJpbjstI.getParent();
	
	return;
}

function onEnd_appendage_ATEquipLightSword(CQekJD6nedvny)
{
	if(!CQekJD6nedvny)	return;
	
	local CQX6m2J1JW = CQekJD6nedvny.getParent();
	CQX6m2J1JW = sq_GetCNRDObjectToActiveObject(CQX6m2J1JW);
	if(!CQX6m2J1JW) return;
	
	if(!CQX6m2J1JW.isMovablePos(CQX6m2J1JW.getXPos(), CQX6m2J1JW.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQX6m2J1JW,200);
	return;
}
