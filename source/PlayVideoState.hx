package;

#if desktop
import Discord.DiscordClient;
#end
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxSubState;
import flixel.group.FlxGroup;
import flixel.FlxCamera;
import flixel.text.FlxText;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import flixel.util.FlxTimer;
import lime.net.curl.CURLCode;
import WeekData;
import openfl.utils.Assets as OpenFlAssets;

using StringTools;

#if sys
import sys.FileSystem;
#end

class PlayVideoState extends MusicBeatState
{

	public static var videoID:String = 'credits3';

	override function create()
	{
		super.create();

        startVideo(videoID);
    }

   function goToMenu(){
        LoadingState.loadAndSwitchState(new AmongStoryMenuState(), true);
		FlxG.sound.playMusic(Paths.music('freakyMenu'));
   }

	override function update(elapsed:Float)
	{
		super.update(elapsed);
	}


    public function startVideo(name:String):Void {

        var finishCallback:Void->Void;

		finishCallback = goToMenu; 
        
		#if VIDEOS_ALLOWED
		inCutscene = true;

		var filepath:String = Paths.video(name);
		#if sys
		if(!FileSystem.exists(filepath))
		#else
		if(!OpenFlAssets.exists(filepath))
		#end
		{
			FlxG.log.warn('Couldnt find video file: ' + name);
			startAndEnd();
			return;
		}

		var video:VideoSprite = new VideoSprite();
		add(video);
		video.load(filepath);
		video.play();
		video.cameras = [luaTpadCam];
		video.alpha = 1;
		video.visible = true;
		video.bitmap.onFormatSetup.add(function()
		{
			video.setGraphicSize(FlxG.width, FlxG.height);
			video.updateHitbox();
			video.screenCenter();
		});
		video.bitmap.onEndReached.add(function()
		{
			video.destroy();
			startAndEnd();
			return;
		});
		#else
		FlxG.log.warn('Platform not supported!');
		startAndEnd();
		return;
		#end
	}

	function startAndEnd()
	{
		if(endingSong)
			endSong();
		else
			startCountdown();
	}
}
