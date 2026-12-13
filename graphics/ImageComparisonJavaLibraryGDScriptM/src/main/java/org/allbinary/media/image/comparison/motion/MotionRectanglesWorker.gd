# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectanglesWorker
extends BasicEventHandler

const jinterfaces_MotionRectanglesWorker = " ImageComparisonResultsListener "
const jclassname_MotionRectanglesWorker = "org.allbinary.media.image.comparison.motion.MotionRectanglesWorker"
var logUtil_MotionRectanglesWorker = null
var commonStrings_MotionRectanglesWorker = null
var imageComparisonInfoVector = null
var motionRectangleConstraintsInterface = null
var index = 0
var running = false

func jfields_MotionRectanglesWorker():
    self.logUtil_MotionRectanglesWorker = LogUtil.getInstance_0()
    self.commonStrings_MotionRectanglesWorker = CommonStrings.getInstance_0()
    self.imageComparisonInfoVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_MotionRectanglesWorker_1(motionRectangleConstraintsInterface):
    super.jinit_BasicEventHandler_0()
    self.jfields_MotionRectanglesWorker()
    self.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface
    return self

func onImageComparisonResultsEvent_1(imageComparisonResultsEvent):
    self.imageComparisonInfoVector.add_1(imageComparisonResultsEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    run_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(allBinaryEventObject):
    onImageComparisonResultsEvent_1(allBinaryEventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func run_0():
    while true:
        self.logUtil_MotionRectanglesWorker.putF_3(self.commonStrings_MotionRectanglesWorker.START, self, self.commonStrings_MotionRectanglesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageComparisonResultsEvent = self.imageComparisonInfoVector.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageComparisonInfo = imageComparisonResultsEvent.getImageComparisonResult_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_MotionRectanglesWorker.putF_3(J.d_toString_0(imageComparisonInfo), self, self.commonStrings_MotionRectanglesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var allMotionRectangles = AllMotionRectangles.new().jinit_AllMotionRectangles_1(imageComparisonInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        AllMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable.new().jinit_MotionRectanglesResultsFrameCacheable_2(allMotionRectangles, imageComparisonInfo.getFrameTwo_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var consolidatedMotionRectangles = ConsolidateMotionRectangles.new().jinit_ConsolidateMotionRectangles_1(allMotionRectangles)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable.new().jinit_MotionRectanglesResultsFrameCacheable_2(consolidatedMotionRectangles, imageComparisonInfo.getFrameTwo_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var constrainedMotionRectangles = ConstrainedMotionRectangles.new().jinit_ConstrainedMotionRectangles_2(self.motionRectangleConstraintsInterface, consolidatedMotionRectangles)
        if JThrowable.any_pending and JThrowable.pending != null: break
        constrainedMotionRectangles.applyMotionRectangleConstraints_1(consolidatedMotionRectangles)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ConstrainedMotionRectanglesResultsCacheSingleton.getInstance_0().add_1(MotionRectanglesResultsFrameCacheable.new().jinit_MotionRectanglesResultsFrameCacheable_2(constrainedMotionRectangles, imageComparisonInfo.getFrameTwo_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        fireEvent_1(MotionRectanglesResultsEvent.new().jinit_MotionRectanglesResultsEvent_3(self, imageComparisonInfo.getFrameTwo_0(), constrainedMotionRectangles))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.imageComparisonInfoVector.remove_1(imageComparisonResultsEvent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.index = self.index + 1
        self.logUtil_MotionRectanglesWorker.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings_MotionRectanglesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_MotionRectanglesWorker.putF_3(self.commonStrings_MotionRectanglesWorker.END, self, self.commonStrings_MotionRectanglesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_MotionRectanglesWorker.put_4(self.commonStrings_MotionRectanglesWorker.EXCEPTION, self, self.commonStrings_MotionRectanglesWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

