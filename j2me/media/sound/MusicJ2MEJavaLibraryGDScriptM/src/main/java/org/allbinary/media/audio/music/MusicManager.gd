# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
class_name MusicManager
extends JObject

const jinterfaces_MusicManager = " "
const jclassname_MusicManager = "org.allbinary.media.audio.music.MusicManager"
var commonStrings = null
var commonSeps = null
var basicArrayListUtil = null
var gameTickTimeDelayHelper = null
var playerStateUtil = null
var timeDelayHelper = null
var playerListener = null
var PLAY = "Play "
var SONG = " for: "
var NEXT_SONG = null
var STOPPING = "Stopping Current Song: "
var ENDING = "Ending Current Song: "
var WAITING_FOR_MEDIA_TO_END = "Waiting for media to end"
var ALREADY_PLAYING = "Already Playing: "
var ALREADY_ENDED = "Last Song already ended: "
var songList = null
var currentSongSound = null
var nextSongSound = null
var reset = false
var noDuration = false
var stopped = true

func jfields_MusicManager():
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.basicArrayListUtil = BasicArrayListUtil.getInstance_0()
    self.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance_0()
    self.playerStateUtil = PlayerStateUtil.getInstance_0()
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(0)
    self.playerListener = MusicManagerPlayerListener.jnew(self).jinit_MusicManagerPlayerListener_1(self)
    self.NEXT_SONG = (J.jstrs(CommonLabels.getInstance_0().NEXT) + J.jstrs(" Song: "))
    self.currentSongSound = NoSound.getInstance_0()
    self.nextSongSound = NoSound.getInstance_0()
    return self

func jinit_MusicManager_2(musicServiceClass, songList):
    super.jinit_JObject_0()
    self.jfields_MusicManager()
    self.songList = songList
    return self

func startNewSong_0():
    if J.jsame(self.nextSongSound, NoSound.getInstance_0()):
        var randomSongSound = self.basicArrayListUtil.getRandom_1(self.songList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        nextSong_3(randomSongSound, 0, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextSong_3(nextSongSound, leftVolume, rightVolume):
    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.NEXT_SONG).append_1(nextSongSound.getResource_0())), self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextSongSound = nextSongSound
    reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopped = false

func reset_0():
    self.reset = true

func process_0():
    while true:
        if self.stopped:
            return
        if (self.songList.size_0() == 0):
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((self.timeDelayHelper.isTime_1(self.gameTickTimeDelayHelper.startTime) and (not self.noDuration))) or self.reset):
            self.reset = false
            self.noDuration = false
            var endingCurrentSongSound = self.currentSongSound
            var nextSongSound = self.nextSongSound
            self.nextSongSound = NoSound.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(nextSongSound, NoSound.getInstance_0()):
                self.currentSongSound = BasicArrayListUtil.getInstance_0().getRandom_1(self.songList)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.currentSongSound = nextSongSound
            if JThrowable.any_pending and JThrowable.pending != null: break
            var startingCurrentSongSound = self.currentSongSound
            var duration = J.jd2l(self.currentSongSound.getDuration_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.timeDelayHelper.delay = J.jd2i(duration)
            if (duration <= 0):
                var NO_DURATION_FOR = "No Duration for: "
                PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(NO_DURATION_FOR).append_1(self.currentSongSound.getResource_0())), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.currentSongSound.getPlayerP_0().addPlayerListener_1(self.playerListener)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.noDuration = true
            if JThrowable.any_pending and JThrowable.pending != null: break
            if not J.jsame(endingCurrentSongSound, NoSound.getInstance_0()):
                if (J.jsame(endingCurrentSongSound, startingCurrentSongSound) and (endingCurrentSongSound.getPlayerP_0().getState_0() == Player.jget_STARTED())):
                    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.ALREADY_PLAYING).append_1(endingCurrentSongSound.getResource_0())), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.STOPPING).append_1(endingCurrentSongSound.getResource_0()).append_1(self.SONG).appendlong_1(duration)), self, self.commonStrings.PROCESS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    endingCurrentSongSound.getPlayerP_0().stop_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    if (endingCurrentSongSound.getPlayerP_0().getState_0() == Player.jget_STARTED()):
                        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.STOPPING).append_1(endingCurrentSongSound.getResource_0()).append_1(self.SONG).appendlong_1(duration)), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        endingCurrentSongSound.getPlayerP_0().stop_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    else:
                        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.ALREADY_ENDED).append_1(self.PLAY).append_1(startingCurrentSongSound.getResource_0())), self, self.commonStrings.PROCESS)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if AvianUtil.isAvian_0():
                            endingCurrentSongSound.getPlayerP_0().stop_0()
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            startingCurrentSongSound.getPlayerP_0().stop_0()
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        startingCurrentSongSound.getPlayerP_0().start_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.PLAY).append_1(self.currentSongSound.getResource_0()).append_1(self.SONG).appendlong_1(duration)), self, self.commonStrings.PROCESS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.currentSongSound.getPlayerP_0().start_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var resource = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(self.currentSongSound, NoSound.getInstance_0()):
            resource = self.currentSongSound.getResource_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.putOE_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(resource)), self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitForStateChange_2(endingCurrentSongSound, startingCurrentSongSound):
    while (endingCurrentSongSound.getPlayerP_0().getState_0() == Player.jget_STARTED()):
        PreLogUtil.put_3(self.WAITING_FOR_MEDIA_TO_END, self, self.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThread.sleep_1(100)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.playerStateUtil.convert_1(endingCurrentSongSound.getPlayerP_0().getState_0())).append_1(self.commonSeps.SPACE).append_1(self.PLAY).append_1(startingCurrentSongSound.getResource_0())), self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    startingCurrentSongSound.getPlayerP_0().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func stop_0():
    while true:
        var currentSongSound = self.currentSongSound
        if not J.jsame(currentSongSound, NoSound.getInstance_0()):
            self.stopped = true
            PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.ENDING).append_1(currentSongSound.getResource_0())), self, self.commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentSongSound.getPlayerP_0().stop_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.timeDelayHelper.setStartTime_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.END).append_1(StringUtil.getInstance_0().toString_1(currentSongSound))), self, self.commonStrings.END)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var resource = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return
        if not J.jsame(currentSongSound, NoSound.getInstance_0()):
            resource = currentSongSound.getResource_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.putOE_4((J.jstrs(self.commonStrings.EXCEPTION_LABEL) + J.jstrs(resource)), self, self.commonStrings.END, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
class MusicManagerPlayerListener extends JObject:
    const jinterfaces_MusicManagerPlayerListener = " PlayerListener "
    const jclassname_MusicManagerPlayerListener = "org.allbinary.media.audio.music.MusicManagerPlayerListener"
    var jouter = null
    static func jnew(o):
        var r = MusicManagerPlayerListener.new()
        r.jouter = o
        return r
    var musicManager = null
    
    func jfields_MusicManagerPlayerListener():
        return self
    
    func jinit_MusicManagerPlayerListener_1(musicManager):
        super.jinit_JObject_0()
        self.jfields_MusicManagerPlayerListener()
        self.musicManager = musicManager
        return self
    
    func playerUpdate_3(player, event, eventData):
        PreLogUtil.put_3(event, self, self.musicManager.commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if ((J.jsame(event, PlayerListener.jget_END_OF_MEDIA()) or J.jsame(event, PlayerListener.jget_STOPPED())) or J.jsame(event, PlayerListener.jget_CLOSED())):
            self.musicManager.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

