import StringTools;
function onEvent(e) 
{
	if (e.event.name != "Add Camera Zoom") return;
	var flValue1:Null<Float> = Std.parseFloat(e.event.params[0]);
	var flValue2:Null<Float> = Std.parseFloat(e.event.params[1]);
	if(Math.isNaN(flValue1)) flValue1 = null;
	if(Math.isNaN(flValue2)) flValue2 = null;

	if(FlxG.camera.zoom < 1.35) {
		if(flValue1 == null) flValue1 = 0.015;
		if(flValue2 == null) flValue2 = 0.03;

		FlxG.camera.zoom += flValue1;
		camHUD.zoom += flValue2;
	}
}