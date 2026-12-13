# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
class_name MusicManager
extends JObject

const jinterfaces_MusicManager = " "
const jclassname_MusicManager = "org.allbinary.media.audio.music.MusicManager"
var PLAY = "Play "
var FOR = " for: "
var commonStrings = null
var musicStrings = null
var commonStateStrings = null
var basicArrayListUtil = null
var resourceUtil = null
var androidServicesUtil = null
var gameTickTimeDelayHelper = null
var timeDelayHelper = null
var timeDelayHelper2 = null
var songList = null
var currentSongSound = null
var nextSongSound = null
var leftVolume = 100
var rightVolume = 100
var musicServiceClass = null
var currentIntent = null

func jfields_MusicManager():
    self.commonStrings = CommonStrings.getInstance_0()
    self.musicStrings = MusicStrings.getInstance_0()
    self.commonStateStrings = CommonStateStrings.getInstance_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    self.resourceUtil = ResourceUtil.getInstance_0()
    self.androidServicesUtil = AndroidServicesUtil.getInstance_0()
    self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(0)
    self.timeDelayHelper2 = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1200)
    self.currentSongSound = NoSound.getInstance_0()
    self.nextSongSound = NoSound.getInstance_0()
    return self

func jinit_MusicManager_2(musicServiceClass, songList):
    super.jinit_JObject_0()
    self.jfields_MusicManager()
    PreLogUtil.put_3((J.jstrs(self.commonStateStrings.CONTEXT) + J.jstr(self.resourceUtil.getContext_0())), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.musicServiceClass = musicServiceClass
    self.currentIntent = Intent.new().jinit_Intent_2(self.resourceUtil.getContext_0(), musicServiceClass)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.songList = songList
    return self

func nextSong_3(nextSongSound, leftVolume, rightVolume):
    if (nextSongSound == null):
        nextSongSound = NoSound.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextSongSound = nextSongSound
    self.leftVolume = leftVolume
    self.rightVolume = rightVolume
    reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset_0():
    self.timeDelayHelper.delay = 0

func process_0():
    if (self.songList.size_0() == 0):
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.timeDelayHelper.isTime_1(self.gameTickTimeDelayHelper.startTime):
        startNewSong_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.timeDelayHelper2.isTime_1(self.gameTickTimeDelayHelper.startTime):
        if self.androidServicesUtil.isServiceRunning_1(self.musicServiceClass.getName_0()):
            pass
        else:
            startNewSong_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func show_0():
    if true:
        var index = self.songList.size_0()
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp6 = index
            if not ((jtemp6 >= 0)): break
            var sound = self.songList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var duration = J.jd2l(sound.getDuration_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.PLAY).append_1(sound.getResource_0()).append_1(self.FOR).appendlong_1(duration)), self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func startNewSong_0():
    while true:
        self.resourceUtil.getContext_0().stopService_1(self.currentIntent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(self.nextSongSound, NoSound.getInstance_0()):
            self.currentSongSound = self.basicArrayListUtil.getRandom_1(self.songList)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.currentSongSound = self.nextSongSound
            self.nextSongSound = NoSound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var duration = J.jd2l(self.currentSongSound.getDuration_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.PLAY).append_1(self.currentSongSound.getResource_0()).append_1(self.FOR).appendlong_1(duration)), self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.timeDelayHelper.delay = J.jd2i(duration)
        self.currentIntent.putExtra_2(self.musicStrings.SONG_EXTRA, J.d_intValue_0(self.resourceUtil.getResourceId_1(self.currentSongSound.getResource_0())))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.currentIntent.putExtra_2(self.musicStrings.LEFT_VOLUME, self.leftVolume)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.currentIntent.putExtra_2(self.musicStrings.RIGHT_VOLUME, self.rightVolume)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.resourceUtil.getContext_0().startService_1(self.currentIntent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var resource = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.currentSongSound != null):
            resource = self.currentSongSound.getResource_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.putOE_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(resource)), self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_0():
    self.resourceUtil.getContext_0().stopService_1(self.currentIntent)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func pause_2(activity, musicServiceClass):
    var commonStateStrings = CommonStateStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var musicPauseIntent = Intent.new().jinit_Intent_2(activity, musicServiceClass)
    if JThrowable.any_pending and JThrowable.pending != null: return
    musicPauseIntent.putExtra_2(commonStateStrings.ON_START_COMMAND, 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    activity.startService_1(musicPauseIntent)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func resume_2(activity, musicServiceClass):
    if AndroidServicesUtil.getInstance_0().isServiceRunning_1(musicServiceClass.getName_0()):
        var commonStateStrings = CommonStateStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var musicResumeIntent = Intent.new().jinit_Intent_2(activity, musicServiceClass)
        if JThrowable.any_pending and JThrowable.pending != null: return
        musicResumeIntent.putExtra_2(commonStateStrings.ON_START_COMMAND, 2)
        if JThrowable.any_pending and JThrowable.pending != null: return
        activity.startService_1(musicResumeIntent)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

