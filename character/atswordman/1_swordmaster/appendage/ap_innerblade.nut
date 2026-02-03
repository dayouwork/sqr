
function sq_AddFunctionName(CQTlyRnMyBgTPH)
{
	CQTlyRnMyBgTPH.sq_AddFunctionName("proc", "proc_appendage_InnerBlade")
	CQTlyRnMyBgTPH.sq_AddFunctionName("onStart", "onStart_appendage_InnerBlade")
	CQTlyRnMyBgTPH.sq_AddFunctionName("onEnd", "onEnd_appendage_InnerBlade")
	CQTlyRnMyBgTPH.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_InnerBlade")
}

function onVaildTimeEnd_appendage_InnerBlade(CQe89mdDXcS8E)
{
	if(!CQe89mdDXcS8E) return;

	local CQXBtsPvjO = CQe89mdDXcS8E.getParent();
	local CQxF9XwdS6ZJ = CQe89mdDXcS8E.getSource();

	if(!CQxF9XwdS6ZJ || !CQXBtsPvjO) {
		CQe89mdDXcS8E.setValid(false);
		return;
	}

}

function proc_appendage_InnerBlade(CQPpPdjV7zqIu6)
{
	if(!CQPpPdjV7zqIu6)	return;
	local CQ9QxnMWqs1 = CQPpPdjV7zqIu6.getParent();
	local CQtzZpAxN4yii = CQPpPdjV7zqIu6.getSource();
	if(!CQtzZpAxN4yii || !CQ9QxnMWqs1) {
		CQPpPdjV7zqIu6.setValid(false);
		return;
	}
	
	return;
}

function onStart_appendage_InnerBlade(CQB9wLe7xq)
{
	if(!CQB9wLe7xq)	return;
	local CQvN58kOJEIz = CQB9wLe7xq.getParent();
	
	return;
}

function onEnd_appendage_InnerBlade(CQDGaYJwR2kft5)
{
	if(!CQDGaYJwR2kft5)	return;
	
	local CQRE5ii6WnG = CQDGaYJwR2kft5.getParent();
	CQRE5ii6WnG = sq_GetCNRDObjectToActiveObject(CQRE5ii6WnG);
	if(!CQRE5ii6WnG) return;
	
	if(!CQRE5ii6WnG.isMovablePos(CQRE5ii6WnG.getXPos(), CQRE5ii6WnG.getYPos()))
		sq_SimpleMoveToNearMovablePos(CQRE5ii6WnG,200);
	return;
}
