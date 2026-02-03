
function sq_AddFunctionName(CQFhtzut5e)
{
	CQFhtzut5e.sq_AddFunctionName("proc", "proc_appendage_ChangeSword")
	CQFhtzut5e.sq_AddFunctionName("onStart", "onStart_appendage_ChangeSword")
	CQFhtzut5e.sq_AddFunctionName("onEnd", "onEnd_appendage_ChangeSword")
	CQFhtzut5e.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_ChangeSword")
}

function onVaildTimeEnd_appendage_ChangeSword(CQg48WccULLz)
{
	if(!CQg48WccULLz) return;

	local CQoZOD68S5qf12 = CQg48WccULLz.getParent();
	local CQ2Pz2JOlq1 = CQg48WccULLz.getSource();

	if(!CQ2Pz2JOlq1 || !CQoZOD68S5qf12) {
		CQg48WccULLz.setValid(false);
		return;
	}

}

function proc_appendage_ChangeSword(CQmyZkiepJyLJ)
{
	if(!CQmyZkiepJyLJ)	return;
	local CQJnQef7Nh = CQmyZkiepJyLJ.getParent();
	local CQ5j4AVLwUIi = CQmyZkiepJyLJ.getSource();
	if(!CQ5j4AVLwUIi || !CQJnQef7Nh) {
		CQmyZkiepJyLJ.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_ChangeSword(CQw5QNIaHFk)
{
	if(!CQw5QNIaHFk)	return;
	Start_appendage_ChangeSword(CQw5QNIaHFk);
	
	return;
}

function onEnd_appendage_ChangeSword(CQZX4hqTYRGeI)
{
	if(!CQZX4hqTYRGeI)	return;
	
	local CQzCEqg3Ib = CQZX4hqTYRGeI.getParent();
	CQzCEqg3Ib = sq_GetCNRDObjectToSQRCharacter(CQzCEqg3Ib);
	if(!CQzCEqg3Ib) return;
	CQzCEqg3Ib.setShowEquipmentLayer(ENUM_EQUIPMENTTYPE_WEAPON, true);

	return;
}
