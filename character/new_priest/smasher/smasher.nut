
function onAfterSetState_priest_smasher(obj, I79rhXSflzOKbH3O, gzS2L1Zew1q3ww2wZ9q, BPYz6pzJot4MeCj)
{
 if(!obj) return;
 if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "character/new_priest/jupiter/ap_jupiter.nut"))
 {
 local kgD6i1rZQpuoY = null; 
 local OYXaUnGiVnn2XNBwLuSH = obj.sq_GetVectorData(gzS2L1Zew1q3ww2wZ9q, 0); 
 switch(OYXaUnGiVnn2XNBwLuSH)
 {
 case 0:
 kgD6i1rZQpuoY= 199;
 break;
 case 1:
 kgD6i1rZQpuoY= 200;
 break;
 case 2:
 kgD6i1rZQpuoY= 201;
 break;
 case 3:
 kgD6i1rZQpuoY= 201;
 break;
 }
 if(kgD6i1rZQpuoY != null)
 {
 obj.sq_SetCurrentAnimation(kgD6i1rZQpuoY); 
 local Qg37CcFXG3wqRQh5LyZg4l = sq_GetCurrentAnimation(obj); 
 sq_Rewind(Qg37CcFXG3wqRQh5LyZg4l); 
 if(OYXaUnGiVnn2XNBwLuSH == 3) Qg37CcFXG3wqRQh5LyZg4l.setCurrentFrameWithChildLayer(1); 
 }
 }
 else if(CNSquirrelAppendage.sq_IsAppendAppendage(obj, "appendage/character/ap_holymace.nut"))
 {
 local OYXaUnGiVnn2XNBwLuSH = obj.sq_GetVectorData(gzS2L1Zew1q3ww2wZ9q, 0); 
 switch(OYXaUnGiVnn2XNBwLuSH)
 {
 case 0:
 ChangQing_751675335_BodyHolyMace(obj, "SmasherTryGrab")
 break;
 case 1:
 ChangQing_751675335_BodyHolyMace(obj, "SmasherSuccessGrab")
 break;
 case 2:
 ChangQing_751675335_BodyHolyMace(obj, "SmasherTryGrab")
 break;
 case 3:
 ChangQing_751675335_BodyHolyMace(obj, "SmasherDash.ani")
 break;
 }
 }
}