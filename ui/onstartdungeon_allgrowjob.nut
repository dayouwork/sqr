
function onStartDungeon_AllGrowJob(obj)
{
	if(sq_isPVPMode()) return;
	preloadSkill_AllGrowJob(obj);//����
}

//-------------------------------------------------------------------


function onStartDungeon_DemonicLancer(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_Swordman(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
	onStartDungeon_Swordmanauto(obj);
}

function onStartDungeon_Fighter(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_ATFighter(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_Gunner(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_ATGunner(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_Mage(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_ATMage(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_Priest(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_Thief(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}

function onStartDungeon_DemonicSwordman(obj)
{
	if (!obj) return;
	onStartDungeon_AllGrowJob(obj);
}



function onStartDungeon_Swordmanauto(obj )
{
if(!obj) return;
//�������������������
if (sq_getGrowType(obj) == 3) //�������3������
{
if (sq_GetSkillLevel(obj, 76) > 0)
{
obj.sq_IntVectClear();
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(76);//��������
obj.sq_IntVectPush(90);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(4);
obj.sq_IntVectPush(4);
obj.sq_AddSetStatePacket(13, STATE_PRIORITY_USER, true);
}
}//����������������
if (sq_getGrowType(obj) == 2) //�������2��С��
{
if (sq_GetSkillLevel(obj, 84) > 0)
{
obj.sq_IntVectClear();
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(84);//С������ˣ
obj.sq_IntVectPush(90);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(4);
obj.sq_IntVectPush(4);
obj.sq_AddSetStatePacket(13, STATE_PRIORITY_USER, true);
}
}
if (sq_getGrowType(obj) == 4) //�������4�������
{
if (sq_GetSkillLevel(obj, 47) > 0)
{
obj.sq_IntVectClear();
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(47);//����ʾ��
obj.sq_IntVectPush(90);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(0);
obj.sq_IntVectPush(4);
obj.sq_IntVectPush(4);
obj.sq_AddSetStatePacket(13, STATE_PRIORITY_USER, true);
}
}
return;
}
