# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name SaveImageComparisonWorker
extends JObject

const jinterfaces_SaveImageComparisonWorker = " ImageComparisonResultsListener "
const jclassname_SaveImageComparisonWorker = "org.allbinary.media.image.comparison.SaveImageComparisonWorker"
var logUtil = null
var commonStrings = null
var running = false
var imageComparisonInfoVector = null

func jfields_SaveImageComparisonWorker():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageComparisonInfoVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_SaveImageComparisonWorker_0():
    super.jinit_JObject_0()
    self.jfields_SaveImageComparisonWorker()
    pass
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
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.RUN)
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
        self.logUtil.putF_3(J.d_toString_0(imageComparisonInfo), self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ComparisonImageInputOutput.new().jinit_ComparisonImageInputOutput_0().save_2(imageComparisonInfo, imageComparisonInfo.getFrameTwo_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.imageComparisonInfoVector.remove_1(imageComparisonInfo)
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

