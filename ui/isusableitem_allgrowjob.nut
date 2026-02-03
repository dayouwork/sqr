
function isUsableItem_DemonicLancer(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_ATSwordman(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_ATPriest(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_Swordman(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_Fighter(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_ATFighter(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_Gunner(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_ATGunner(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_Mage(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_ATMage(obj, itemIndex)
{
	isUsableItem_Quickitembar(obj, itemIndex);
	if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "Character/ATMage/DieHard/ap_ATMage_DieHardSlowHeal.nut")) //
	{ // �һ�� ���ο��� ���̶�� ȸ���迭 �������� �� �� �����ϴ�.
		local isRecover = sq_IsItemRecover(itemIndex);

		if(isRecover == true)
		{
			return false;
		}
		
		if(itemIndex == 8)
		{ // ������ �ձ�
			return false;
		}
	}
	return true;
}

function isUsableItem_Priest(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_Thief(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}

function isUsableItem_DemonicSwordman(obj, itemIndex)
{

	isUsableItem_Quickitembar(obj, itemIndex);
	return true;
}