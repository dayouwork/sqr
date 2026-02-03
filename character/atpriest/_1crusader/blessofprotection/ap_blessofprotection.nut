function sq_AddFunctionName(CQPznM84g)
{
	CQPznM84g.sq_AddFunctionName("onStart", "onStart_appendage_BlessOfProtection")
	CQPznM84g.sq_AddFunctionName("onApplyHpDamage", "onApplyHpDamage_appendage_BlessOfProtection")
	CQPznM84g.sq_AddFunctionName("onVaildTimeEnd", "onVaildTimeEnd_appendage_BlessOfProtection")
	CQPznM84g.sq_AddFunctionName("onStartMap", "onStartMap_appendage_BlessOfProtection")
	CQPznM84g.sq_AddFunctionName("proc", "proc_appendage_BlessOfProtection")
}


function onStart_appendage_BlessOfProtection(CQ99MjIJtWw)
{
    if(!CQ99MjIJtWw) return;
    local CQtNyQqp = CQ99MjIJtWw.getSource();
    local CQBMdOghUl = CQ99MjIJtWw.getParent();
    if(!CQBMdOghUl || !CQtNyQqp)
    {
        CQ99MjIJtWw.setValid(false);
        return;
    }
    if(!CQtNyQqp) return;
	
    local CQvHyBB1VedZ = "character/priest/effect/animation/atblessofprotection/guard/guard_loop.ani";

    destroyObjectByVar(CQBMdOghUl, "atblessofprotectionPool");
    local CQDadROol = sq_AddDrawOnlyAniFromParent(CQBMdOghUl, CQvHyBB1VedZ, 0, 1, 65);
    sq_moveWithParent(CQBMdOghUl, CQDadROol);
    CQBMdOghUl.getVar("atblessofprotectionPool").push_obj_vector(CQDadROol);
}

function proc_appendage_BlessOfProtection(CQReAmwbpkl)
{
    if(!CQReAmwbpkl)	return;
    local CQicxa4f = CQReAmwbpkl.getParent();
    if(!CQicxa4f)
    {
        CQReAmwbpkl.setValid(false);
        return;
    }

    local CQ1fXXGDwJ = "character/atpriest/_1crusader/holylight/ap_holylight.nut";
    local CQU1edytHhNR = 1.0;
    if(CNSquirrelAppendage.sq_IsAppendAppendage(CQicxa4f, CQ1fXXGDwJ))
    {
        local CQHJ6bxcY = CNSquirrelAppendage.sq_GetAppendage(CQicxa4f, CQ1fXXGDwJ);
        CQU1edytHhNR = 1.0 + CQHJ6bxcY.getVar().get_vector(0) * 0.01;
    }

    local CQjIap5VIN6 = CQReAmwbpkl.getVar("info").get_vector(1)*CQU1edytHhNR;
	local CQEW5LHP = CQReAmwbpkl.getVar("info").get_vector(2)*CQU1edytHhNR;
	local CQ4va7neyy = CQReAmwbpkl.getVar("info").get_vector(3)*CQU1edytHhNR;
	local CQQgkYd7XVDa = CQReAmwbpkl.getVar("info").get_vector(4)*CQU1edytHhNR;
	local CQL3JiXZm = CQReAmwbpkl.getVar("info").get_vector(5)*CQU1edytHhNR;
	local CQlLUHsaDWZ = CQReAmwbpkl.getVar("info").get_vector(6)*CQU1edytHhNR;
    local CQIO15mT = CQReAmwbpkl.sq_getChangeStatus("BlessOfProtection");
    if(!CQIO15mT)
    {
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 13, false, CQjIap5VIN6.tointeger() );
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 48, false, CQEW5LHP.tointeger() );
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 5, false, CQ4va7neyy.tointeger() );
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 32, false, CQQgkYd7XVDa.tointeger());
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 3, false, CQL3JiXZm.tointeger());
        CQIO15mT = CQReAmwbpkl.sq_AddChangeStatus("BlessOfProtection", CQicxa4f, CQicxa4f, 0, 2, false, CQlLUHsaDWZ.tointeger() );
    }
    else if(CQIO15mT)
    {
        CQIO15mT.clearParameter();
        CQIO15mT.addParameter(13, false, CQjIap5VIN6.tofloat());
        CQIO15mT.addParameter(48, false, CQEW5LHP.tofloat());
        CQIO15mT.addParameter(5, false, CQ4va7neyy.tofloat());
        CQIO15mT.addParameter(32, false, CQQgkYd7XVDa.tofloat());
        CQIO15mT.addParameter(3, false, CQL3JiXZm.tofloat());
        CQIO15mT.addParameter(2, false, CQlLUHsaDWZ.tofloat());
    }
    return;
}

function onVaildTimeEnd_appendage_BlessOfProtection(CQ7tizR4El)
{
	if(!CQ7tizR4El)
		return;

	local CQcbRtSHNauV = CQ7tizR4El.getParent();
	local CQAhiFrmxL9 = CQ7tizR4El.getSource();

	if(!CQcbRtSHNauV) {
		CQ7tizR4El.setValid(false);
		return;
	}
	destroyObjectByVar(CQcbRtSHNauV, "atblessofprotectionPool");
	local CQdjf2Th = "character/priest/effect/animation/atblessofprotection/guard/guard_end.ani";
	sq_AddDrawOnlyAniFromParent(CQcbRtSHNauV, CQdjf2Th, 0 , 1, 65);
	
}

function onStartMap_appendage_BlessOfProtection(CQy5ST2GRp)
{
	if(!CQy5ST2GRp) return;
	onStart_appendage_BlessOfProtection(CQy5ST2GRp);
}



