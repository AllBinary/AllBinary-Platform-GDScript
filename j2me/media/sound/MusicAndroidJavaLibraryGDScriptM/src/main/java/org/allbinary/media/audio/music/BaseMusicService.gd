# Generated Code Do Not Modify
# package org.allbinary.media.audio.music
class_name BaseMusicService
extends Service

const jinterfaces_BaseMusicService = " "
const jclassname_BaseMusicService = "org.allbinary.media.audio.music.BaseMusicService"
var logUtil = null
var commonStrings = null
var commonStateStrings = null
var ALREADY_PLAYING = "This is one song per music service"
var WAITING_FOR_MUSIC_TO_END = "Waiting for music to end"
var player = null
var songId = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
var leftVolume = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
var rightVolume = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func jfields_BaseMusicService():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonStateStrings = CommonStateStrings.getInstance_0()
    self.player = NullAndroidCanvas.NULL_MEDIA_PLAYER
    return self

func jinit_BaseMusicService_0():
    super.jinit_Service_0()
    self.jfields_BaseMusicService()
    return self

func onBind_1(intent):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.BIND)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func onCreate_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.CREATE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDestroy_0():
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.DESTROY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.PAUSE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.player.stop_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.player.reset_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.player.release_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func pause_0():
    if not J.jsame(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.PAUSE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.player.pause_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func resume_0():
    if (not J.jsame(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER) and (not self.player.isPlaying_0())):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.RESUME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.player.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func start_0():
    self.player = MediaPlayer.create_2(self, self.songId)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.player.setVolume_2(J.jtofloat((J.jtofloat(self.leftVolume)) / 100.0), J.jtofloat((J.jtofloat(self.rightVolume)) / 100.0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.player.setLooping_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.player.start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onStart_2(intent, startid):
    onStartCommandIntent_1(intent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onStartCommand_3(intent, flags, startId):
    onStartCommandIntent_1(intent)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return Service.START_STICKY

func onStartCommandIntent_1(intent):
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStateStrings.ON_START_COMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var musicStrings = MusicStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (intent != null):
        var command = intent.getIntExtra_2(self.commonStateStrings.ON_START_COMMAND, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().COMMAND_LABEL) + J.jstr(command)), self, self.commonStateStrings.ON_START_COMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (command == 1):
            pause_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        elif (command == 2):
            resume_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        else:
            self.songId = intent.getIntExtra_2(musicStrings.SONG_EXTRA, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.leftVolume = intent.getIntExtra_2(musicStrings.LEFT_VOLUME, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.rightVolume = intent.getIntExtra_2(musicStrings.RIGHT_VOLUME, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1("Started service without intent"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.songId != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        System.gc_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not J.jsame(self.player, NullAndroidCanvas.NULL_MEDIA_PLAYER) and self.player.isPlaying_0()):
            var player = self.player
            self.logUtil.putF_3(self.ALREADY_PLAYING, self, self.commonStateStrings.ON_START_COMMAND)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var runnable = MusicRunnable.new().jinit_MusicRunnable_3(self, player, intent)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var thread = JThread.new().jinit_JThread_1(runnable)
            if JThrowable.any_pending and JThrowable.pending != null: return
            thread.start_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        start_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
class MusicRunnable extends ARunnable:
    const jinterfaces_MusicRunnable = " "
    const jclassname_MusicRunnable = "org.allbinary.media.audio.music.MusicRunnable"
    var baseMusicService = null
    var player = null
    var intent = null
    
    func jfields_MusicRunnable():
        return self
    
    func jinit_MusicRunnable_3(baseMusicService, player, intent):
        super.jinit_ARunnable_0()
        self.jfields_MusicRunnable()
        self.baseMusicService = baseMusicService
        self.player = player
        self.intent = intent
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStateStrings = CommonStateStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            while self.player.isPlaying_0():
                logUtil.putF_3(self.baseMusicService.WAITING_FOR_MUSIC_TO_END, self, commonStateStrings.ON_START_COMMAND)
                if JThrowable.any_pending and JThrowable.pending != null: break
                JThread.sleep_1(1200)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.baseMusicService.onStartCommandIntent_1(self.intent)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStateStrings.ON_START_COMMAND, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

