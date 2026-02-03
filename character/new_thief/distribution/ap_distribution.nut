


function sq_AddFunctionName(appendage) { appendage.sq_AddFunctionName("proc", "proc_appendage_thief_distribution"); }





function proc_appendage_thief_distribution(appendage) {
	if (!appendage) return;
	local parentObj = appendage.getParent();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(appendage.getSource());
	if (!parentObj || !sqrChr) {
		appendage.setValid(false);
		return;
	}
	local subState = sqrChr.getSkillSubState();
	if (subState == 3) {
		if (sq_GetCurrentFrameIndex(sqrChr) >= 2) appendage.setValid(false);
	} else if (sqrChr.getState() != 221) {
		appendage.setValid(false);
	}
}



