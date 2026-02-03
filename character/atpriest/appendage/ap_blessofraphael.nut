function sq_AddFunctionName(CQN2STfLiRg)
{
	CQN2STfLiRg.sq_AddFunctionName("onSetHp", "onSetHp_appendage_BlessOfRaphael")
	CQN2STfLiRg.sq_AddFunctionName("onStart", "onStart_appendage_BlessOfRaphael")
}

function onSetHp_appendage_BlessOfRaphael(CQgKYeVEVy, CQoISArklSxR, CQ2tcNT3G)
{
	if(!CQgKYeVEVy)
		return CQoISArklSxR;

	local CQmbCh2GdWq = CQgKYeVEVy.getParent();

	if(!CQmbCh2GdWq)
		return CQoISArklSxR;

	if (CQoISArklSxR <= 0)
	{
		local CQJhrQDU = sq_GetCNRDObjectToSQRCharacter(CQmbCh2GdWq);
		if(!CQJhrQDU)
			return CQoISArklSxR;
		if(!sq_IsInBattle() || sq_GetSkill(CQJhrQDU, SKILL_BLESSOFRAPHAEL).isSealFunction())
		{
			return CQoISArklSxR;
		}
		
		local CQk47IWg17 = "character/atpriest/appendage/ap_blessofraphaelcool.nut";
		if(!CNSquirrelAppendage.sq_IsAppendAppendage(CQJhrQDU,CQk47IWg17 ))
		{
			local CQaZsVlFYe8Q = sq_GetLevelData(CQJhrQDU,SKILL_BLESSOFRAPHAEL, 3, sq_GetSkillLevel(CQJhrQDU, SKILL_BLESSOFRAPHAEL))/1000.0;
			local CQ5PTRKuL = CQJhrQDU.getHpMax();
			local CQwyKUovhkk = CQ5PTRKuL.tofloat() * CQaZsVlFYe8Q;
			CQoISArklSxR = CQwyKUovhkk.tointeger() + 1;

			CQJhrQDU.sq_IntVectClear();
			CQJhrQDU.sq_IntVectPush(4);
			CQJhrQDU.sq_IntVectPush(1);
			CQJhrQDU.sq_IntVectPush(0);
			CQJhrQDU.sq_IntVectPush(1000);
			CQJhrQDU.sq_IntVectPush(0);
			CQJhrQDU.sq_AddSetStatePacket(4, STATE_PRIORITY_USER, true);
			local CQZnTavB = CNSquirrelAppendage.sq_AppendAppendage(CQJhrQDU, CQJhrQDU, -1, false, CQk47IWg17, false);
			if (CQZnTavB != null)
			{
				CQZnTavB.sq_SetValidTime(sq_GetIntData(CQJhrQDU,SKILL_BLESSOFRAPHAEL, 1));
				CQZnTavB.setAppendCauseSkill(BUFF_CAUSE_SKILL, ENUM_CHARACTERJOB_ATPRIEST, SKILL_BLESSOFRAPHAEL, sq_GetSkillLevel(CQJhrQDU, SKILL_BLESSOFRAPHAEL));
				CNSquirrelAppendage.sq_Append(CQZnTavB, CQJhrQDU, CQJhrQDU, true);
			}
			
			
			for(local CQzjKX9A6J=1; CQzjKX9A6J<18; CQzjKX9A6J++)
			{
				if(sq_IsValidActiveStatus(CQJhrQDU, CQzjKX9A6J))
					sq_ReleaseActiveStatus(CQJhrQDU, CQzjKX9A6J);
			}

			sq_SendMessage(CQJhrQDU, OBJECT_MESSAGE_GHOST, 1, 0);
			sq_PostDelayedMessage(CQJhrQDU, OBJECT_MESSAGE_GHOST, 0, 0, 3000);
			local CQO5m9ZWmhVS = [
			                    "character/priest/effect/animation/atblessofraphael/blessofraphaelautorevivea_eff06.ani",
			                    "character/priest/effect/animation/atblessofraphael/blessofraphaelautoreviveb_eff06.ani",
			                    "character/priest/effect/animation/atblessofraphael/blessofraphaelautorevivec_eff06.ani"
			                ];
			foreach(path in CQO5m9ZWmhVS)
				sq_AddDrawOnlyAniFromParent(CQJhrQDU, path, 0 ,0 ,0);

		}
	}

	return CQoISArklSxR;
}

function onStart_appendage_BlessOfRaphael(CQ8X2bE9D)
{
	if(!CQ8X2bE9D) return;
	if(!CQ8X2bE9D.getParent())
	{
		CQ8X2bE9D.setValid(false);
		return;
	}

	local CQWAoohXzF4 = CQ8X2bE9D.getSource();
	local CQVugKNI = CQ8X2bE9D.getParent();
	local CQYUF7PzMy = sq_GetCNRDObjectToSQRCharacter(CQVugKNI);
	if(!CQYUF7PzMy) return;
	local CQSqvcw5rSA4 = sq_GetLevelData(CQYUF7PzMy,SKILL_BLESSOFRAPHAEL, 0, sq_GetSkillLevel(CQYUF7PzMy, SKILL_BLESSOFRAPHAEL));
	local CQdlDujKJ = sq_GetLevelData(CQYUF7PzMy,SKILL_BLESSOFRAPHAEL, 1, sq_GetSkillLevel(CQYUF7PzMy, SKILL_BLESSOFRAPHAEL))/10;
	local CQy8vHMQvW = sq_GetLevelData(CQYUF7PzMy,SKILL_BLESSOFRAPHAEL, 2, sq_GetSkillLevel(CQYUF7PzMy, SKILL_BLESSOFRAPHAEL))/10;

	local CQFBB4yjOXUG = CQ8X2bE9D.sq_getChangeStatus("BlessOfRaphael");
	if(!CQFBB4yjOXUG)
	{
		CQFBB4yjOXUG = CQ8X2bE9D.sq_AddChangeStatus("BlessOfRaphael",CQVugKNI, CQVugKNI, 0, 1, false, CQSqvcw5rSA4 );
		CQFBB4yjOXUG = CQ8X2bE9D.sq_AddChangeStatus("BlessOfRaphael",CQVugKNI, CQVugKNI, 0, 16, false, CQdlDujKJ );
		CQFBB4yjOXUG = CQ8X2bE9D.sq_AddChangeStatus("BlessOfRaphael",CQVugKNI, CQVugKNI, 0, 51, false, CQy8vHMQvW );
	}
	else if(CQFBB4yjOXUG)
	{
		CQFBB4yjOXUG.clearParameter();
		CQFBB4yjOXUG.addParameter(1, false, CQSqvcw5rSA4.tofloat());
		CQFBB4yjOXUG.addParameter(16, false, CQdlDujKJ.tofloat());
		CQFBB4yjOXUG.addParameter(51, false, CQy8vHMQvW.tofloat());
	}
}

