# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name SaveMotionRectanglesResultsWorker
extends JObject

const jinterfaces_SaveMotionRectanglesResultsWorker = " MotionRectanglesResultsListener "
const jclassname_SaveMotionRectanglesResultsWorker = "org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker"
var logUtil = null
var commonStrings = null
var running = false
var motionRectanglesVector = null

func jfields_SaveMotionRectanglesResultsWorker():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_SaveMotionRectanglesResultsWorker_0():
    super.jinit_JObject_0()
    self.jfields_SaveMotionRectanglesResultsWorker()
    self.motionRectanglesVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMotionRectanglesVector_0():
    return self.motionRectanglesVector

func onMotionRectanglesImageComparisonResultsEvent_1(motionRectanglesResultsEvent):
    getMotionRectanglesVector_0().add_1(motionRectanglesResultsEvent)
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
        var motionRectanglesResultsEvent = getMotionRectanglesVector_0().get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var motionRectangles = motionRectanglesResultsEvent.getMotionRectangles_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        MotionRectanglesImageInputOutput.new().jinit_MotionRectanglesImageInputOutput_0().save_2(motionRectangles, motionRectanglesResultsEvent.getFrame_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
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

