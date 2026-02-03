function setCustomData_po_qq506807329new_swordman_24370(VmxcMOVe7k5feZzKY91, KJRVtNrOKilCAHxCZRGI)
{
 if(!VmxcMOVe7k5feZzKY91) return;
 local TGPZ1RLTCOAXDH = KJRVtNrOKilCAHxCZRGI.readDword();
 VmxcMOVe7k5feZzKY91.getVar("skill").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("skill").push_vector(TGPZ1RLTCOAXDH);
 switch(TGPZ1RLTCOAXDH) 
 {
 case 229: 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 0); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 0); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 local xmN2dafy1C3rsd4 = sq_GetCurrentAnimation(VmxcMOVe7k5feZzKY91); 
 local RP0N_hMadFr6tBPIgyz5NUfQ = (KJRVtNrOKilCAHxCZRGI.readDword()).tofloat() / 100.0; 
 xmN2dafy1C3rsd4.setImageRateFromOriginal(RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 xmN2dafy1C3rsd4.setAutoLayerWorkAnimationAddSizeRate(RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetAttackBoundingBoxSizeRate(xmN2dafy1C3rsd4, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 
 if(KJRVtNrOKilCAHxCZRGI.readBool() == true)
 {
 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_BLEEDING, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword()); 
 }
 break;
 case 231: 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 1); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 1); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local xmN2dafy1C3rsd4 = VmxcMOVe7k5feZzKY91.getCurrentAnimation(); 
 local RP0N_hMadFr6tBPIgyz5NUfQ = (KJRVtNrOKilCAHxCZRGI.readDword()).tofloat() / 100.0; 
 xmN2dafy1C3rsd4.setImageRateFromOriginal(RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 xmN2dafy1C3rsd4.setAutoLayerWorkAnimationAddSizeRate(RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetAttackBoundingBoxSizeRate(xmN2dafy1C3rsd4, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 break;
 case 230: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 1)
 {
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 4), KJRVtNrOKilCAHxCZRGI.readDword()); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(0); 
 vPH8tjxUZbBj.push_vector(0); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 local RP0N_hMadFr6tBPIgyz5NUfQ = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("rate").clear_vector(); 
 local k4sHUSbhGI8 = VmxcMOVe7k5feZzKY91.getVar("rate"); 
 k4sHUSbhGI8.push_vector(100); 
 k4sHUSbhGI8.push_vector(RP0N_hMadFr6tBPIgyz5NUfQ); 
 k4sHUSbhGI8.push_vector((RP0N_hMadFr6tBPIgyz5NUfQ - 100) / 10); 
 VmxcMOVe7k5feZzKY91.getVar().setBool(0, false); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 else if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 2)
 {
 sq_ChangeDrawLayer(VmxcMOVe7k5feZzKY91, ENUM_DRAWLAYER_BOTTOM); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 67); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 44); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 sq_SetMyShake(VmxcMOVe7k5feZzKY91, 2, 100); 
 }
 break;
 case 232: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 if(Jx8mMJ9rQtqjhVA7MTEJdz0o > 0)
 {
 sq_ChangeDrawLayer(VmxcMOVe7k5feZzKY91, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 7); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 5 + Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 }
 else 
 {
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 6); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 5); 
 }
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 
 local as6TlzLtS4fqz4 = sq_GetCurrentAnimation(VmxcMOVe7k5feZzKY91); 
 as6TlzLtS4fqz4.setSpeedRate((KJRVtNrOKilCAHxCZRGI.readDword()).tofloat()); 
 break;
 case 233: 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 8); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 10); 
 sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91), KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 case 234: 
 local IE2eCLG6yC = VmxcMOVe7k5feZzKY91.getTopCharacter();
 if(IE2eCLG6yC && IE2eCLG6yC.getState() == 234)
 {
 IE2eCLG6yC.getVar().clear_obj_vector(); 
 IE2eCLG6yC.getVar().push_obj_vector(VmxcMOVe7k5feZzKY91); 
 }
 local u1xeH25kVTG65Bjq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local gNhZJyXfeZTjgyKP_sH = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Rys419jJvBuxOqHibQoD = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local LR9l1bgNf6WWk51RaK = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local K4KuR9Otjmej329PRwR0 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 9);
 local wZ9KYXi5GYePWNv_fvo = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 10);
 local hNgwUbnodhkOK4 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 11);
 
 sq_SetCurrentAttackBonusRate(K4KuR9Otjmej329PRwR0, Rys419jJvBuxOqHibQoD);
 
 sq_SetCurrentAttackBonusRate(wZ9KYXi5GYePWNv_fvo, LR9l1bgNf6WWk51RaK);
 
 sq_SetCurrentAttackBonusRate(hNgwUbnodhkOK4, LR9l1bgNf6WWk51RaK);
 switch(u1xeH25kVTG65Bjq)
 {
 case 2: 
 local aOjNyk9RC_Il5RAuYaIp3 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Mq8d_PgrcLbqaiBm3 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local isxw_4zYR9FfqSAOAuJXlkt = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_STUN, aOjNyk9RC_Il5RAuYaIp3, Mq8d_PgrcLbqaiBm3, isxw_4zYR9FfqSAOAuJXlkt); 
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_STUN, aOjNyk9RC_Il5RAuYaIp3, Mq8d_PgrcLbqaiBm3, isxw_4zYR9FfqSAOAuJXlkt); 
 sq_SetChangeStatusIntoAttackInfo(hNgwUbnodhkOK4, 0, ACTIVESTATUS_STUN, aOjNyk9RC_Il5RAuYaIp3, Mq8d_PgrcLbqaiBm3, isxw_4zYR9FfqSAOAuJXlkt); 
 break;
 case 5: 
 local QJVCplp6uHqP0Fw3Za5y = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local uODkEnIPqhP6FI98 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local lwJU7sW0IB5D08s_ud = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local oxICEg6hlRt = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_LIGHTNING, QJVCplp6uHqP0Fw3Za5y, uODkEnIPqhP6FI98, oxICEg6hlRt, lwJU7sW0IB5D08s_ud); 
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_LIGHTNING, QJVCplp6uHqP0Fw3Za5y, uODkEnIPqhP6FI98, oxICEg6hlRt, lwJU7sW0IB5D08s_ud); 
 sq_SetChangeStatusIntoAttackInfo(hNgwUbnodhkOK4, 0, ACTIVESTATUS_LIGHTNING, QJVCplp6uHqP0Fw3Za5y, uODkEnIPqhP6FI98, oxICEg6hlRt, lwJU7sW0IB5D08s_ud); 
 break;
 case 1: 
 local wCsMChS0dwj = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local YEB9if6va1M3Yuro0B9fzK3 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local P9kQcdDM4Dp0kB84bOD_Vi = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Owz0h12lAn5x7V = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_BLEEDING, wCsMChS0dwj, YEB9if6va1M3Yuro0B9fzK3, Owz0h12lAn5x7V, P9kQcdDM4Dp0kB84bOD_Vi); 
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_BLEEDING, wCsMChS0dwj, YEB9if6va1M3Yuro0B9fzK3, Owz0h12lAn5x7V, P9kQcdDM4Dp0kB84bOD_Vi); 
 sq_SetChangeStatusIntoAttackInfo(hNgwUbnodhkOK4, 0, ACTIVESTATUS_BLEEDING, wCsMChS0dwj, YEB9if6va1M3Yuro0B9fzK3, Owz0h12lAn5x7V, P9kQcdDM4Dp0kB84bOD_Vi); 
 break;
 }
 VmxcMOVe7k5feZzKY91.getVar().setBool(0, KJRVtNrOKilCAHxCZRGI.readBool()); 
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector();
 VmxcMOVe7k5feZzKY91.getVar().push_vector(u1xeH25kVTG65Bjq); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(gNhZJyXfeZTjgyKP_sH); 
 break;
 case 235: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 13); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 27); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 case 2:
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 12); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, sq_getRandom(20, 26)); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local MeIYxq7i97_RZ3NWfS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 if(MeIYxq7i97_RZ3NWfS == 1) 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_BLEEDING, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword()); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(VmxcMOVe7k5feZzKY91.getZPos()); 
 break;
 case 3:
 break;
 }
 break;
 case 236: 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 14), KJRVtNrOKilCAHxCZRGI.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 55), KJRVtNrOKilCAHxCZRGI.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 56), KJRVtNrOKilCAHxCZRGI.readDword());
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 237: 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 15); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 29); 
 local YGVK5ia_4k6kjhD_H = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local VNwsA_ZIqKZsHpe6sF1 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetCurrentAttackBonusRate(sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91), VNwsA_ZIqKZsHpe6sF1); 
 local xmN2dafy1C3rsd4 = VmxcMOVe7k5feZzKY91.getCurrentAnimation();
 local RP0N_hMadFr6tBPIgyz5NUfQ = YGVK5ia_4k6kjhD_H.tofloat() / 100.0; 
 xmN2dafy1C3rsd4.setImageRateFromOriginal(RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 xmN2dafy1C3rsd4.setAutoLayerWorkAnimationAddSizeRate(RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetAttackBoundingBoxSizeRate(xmN2dafy1C3rsd4, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 break;
 case 238: 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 16); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 30); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local criI2peuluq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local yUMV0pMq_Si9 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local hnGBKnNyL4Fu7MMOUSKDm = KJRVtNrOKilCAHxCZRGI.readDword(); 
 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(criI2peuluq); 
 vPH8tjxUZbBj.push_vector(yUMV0pMq_Si9); 
 vPH8tjxUZbBj.push_vector(hnGBKnNyL4Fu7MMOUSKDm); 
 
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 break;
 case 239: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 {
 
 local B1x6KIDkK8 = sq_flashScreen(VmxcMOVe7k5feZzKY91, 500, 99990, 0, 110, sq_RGB(0, 0, 0), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM);
 VmxcMOVe7k5feZzKY91.getVar("flashobj").clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("flashobj").push_obj_vector(B1x6KIDkK8); 
 }
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 18), KJRVtNrOKilCAHxCZRGI.readDword());
 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 3: 
 local y76DTcPDwSzo7Efrl = KJRVtNrOKilCAHxCZRGI.readDword(); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 19), KJRVtNrOKilCAHxCZRGI.readDword());
 sq_SetAttackInfoForceHitStunTime(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 19), y76DTcPDwSzo7Efrl); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 20), KJRVtNrOKilCAHxCZRGI.readDword());
 sq_SetAttackInfoForceHitStunTime(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 20), y76DTcPDwSzo7Efrl); 
 local lnP7GqMKpJc5 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(lnP7GqMKpJc5); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 }
 break;
 case 240: 
 local IE2eCLG6yC = VmxcMOVe7k5feZzKY91.getTopCharacter(); 
 if(IE2eCLG6yC && VmxcMOVe7k5feZzKY91.isMyControlObject())
 {
 local B1x6KIDkK8 = IE2eCLG6yC.getVar("flashobj").get_obj_vector(0); 
 VmxcMOVe7k5feZzKY91.getVar("flashobj").clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("flashobj").push_obj_vector(B1x6KIDkK8); 
 sq_flashScreen(VmxcMOVe7k5feZzKY91, 0, 100, 50, 100, sq_RGB(255, 255, 255), GRAPHICEFFECT_NONE, ENUM_DRAWLAYER_BOTTOM); 
 sq_SetMyShake(VmxcMOVe7k5feZzKY91, 8, 150); 
 }
 local GMpVGGeXu6Uec7RRRzf0 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local j5dsVGFT23o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local yr0jYe_8v8VSTnCXmJnhpmzZ = KJRVtNrOKilCAHxCZRGI.readDword(); 
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 36); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 21); 
 local RP0N_hMadFr6tBPIgyz5NUfQ = GMpVGGeXu6Uec7RRRzf0.tofloat() / 100.0; 
 local xmN2dafy1C3rsd4 = sq_GetCurrentAnimation(VmxcMOVe7k5feZzKY91); 
 xmN2dafy1C3rsd4.setImageRateFromOriginal(RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 xmN2dafy1C3rsd4.setAutoLayerWorkAnimationAddSizeRate(RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetAttackBoundingBoxSizeRate(xmN2dafy1C3rsd4, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, j5dsVGFT23o); 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 22), yr0jYe_8v8VSTnCXmJnhpmzZ); 
 break;
 case 241: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 1) 
 {
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 40); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 26); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local LpLHQMpEpE2z9EurBjUpmft = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local tYA9vBtsColV1FqdCoXM = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local VNnnUuOt3sz4wPVt = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local tffImK9se9yo = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_CURSE, LpLHQMpEpE2z9EurBjUpmft, tYA9vBtsColV1FqdCoXM, VNnnUuOt3sz4wPVt, tffImK9se9yo, tffImK9se9yo, tffImK9se9yo, tffImK9se9yo); 
 
 VmxcMOVe7k5feZzKY91.setTimeEvent(0, KJRVtNrOKilCAHxCZRGI.readDword(), 0, false); 
 sq_SetMyShake(VmxcMOVe7k5feZzKY91, 2, 3500); 
 }
 else if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 2) 
 {
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 23), KJRVtNrOKilCAHxCZRGI.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 24), KJRVtNrOKilCAHxCZRGI.readDword());
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 25), KJRVtNrOKilCAHxCZRGI.readDword());
 local gzyyqOwEJUb6KNM = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local L3t7AebRSd6gex6lVT40HV = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local s3muIKQOZqxd60wY4V = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local QHWFhdQ5wrZM2Zc14wV = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(gzyyqOwEJUb6KNM); 
 vPH8tjxUZbBj.push_vector(L3t7AebRSd6gex6lVT40HV); 
 vPH8tjxUZbBj.push_vector(s3muIKQOZqxd60wY4V); 
 vPH8tjxUZbBj.push_vector(QHWFhdQ5wrZM2Zc14wV); 
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 242: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 27); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local s2oYgkTvXNd8 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local dOxUb7Mi8uW2LWpl4f = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local E1qbgQweFOMNxow95nfwZF = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local rDIEbKa3HWvWn4w55sVemq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_LIGHTNING, s2oYgkTvXNd8, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq); 
 local uAUkrCIwMSq6SO = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.setTimeEvent(0, uAUkrCIwMSq6SO, 0, false); 
 local OdlYqfNOR5CzoKNWoXlmZKh6 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.setTimeEvent(1, OdlYqfNOR5CzoKNWoXlmZKh6, 1, false); 
 local uhnJgMjf8ImP = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(s2oYgkTvXNd8); 
 vPH8tjxUZbBj.push_vector(dOxUb7Mi8uW2LWpl4f); 
 vPH8tjxUZbBj.push_vector(E1qbgQweFOMNxow95nfwZF); 
 vPH8tjxUZbBj.push_vector(rDIEbKa3HWvWn4w55sVemq); 
 vPH8tjxUZbBj.push_vector(uhnJgMjf8ImP); 
 VmxcMOVe7k5feZzKY91.getVar().clear_obj_vector(); 
 
 local Xy6c5qqgLgXvhKG3 = VmxcMOVe7k5feZzKY91.getXPos();
 local AO4bIvD7t2ZEggMMA9GyG = VmxcMOVe7k5feZzKY91.getYPos();
 local fwRoxpFSt0XnJaZ = VmxcMOVe7k5feZzKY91.getZPos();
 local pAafL7oDz_VbYO0GMazXXg1 = 300; 
 local lzHLPJnT5KN4Clc8Z = 90; 
 local Kcfy5b05mvL0_GOL1goj2E = 50; 
 local hlHAVZbJa_2mb66f = VmxcMOVe7k5feZzKY91.getObjectManager(); 
 for(local ZRi1F5Kqd3j6Jz = 0; ZRi1F5Kqd3j6Jz < hlHAVZbJa_2mb66f.getCollisionObjectNumber(); ZRi1F5Kqd3j6Jz++)
 {
 local a25GiG4e1Ib0NtwDV00njs = hlHAVZbJa_2mb66f.getCollisionObject(ZRi1F5Kqd3j6Jz); 
 if(a25GiG4e1Ib0NtwDV00njs
 && a25GiG4e1Ib0NtwDV00njs.isObjectType(OBJECTTYPE_ACTIVE)
 && VmxcMOVe7k5feZzKY91.isEnemy(a25GiG4e1Ib0NtwDV00njs)
 && a25GiG4e1Ib0NtwDV00njs.isInDamagableState(VmxcMOVe7k5feZzKY91)
 && sq_Abs(a25GiG4e1Ib0NtwDV00njs.getXPos() - Xy6c5qqgLgXvhKG3) <= pAafL7oDz_VbYO0GMazXXg1
 && sq_Abs(a25GiG4e1Ib0NtwDV00njs.getYPos() - AO4bIvD7t2ZEggMMA9GyG) <= lzHLPJnT5KN4Clc8Z
 && sq_Abs(a25GiG4e1Ib0NtwDV00njs.getZPos() - fwRoxpFSt0XnJaZ) <= Kcfy5b05mvL0_GOL1goj2E)
 {
 local QfNmQJ7Pxbrdx0o6 = sq_GetCNRDObjectToActiveObject(a25GiG4e1Ib0NtwDV00njs); 
 
 if(QfNmQJ7Pxbrdx0o6 && !QfNmQJ7Pxbrdx0o6.isDead())
 {
 
 if(CNSquirrelAppendage.sq_IsAppendAppendage(QfNmQJ7Pxbrdx0o6, "character/swordman/indaramang/ap_indaramang.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(QfNmQJ7Pxbrdx0o6, "character/swordman/indaramang/ap_indaramang.nut");
 
 
 CNSquirrelAppendage.sq_AppendAppendage(QfNmQJ7Pxbrdx0o6, VmxcMOVe7k5feZzKY91, 242, true, "character/swordman/indaramang/ap_indaramang.nut", true);
 vPH8tjxUZbBj.push_obj_vector(QfNmQJ7Pxbrdx0o6); 
 }
 }
 }
 VmxcMOVe7k5feZzKY91.getVar().setBool(0, true); 
 break;
 case 2:
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 41); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 28); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_LIGHTNING, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword()); 
 local RP0N_hMadFr6tBPIgyz5NUfQ = KJRVtNrOKilCAHxCZRGI.readFloat(); 
 local xmN2dafy1C3rsd4 = sq_GetCurrentAnimation(VmxcMOVe7k5feZzKY91); 
 xmN2dafy1C3rsd4.setImageRateFromOriginal(RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 xmN2dafy1C3rsd4.setAutoLayerWorkAnimationAddSizeRate(RP0N_hMadFr6tBPIgyz5NUfQ); 
 sq_SetAttackBoundingBoxSizeRate(xmN2dafy1C3rsd4, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ, RP0N_hMadFr6tBPIgyz5NUfQ); 
 break;
 }
 break;
 case 243: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 0:
 local HO3OBbV0DkalhDp5AQRrr32G = VmxcMOVe7k5feZzKY91.getParent(); 
 VmxcMOVe7k5feZzKY91.setMapFollowParent(HO3OBbV0DkalhDp5AQRrr32G); 
 VmxcMOVe7k5feZzKY91.setMapFollowType(1); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 VmxcMOVe7k5feZzKY91.getVar("moveObj").clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("moveObj").push_obj_vector(HO3OBbV0DkalhDp5AQRrr32G); 
 
 VmxcMOVe7k5feZzKY91.getVar("moveObj").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("moveObj").push_vector(HO3OBbV0DkalhDp5AQRrr32G.getXPos()); 
 VmxcMOVe7k5feZzKY91.getVar("moveObj").push_vector(HO3OBbV0DkalhDp5AQRrr32G.getYPos()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 1:
 VmxcMOVe7k5feZzKY91.getVar("move").clear_vector(); 
 local sPTe665OxNJiki5qJcZ4 = VmxcMOVe7k5feZzKY91.getVar("move"); 
 sPTe665OxNJiki5qJcZ4.push_vector(VmxcMOVe7k5feZzKY91.getXPos()); 
 sPTe665OxNJiki5qJcZ4.push_vector(VmxcMOVe7k5feZzKY91.getYPos()); 
 sPTe665OxNJiki5qJcZ4.push_vector(VmxcMOVe7k5feZzKY91.getZPos()); 
 sPTe665OxNJiki5qJcZ4.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 sPTe665OxNJiki5qJcZ4.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 
 local WQby1cEtOPYtMPHi = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local PstSVHzHppn3gnqSoO86B5 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local dOxUb7Mi8uW2LWpl4f = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local E1qbgQweFOMNxow95nfwZF = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local rDIEbKa3HWvWn4w55sVemq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local K4KuR9Otjmej329PRwR0 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 29); 
 local wZ9KYXi5GYePWNv_fvo = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 30); 
 sq_SetCurrentAttackBonusRate(K4KuR9Otjmej329PRwR0, WQby1cEtOPYtMPHi);
 sq_SetCurrentAttackBonusRate(wZ9KYXi5GYePWNv_fvo, WQby1cEtOPYtMPHi);
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq);
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq);
 VmxcMOVe7k5feZzKY91.setCustomRotate(true, KJRVtNrOKilCAHxCZRGI.readFloat()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2:
 local WQby1cEtOPYtMPHi = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local ivPN5IHe8KvOg = KJRVtNrOKilCAHxCZRGI.readDword(); 
 
 local K4KuR9Otjmej329PRwR0 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 29); 
 local wZ9KYXi5GYePWNv_fvo = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 30); 
 sq_SetCurrentAttackBonusRate(K4KuR9Otjmej329PRwR0, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackBonusRate(wZ9KYXi5GYePWNv_fvo, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local PstSVHzHppn3gnqSoO86B5 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local dOxUb7Mi8uW2LWpl4f = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local E1qbgQweFOMNxow95nfwZF = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local rDIEbKa3HWvWn4w55sVemq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq);
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq);
 VmxcMOVe7k5feZzKY91.getVar("move").clear_vector(); 
 local sPTe665OxNJiki5qJcZ4 = VmxcMOVe7k5feZzKY91.getVar("move"); 
 sPTe665OxNJiki5qJcZ4.push_vector(VmxcMOVe7k5feZzKY91.getZPos()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 3:
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 46); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 31); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_LIGHTNING, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 case 4:
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 47); 
 sq_SetCurrentAttackInfoFromCustomIndex(VmxcMOVe7k5feZzKY91, 32); 
 local Bmu0xrsK_wR = sq_GetCurrentAttackInfo(VmxcMOVe7k5feZzKY91); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_LIGHTNING, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 }
 VmxcMOVe7k5feZzKY91.getVar("addRate").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("addRate").push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 case 244: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 1)
 {
 local K4KuR9Otjmej329PRwR0 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 33); 
 local wZ9KYXi5GYePWNv_fvo = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 34); 
 local hNgwUbnodhkOK4 = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 35); 
 local JxaOHbNQkjgD_IE5xf = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 36); 
 sq_SetCurrentAttackBonusRate(K4KuR9Otjmej329PRwR0, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackBonusRate(wZ9KYXi5GYePWNv_fvo, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackBonusRate(hNgwUbnodhkOK4, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackBonusRate(JxaOHbNQkjgD_IE5xf, KJRVtNrOKilCAHxCZRGI.readDword()); 
 local PstSVHzHppn3gnqSoO86B5 = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local dOxUb7Mi8uW2LWpl4f = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local E1qbgQweFOMNxow95nfwZF = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local rDIEbKa3HWvWn4w55sVemq = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetChangeStatusIntoAttackInfo(K4KuR9Otjmej329PRwR0, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq); 
 sq_SetChangeStatusIntoAttackInfo(wZ9KYXi5GYePWNv_fvo, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq); 
 sq_SetChangeStatusIntoAttackInfo(hNgwUbnodhkOK4, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq); 
 sq_SetChangeStatusIntoAttackInfo(JxaOHbNQkjgD_IE5xf, 0, ACTIVESTATUS_LIGHTNING, PstSVHzHppn3gnqSoO86B5, dOxUb7Mi8uW2LWpl4f, E1qbgQweFOMNxow95nfwZF, rDIEbKa3HWvWn4w55sVemq); 
 VmxcMOVe7k5feZzKY91.getVar("addRate").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("addRate").push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 else if(Jx8mMJ9rQtqjhVA7MTEJdz0o == 2)
 {
 vPH8tjxUZbBj.push_vector(VmxcMOVe7k5feZzKY91.getXPos()); 
 vPH8tjxUZbBj.push_vector(VmxcMOVe7k5feZzKY91.getYPos()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 }
 break;
 case 246: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 37), KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 2:
 
 local HO3OBbV0DkalhDp5AQRrr32G = VmxcMOVe7k5feZzKY91.getParent(); 
 if(HO3OBbV0DkalhDp5AQRrr32G)
 if(CNSquirrelAppendage.sq_IsAppendAppendage(HO3OBbV0DkalhDp5AQRrr32G, "character/swordman/handlingsword/ap_handlingsword_buff.nut"))
 CNSquirrelAppendage.sq_RemoveAppendage(HO3OBbV0DkalhDp5AQRrr32G, "character/swordman/handlingsword/ap_handlingsword_buff.nut"); 
 local Rys419jJvBuxOqHibQoD = KJRVtNrOKilCAHxCZRGI.readDword(); 
 vPH8tjxUZbBj.push_vector(Rys419jJvBuxOqHibQoD); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 38), Rys419jJvBuxOqHibQoD); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 3:
 setCurrentAnimationFromCutomIndex(VmxcMOVe7k5feZzKY91, 60); 
 local Rys419jJvBuxOqHibQoD = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 39); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, Rys419jJvBuxOqHibQoD); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 40), Rys419jJvBuxOqHibQoD); 
 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 41), KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 }
 break;
 case 47: 
 local K803BPV7ie1q = KJRVtNrOKilCAHxCZRGI.readBool(); 
 local CRtEFM0v2PhRrEltuD3mC = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local OgtcB9lypipUyNgWddTR = 42; 
 local cWjA6zX0jNEHwMKgi2L3D = 61 + CRtEFM0v2PhRrEltuD3mC; 
 if(K803BPV7ie1q == true) 
 {
 OgtcB9lypipUyNgWddTR = 43; 
 cWjA6zX0jNEHwMKgi2L3D = 64 + CRtEFM0v2PhRrEltuD3mC; 
 }
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, OgtcB9lypipUyNgWddTR); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(cWjA6zX0jNEHwMKgi2L3D); 
 VmxcMOVe7k5feZzKY91.setTimeEvent(0, 50, 1, false); 
 break;
 case 247: 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 local vPH8tjxUZbBj = VmxcMOVe7k5feZzKY91.getVar(); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 vPH8tjxUZbBj.push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackBonusRate(sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 45), KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 67: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/weaponcomboheavywind/ura_ls_wind_05.ani")); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 46); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 break;
 case 2:
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/weaponshortswordsub/short_new_01_wave.ani")); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 47); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 sq_SetVelocity(VmxcMOVe7k5feZzKY91, 0, sq_GetDistancePos(0, VmxcMOVe7k5feZzKY91.getDirection(), 100).tofloat());
 break;
 case 3:
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/weaponshortswordsub/short_new_03_wave.ani")); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 47); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 sq_SetVelocity(VmxcMOVe7k5feZzKY91, 0, sq_GetDistancePos(0, VmxcMOVe7k5feZzKY91.getDirection(), 100).tofloat());
 break;
 }
 break;
 case 248: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1: 
 local tUtO0t9hbnAOS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/state_of_limit_backstep_01.ani")); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 48); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, tUtO0t9hbnAOS); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 VmxcMOVe7k5feZzKY91.sq_SetMoveParticle("particle/stateoflimit.ptl", 0.0, 0.0); 
 sq_SetSpeedToMoveParticle(VmxcMOVe7k5feZzKY91, 0, 700); 
 break;
 case 2: 
 local tUtO0t9hbnAOS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/state_of_limit_crash_05.ani")); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 49); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, tUtO0t9hbnAOS); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 break;
 case 3: 
 local tUtO0t9hbnAOS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 50); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, tUtO0t9hbnAOS); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(VmxcMOVe7k5feZzKY91.getXPos()); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(VmxcMOVe7k5feZzKY91.getYPos()); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 if(VmxcMOVe7k5feZzKY91.isMyControlObject())
 VmxcMOVe7k5feZzKY91.addSetStatePacket(10, null, STATE_PRIORITY_AUTO, false, ""); 
 break;
 case 4: 
 local tUtO0t9hbnAOS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 51); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, tUtO0t9hbnAOS); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/illusionslash/state_of_limit_illusion_wind_meele_0" + sq_getRandom(0, 3).tostring() + ".ani")); 
 VmxcMOVe7k5feZzKY91.sq_SetMoveParticle("particle/illusionslashmelee.ptl", 0.0, 0.0);
 break;
 case 5: 
 sq_ChangeDrawLayer(VmxcMOVe7k5feZzKY91, ENUM_DRAWLAYER_BOTTOM); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 52); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 local so0vEKYmE_2v = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/illusionslashsub/1_shockwave_dodge.ani");
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(so0vEKYmE_2v); 
 sq_CreateDrawOnlyObject(VmxcMOVe7k5feZzKY91, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/illusionslashsub/2_ground_dodge .ani", ENUM_DRAWLAYER_NORMAL, true);
 sq_CreateDrawOnlyObject(VmxcMOVe7k5feZzKY91, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/illusionslashsub/3_sword_dodge.ani", ENUM_DRAWLAYER_NORMAL, true);
 sq_CreateDrawOnlyObject(VmxcMOVe7k5feZzKY91, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/illusionslashsub/4_attackt_dodge.ani", ENUM_DRAWLAYER_NORMAL, true);
 sq_CreateDrawOnlyObject(VmxcMOVe7k5feZzKY91, "passiveobject/script_sqr_nut_qq506807329/swordman/animation/illusionslashsub/5_light_dodge.ani", ENUM_DRAWLAYER_NORMAL, true);
 sq_CreateParticle("passiveobject/script_sqr_nut_qq506807329/swordman/particle/illusionslashsub.ptl", VmxcMOVe7k5feZzKY91, 0, 0, 10, true, 0, 0, 1);
 break;
 case 6: 
 local MeIYxq7i97_RZ3NWfS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local tj5TgeozxS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar().clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(tj5TgeozxS); 
 VmxcMOVe7k5feZzKY91.getVar().push_vector(MeIYxq7i97_RZ3NWfS); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 53); 
 switch(MeIYxq7i97_RZ3NWfS)
 {
 case 0: 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_HOLD, KJRVtNrOKilCAHxCZRGI.readDword(), 85, KJRVtNrOKilCAHxCZRGI.readDword());
 break;
 case 1: 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_BLEEDING, KJRVtNrOKilCAHxCZRGI.readDword(), 85, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword());
 break;
 case 2: 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_STUN, KJRVtNrOKilCAHxCZRGI.readDword(), 85, KJRVtNrOKilCAHxCZRGI.readDword());
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 case 3: 
 break;
 case 5: 
 sq_SetChangeStatusIntoAttackInfo(Bmu0xrsK_wR, 0, ACTIVESTATUS_LIGHTNING, KJRVtNrOKilCAHxCZRGI.readDword(), 85, KJRVtNrOKilCAHxCZRGI.readDword(), KJRVtNrOKilCAHxCZRGI.readDword());
 VmxcMOVe7k5feZzKY91.getVar().push_vector(KJRVtNrOKilCAHxCZRGI.readDword()); 
 break;
 }
 local WmBZMiisRdh7NX0DRi = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local kezxtkufJfrDtjn_ieAs1uzM = KJRVtNrOKilCAHxCZRGI.readDword(); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, WmBZMiisRdh7NX0DRi); 
 sq_SetAttackInfoForceHitStunTime(Bmu0xrsK_wR, kezxtkufJfrDtjn_ieAs1uzM); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 local so0vEKYmE_2v = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/meteorsword/bigswordboom" + tj5TgeozxS.tostring() + "_sword_inner.ani");
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(so0vEKYmE_2v); 
 VmxcMOVe7k5feZzKY91.getVar().setBool(0, false); 
 break;
 case 7: 
 local MeIYxq7i97_RZ3NWfS = KJRVtNrOKilCAHxCZRGI.readDword(); 
 local Bmu0xrsK_wR = sq_GetCustomAttackInfo(VmxcMOVe7k5feZzKY91, 54); 
 sq_SetCurrentAttackBonusRate(Bmu0xrsK_wR, KJRVtNrOKilCAHxCZRGI.readDword()); 
 sq_SetCurrentAttackInfo(VmxcMOVe7k5feZzKY91, Bmu0xrsK_wR); 
 local so0vEKYmE_2v = null; 
 if(MeIYxq7i97_RZ3NWfS == 2) 
 so0vEKYmE_2v = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/chargecrash/damage-back.ani");
 else if(MeIYxq7i97_RZ3NWfS == 5) 
 so0vEKYmE_2v = sq_CreateAnimation("", "passiveobject/script_sqr_nut_qq506807329/swordman/animation/stateoflimit/meteorsword/lightswordshockwave.ani");
 VmxcMOVe7k5feZzKY91.setCurrentAnimation(so0vEKYmE_2v); 
 break;
 }
 break;
 case 85: 
 local Jx8mMJ9rQtqjhVA7MTEJdz0o = KJRVtNrOKilCAHxCZRGI.readDword(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").clear_vector(); 
 VmxcMOVe7k5feZzKY91.getVar("subType").push_vector(Jx8mMJ9rQtqjhVA7MTEJdz0o); 
 switch(Jx8mMJ9rQtqjhVA7MTEJdz0o)
 {
 case 1:
 local HO3OBbV0DkalhDp5AQRrr32G = VmxcMOVe7k5feZzKY91.getParent(); 
 if(HO3OBbV0DkalhDp5AQRrr32G)
 {
 VmxcMOVe7k5feZzKY91.setCurrentPos(HO3OBbV0DkalhDp5AQRrr32G.getXPos(), HO3OBbV0DkalhDp5AQRrr32G.getYPos(), HO3OBbV0DkalhDp5AQRrr32G.getZPos()); 
 sq_moveWithParent(HO3OBbV0DkalhDp5AQRrr32G, VmxcMOVe7k5feZzKY91); 
 }
 VmxcMOVe7k5feZzKY91.getVar("aniobj").clear_obj_vector(); 
 VmxcMOVe7k5feZzKY91.getVar().setBool(0, false); 
 break;
 }
 break;
 }
} 

 

