# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name TrackballGameInputMotionEventProcessor
extends MotionEventProcessor

const jinterfaces_TrackballGameInputMotionEventProcessor = " "
const jclassname_TrackballGameInputMotionEventProcessor = "org.allbinary.android.input.motion.TrackballGameInputMotionEventProcessor"
var logUtil = null
var listener = null
var commonStrings = null
static var PROCESSOR = null
static func jget_PROCESSOR():
    jclinit_TrackballGameInputMotionEventProcessor()
    return PROCESSOR
static func jset_PROCESSOR(value):
    jclinit_TrackballGameInputMotionEventProcessor()
    PROCESSOR = value
    return value

static var jclinitstate_TrackballGameInputMotionEventProcessor = false
static func jclinit_TrackballGameInputMotionEventProcessor():
    if jclinitstate_TrackballGameInputMotionEventProcessor:
        return
    jclinitstate_TrackballGameInputMotionEventProcessor = true
    PROCESSOR = TrackballGameInputMotionEventProcessor.new().jinit_TrackballGameInputMotionEventProcessor_0()

func jfields_TrackballGameInputMotionEventProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.listener = SingleKeyPressGameKeyFromMotionGestureEventListener.new().jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TrackballGameInputMotionEventProcessor()
    return TrackballGameInputMotionEventProcessor.PROCESSOR

func jinit_TrackballGameInputMotionEventProcessor_0():
    jclinit_TrackballGameInputMotionEventProcessor()
    super.jinit_MotionEventProcessor_0()
    self.jfields_TrackballGameInputMotionEventProcessor()
    pass
    return self

func process_1(motionEvent):
    while true:
        var x = motionEvent.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var y = motionEvent.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (x < 0.0):
            self.listener.onCompleteMotionGestureInputEvent_1(LeftTrackballInputToGameKeyEventAction.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (x > 0.0):
            self.listener.onCompleteMotionGestureInputEvent_1(RightTrackballInputToGameKeyEventAction.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (y < 0.0):
            self.listener.onCompleteMotionGestureInputEvent_1(UpTrackballInputToGameKeyEventAction.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (y > 0.0):
            self.listener.onCompleteMotionGestureInputEvent_1(DownTrackballInputToGameKeyEventAction.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

