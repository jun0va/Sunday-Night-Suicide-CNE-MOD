import flixel.util.FlxStringUtil;
import flixel.ui.FlxBar;

public var timeBarBG:FlxSprite;
public var timeBar:FlxBar;
public var timeTxt:FunkinText;
var songLength:Float = 0;

public var camOther:HudCamera = new HudCamera();
FlxG.cameras.add(camOther, false);
camOther.bgColor = FlxColor.TRANSPARENT;

function create() {
    timeTxt = new FunkinText(0, 20, FlxG.width, "", 32);
	timeTxt.borderSize = 2;
	timeTxt.alignment = "center";
    timeTxt.alpha = 0.0001;
    timeTxt.camera = camHUD;
    if (downscroll) timeTxt.y = 7;

    timeBarBG = new FlxSprite(440, timeTxt.y + (timeTxt.height / 4)).loadGraphic(Paths.image("timeBar"));
	timeBarBG.scrollFactor.set();
    timeBarBG.alpha = 0.0001;
    timeBarBG.color = FlxColor.BLACK;
    timeBarBG.camera = camHUD;

    timeBar = new FlxBar(timeBarBG.x + 4, timeBarBG.y + 4, null, Std.int(timeBarBG.width - 8), Std.int(timeBarBG.height - 8), null,
		null, 0, 1);
	timeBar.scrollFactor.set();
	timeBar.createFilledBar(FlxColor.BLACK, FlxColor.WHITE);
    timeBar.numDivisions = 800;
    timeBar.alpha = 0.0001;
    timeBar.camera = camHUD;

    for (obj in [timeBarBG, timeBar, timeTxt])
        add(obj);
}

function postCreate() {
    for (obj in [iconP1, iconP2, scoreTxt, missesTxt, accuracyTxt, healthBar, healthBarBG])
        obj.visible = false;
    comboGroup.visible = false;
}
function onStartSong() {
	songLength = FlxG.sound.music.length;
    for (timeObj in [timeBarBG, timeBar, timeTxt])
        FlxTween.tween(timeObj, {alpha: 1}, 0.6, {ease: FlxEase.cubeInOut});
}

function postUpdate() {
    timeBar.percent = Conductor.songPosition < 0 ? 0 : (Conductor.songPosition / songLength) * 100;
    timeTxt.text = FlxStringUtil.formatTime(Math.floor((songLength - Math.max(0, Conductor.songPosition - Options.songOffset)) / 1000), false);
}