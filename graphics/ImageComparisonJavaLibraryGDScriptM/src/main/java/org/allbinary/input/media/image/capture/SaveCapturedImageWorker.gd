# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name SaveCapturedImageWorker
extends BasicEventHandler

const jinterfaces_SaveCapturedImageWorker = " CapturedImageWorkerResultsListener "
const jclassname_SaveCapturedImageWorker = "org.allbinary.input.media.image.capture.SaveCapturedImageWorker"
var logUtil_SaveCapturedImageWorker = null
var commonStrings_SaveCapturedImageWorker = null
var running = false
var capturedImageWorkerResultsEventVector = null

func jfields_SaveCapturedImageWorker():
    self.logUtil_SaveCapturedImageWorker = LogUtil.getInstance_0()
    self.commonStrings_SaveCapturedImageWorker = CommonStrings.getInstance_0()
    self.capturedImageWorkerResultsEventVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_SaveCapturedImageWorker_0():
    super.jinit_BasicEventHandler_0()
    self.jfields_SaveCapturedImageWorker()
    pass
    return self

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func onCaptureEvent_1(capturedImageEvent):
    self.capturedImageWorkerResultsEventVector.add_1(capturedImageEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    run_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(allBinaryEventObject):
    onCaptureEvent_1(allBinaryEventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func run_0():
    while true:
        self.logUtil_SaveCapturedImageWorker.putF_3(self.commonStrings_SaveCapturedImageWorker.START, self, self.commonStrings_SaveCapturedImageWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var capturedImageWorkerResultsEvent = (self.capturedImageWorkerResultsEventVector.get_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var screenBufferedImage = capturedImageWorkerResultsEvent.getBufferedImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        CapturedImageInputOutput.new().jinit_CapturedImageInputOutput_0().save_2(screenBufferedImage, capturedImageWorkerResultsEvent.getFrame_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.capturedImageWorkerResultsEventVector.remove_1(capturedImageWorkerResultsEvent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_SaveCapturedImageWorker.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings_SaveCapturedImageWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_SaveCapturedImageWorker.putF_3(self.commonStrings_SaveCapturedImageWorker.END, self, self.commonStrings_SaveCapturedImageWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_SaveCapturedImageWorker.put_4(self.commonStrings_SaveCapturedImageWorker.EXCEPTION, self, self.commonStrings_SaveCapturedImageWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

