


function sq_AddFunctionName(appendage) { appendage.sq_AddFunctionName("proc", "proc_appendage_thief_novaremnant"); }





function proc_appendage_thief_novaremnant(appendage) {
	if (!appendage) return;
	local parentObj = appendage.getParent();
	local sqrChr = sq_GetCNRDObjectToSQRCharacter(appendage.getSource());
	if (!parentObj || !sqrChr || sqrChr.getSkillSubState() == 5) {
		appendage.setValid(false);
		return;
	}
}

