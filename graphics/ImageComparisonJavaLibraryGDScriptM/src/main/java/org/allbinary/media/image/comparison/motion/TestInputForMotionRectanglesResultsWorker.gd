# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name TestInputForMotionRectanglesResultsWorker
extends JObject

const jinterfaces_TestInputForMotionRectanglesResultsWorker = " MotionRectanglesResultsListener "
const jclassname_TestInputForMotionRectanglesResultsWorker = "org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker"
var logUtil = null
var commonStrings = null
var index = 0
var running = false
var motionRectanglesVector = null

func jfields_TestInputForMotionRectanglesResultsWorker():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TestInputForMotionRectanglesResultsWorker_0():
    super.jinit_JObject_0()
    self.jfields_TestInputForMotionRectanglesResultsWorker()
    self.motionRectanglesVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMotionRectanglesVector_0():
    return self.motionRectanglesVector

func onMotionRectanglesImageComparisonResultsEvent_1(motionRectanglesImageComparisonResultsEvent):
    getMotionRectanglesVector_0().add_1(motionRectanglesImageComparisonResultsEvent.getMotionRectangles_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    run_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(allBinaryEventObject):
    onMotionRectanglesImageComparisonResultsEvent_1(allBinaryEventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func run_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var motionRectangles = getMotionRectanglesVector_0().get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var motionRectangleVector = motionRectangles.getVector_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (motionRectangleVector.size_0() > 0):
            var rectangle = motionRectangleVector.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var robotHashtable = InputRobotFactory.getInstance_0().get_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var inputTypeNameArray = robotHashtable.keySet_0().toArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = J.jlen(inputTypeNameArray)
            if true:
                var index = 0
                while (index < size):
                    var inputTypeNameString = inputTypeNameArray[index]
                    var inputRobotInterface = robotHashtable.get_1(inputTypeNameString)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    inputRobotInterface.mouseMoveToTarget_1(rectangle)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_compareTo_1(inputRobotInterface.getName_0(), TempInputRobotNames.DX_NAME) == 0):
                        inputRobotInterface.mousePress_1(JInputEvent.BUTTON1_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.mouseRelease_1(JInputEvent.BUTTON1_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.mousePress_1(JInputEvent.BUTTON2_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.mouseRelease_1(JInputEvent.BUTTON2_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.mousePress_1(JInputEvent.BUTTON3_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.mouseRelease_1(JInputEvent.BUTTON3_MASK)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyPress_1(KeyEvent.VK_1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyRelease_1(KeyEvent.VK_1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyPress_1(KeyEvent.VK_2)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyRelease_1(KeyEvent.VK_2)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyPress_1(KeyEvent.VK_3)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyRelease_1(KeyEvent.VK_3)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyPress_1(KeyEvent.VK_4)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyRelease_1(KeyEvent.VK_4)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyPress_1(KeyEvent.VK_F1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(300)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        inputRobotInterface.keyRelease_1(KeyEvent.VK_F1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.index = self.index + 1
        getMotionRectanglesVector_0().remove_1(motionRectangles)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

