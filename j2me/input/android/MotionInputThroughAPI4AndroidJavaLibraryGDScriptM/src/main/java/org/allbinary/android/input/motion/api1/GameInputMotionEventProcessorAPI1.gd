# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api1
class_name GameInputMotionEventProcessorAPI1
extends BaseGameInputMotionEventProcessor

const jinterfaces_GameInputMotionEventProcessorAPI1 = " "
const jclassname_GameInputMotionEventProcessorAPI1 = "org.allbinary.android.input.motion.api1.GameInputMotionEventProcessorAPI1"
var logUtil = null
var motionRecognizer = null
static var instance = null
static func jget_instance():
    jclinit_GameInputMotionEventProcessorAPI1()
    return instance
static func jset_instance(value):
    jclinit_GameInputMotionEventProcessorAPI1()
    instance = value
    return value

static var jclinitstate_GameInputMotionEventProcessorAPI1 = false
static func jclinit_GameInputMotionEventProcessorAPI1():
    if jclinitstate_GameInputMotionEventProcessorAPI1:
        return
    jclinitstate_GameInputMotionEventProcessorAPI1 = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GameInputMotionEventProcessorAPI1():
    self.logUtil = LogUtil.getInstance_0()
    self.motionRecognizer = AllMotionRecognizer.new().jinit_AllMotionRecognizer_0()
    return self

static func getInstance_0():
    jclinit_GameInputMotionEventProcessorAPI1()
    if J.jsame(GameInputMotionEventProcessorAPI1.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GameInputMotionEventProcessorAPI1.instance = GameInputMotionEventProcessorAPI1.new().jinit_GameInputMotionEventProcessorAPI1_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GameInputMotionEventProcessorAPI1.instance

func jinit_GameInputMotionEventProcessorAPI1_0():
    jclinit_GameInputMotionEventProcessorAPI1()
    super.jinit_BaseGameInputMotionEventProcessor_0()
    self.jfields_GameInputMotionEventProcessorAPI1()
    pass
    return self

func process_1(motionEvent):
    while true:
        var x = motionEvent.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var y = motionEvent.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var action = motionEvent.getAction_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (action == MotionEvent.ACTION_DOWN):
            self.motionRecognizer.processStartMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif ((action == MotionEvent.ACTION_UP) or (action == MotionEvent.ACTION_CANCEL)):
            self.motionRecognizer.processEndMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (action == MotionEvent.ACTION_MOVE):
            self.motionRecognizer.processDraggedMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

