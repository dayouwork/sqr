function procAppend_AllGrowJob(obj)
{
	if(!obj) return;
	if(!CNSquirrelAppendage.sq_IsAppendAppendage(obj, "chang_qing_functions/ap_character.nut"))
		CNSquirrelAppendage.sq_AppendAppendage(obj, obj, -1, false, "chang_qing_functions/ap_character.nut", true);	
	procAppend_Quickitembar(obj);//����ձ����
	procAppend_Common(obj);//��������
	//sq_SetMyShake(obj,0,0); //�������?
	//procAppend_Font_All(obj);//����
}



function procAppend_DemonicLancer(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
}

function procAppend_ATPriest(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
}

function procAppend_Swordman(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	if (sq_getGrowType(obj) == 1) 	//����
	{
		procAppend_Flowmind_Comminterrupt(obj);//׵��������+����
		ProcMysticquip(obj);//����
	}
	if (sq_getGrowType(obj) == 2) 	//С��
	{
		procAppend_Swordman_gq(obj);//?զ����ӫ
	}
	if (sq_getGrowType(obj) == 4) 	//�����?
	{
		onProcCon_guiyinzhu(obj);//С����
	}
}

function procAppend_ATFighter(obj) {
    if (!obj) return;
    procAppend_AllGrowJob(obj);
    if (sq_getGrowType(obj) == 1) {
        FighrtillusionBomb(obj);
    }
}

function procAppend_Fighter(obj) {
    if (!obj) return;
    procAppend_AllGrowJob(obj);
    if (sq_getGrowType(obj) == 1) {
        FighrtillusionBomb(obj);
        useRangeBuff(obj);
    }
}

function procAppend_ATGunner(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	if (sq_getGrowType(obj) == 1) 	//ҳؼ�?
	{
		atgunner_doublegunhawk(obj);//ҳؼ����?
	}
	if (sq_getGrowType(obj) == 2) 	//ҳ����
	{

	}
	if (sq_getGrowType(obj) == 4) 	//ҳ���?
	{
		procAppend_NitroMotor(obj);//ҳ����������
		procAppend_photobilizer(obj);
	}
}


function procAppend_Gunner(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	if (sq_getGrowType(obj) == 1) 	//��ؼ�?
	{
		gunner_doublegunhawk(obj);//ؼ����?
	}
	if (sq_getGrowType(obj) == 2) 	//������
	{
	}
}


function procAppend_ATMage(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);

}


function procAppend_Mage(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	if (sq_getGrowType(obj) == 1) 	//���?
	{
		ElePotential(obj);//����������
	}
	if (sq_getGrowType(obj) == 2) 	//���?
	{
		useBuffSkills1(obj);//�������?
	}
	if (sq_getGrowType(obj) == 4) 	//تԳ
	{
		enable_FanZhongLi(obj);//������
	}
}


function procAppend_Priest(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	if (sq_getGrowType(obj) == 1) 	//�����?
	{
		useBuffSkills(obj);//����buff
		useRangeBuff(obj);//����BUFF
		Apocalypse(obj);//����
	}
	if (sq_getGrowType(obj) == 3) 	//��ت
	{
		onProcCon_chakraofgod(obj);//��������ݾʥ֭�����������?
		thunderbolttalisman(obj);//ݬ
		oppressiontalisman(obj);//ݬ
	}
}


function procAppend_Thief(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
	procAppend_silverstream(obj);
}


function procAppend_DemonicSwordman(obj)
{
	if(!obj) return;
	procAppend_AllGrowJob(obj);
}


function procAppend_ATSwordman(obj)
{
	if (!obj) return;
	procAppend_AllGrowJob(obj);
	return;
}







