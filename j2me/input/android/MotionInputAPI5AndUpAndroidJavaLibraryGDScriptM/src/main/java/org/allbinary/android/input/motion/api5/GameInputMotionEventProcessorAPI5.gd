# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5
class_name GameInputMotionEventProcessorAPI5
extends BaseGameInputMotionEventProcessor

const jinterfaces_GameInputMotionEventProcessorAPI5 = " "
const jclassname_GameInputMotionEventProcessorAPI5 = "org.allbinary.android.input.motion.api5.GameInputMotionEventProcessorAPI5"
var logUtil = null
var displayInfo = null
var motionRecognizerArray = null
var TOTAL_MINUS_ONE = 0
static var instance = null
static func jget_instance():
    jclinit_GameInputMotionEventProcessorAPI5()
    return instance
static func jset_instance(value):
    jclinit_GameInputMotionEventProcessorAPI5()
    instance = value
    return value

static var jclinitstate_GameInputMotionEventProcessorAPI5 = false
static func jclinit_GameInputMotionEventProcessorAPI5():
    if jclinitstate_GameInputMotionEventProcessorAPI5:
        return
    jclinitstate_GameInputMotionEventProcessorAPI5 = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GameInputMotionEventProcessorAPI5():
    self.logUtil = LogUtil.getInstance_0()
    self.displayInfo = DisplayInfoSingleton.getInstance_0()
    return self

static func getInstance_0():
    jclinit_GameInputMotionEventProcessorAPI5()
    if J.jsame(GameInputMotionEventProcessorAPI5.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GameInputMotionEventProcessorAPI5.instance = GameInputMotionEventProcessorAPI5.new().jinit_GameInputMotionEventProcessorAPI5_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GameInputMotionEventProcessorAPI5.instance

func jinit_GameInputMotionEventProcessorAPI5_0():
    jclinit_GameInputMotionEventProcessorAPI5()
    super.jinit_BaseGameInputMotionEventProcessor_0()
    self.jfields_GameInputMotionEventProcessorAPI5()
    var size = GameInputMotionInfoAPI5.getInstance_0().MAX_POINTERS
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.motionRecognizerArray = J.jnewarray(size, null)
    self.TOTAL_MINUS_ONE = size
    if true:
        var index = 0
        while (index < size):
            self.motionRecognizerArray[index] = AllMotionRecognizer.new().jinit_AllMotionRecognizer_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_1(pointerId):
    if (pointerId > self.TOTAL_MINUS_ONE):
        var message = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
        ForcedLogUtil.log_2((J.jstrs(message) + J.jstr(pointerId)), self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false

func process_1(motionEvent):
    while true:
        var action = motionEvent.getAction_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var total = J.jlen(self.motionRecognizerArray)
        if (total > motionEvent.getPointerCount_0()):
            total = motionEvent.getPointerCount_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var message = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
            ForcedLogUtil.log_2((J.jstrs(message) + J.jstr(motionEvent.getPointerCount_0())), self)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalMinusOne = (((int(total - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (action == MotionEvent.ACTION_DOWN):
            if true:
                var pointerIndex = totalMinusOne
                while (pointerIndex >= 0):
                    var pointerId = motionEvent.getPointerId_1(pointerIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if isValid_1(pointerId):
                        var scalableListener = self.displayInfo.getScalableListener_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var x = J.jd2i(((((motionEvent.getX_1(pointerIndex) - self.displayInfo.getLeft_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var y = J.jd2i(((((motionEvent.getY_1(pointerIndex) - self.displayInfo.getTop_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.motionRecognizerArray[pointerId].processStartMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    pointerIndex = J.jint(pointerIndex - 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif ((action == MotionEvent.ACTION_UP) or (action == MotionEvent.ACTION_CANCEL)):
            if true:
                var pointerIndex = totalMinusOne
                while (pointerIndex >= 0):
                    var pointerId = motionEvent.getPointerId_1(pointerIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if isValid_1(pointerId):
                        var scalableListener = self.displayInfo.getScalableListener_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var x = J.jd2i(((((motionEvent.getX_1(pointerIndex) - self.displayInfo.getLeft_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var y = J.jd2i(((((motionEvent.getY_1(pointerIndex) - self.displayInfo.getTop_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.motionRecognizerArray[pointerId].processEndMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    pointerIndex = J.jint(pointerIndex - 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (action == MotionEvent.ACTION_MOVE):
            if true:
                var pointerIndex = totalMinusOne
                while (pointerIndex >= 0):
                    var pointerId = motionEvent.getPointerId_1(pointerIndex)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if isValid_1(pointerId):
                        var scalableListener = self.displayInfo.getScalableListener_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var x = J.jd2i(((((motionEvent.getX_1(pointerIndex) - self.displayInfo.getLeft_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var y = J.jd2i(((((motionEvent.getY_1(pointerIndex) - self.displayInfo.getTop_0())) / scalableListener.getRatio_1(self.displayInfo.getRatio_0()))))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.motionRecognizerArray[pointerId].processDraggedMotionEvent_4(x, y, motionEvent.getDeviceId_0(), 0)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    pointerIndex = J.jint(pointerIndex - 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

