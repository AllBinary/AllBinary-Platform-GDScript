# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name AbstractInputAutomationWorker
extends JObject

const jinterfaces_AbstractInputAutomationWorker = " RunnableInterface "
const jclassname_AbstractInputAutomationWorker = "org.allbinary.input.automation.module.AbstractInputAutomationWorker"
var logUtil = null
var commonStrings = null
var index = 0
var running = false
var inputAutomationActionInterface = null
var captureWorkerInterface = null
var imageComparisonWorker = null
var motionRectanglesWorker = null
var captureThread = null

func jfields_AbstractInputAutomationWorker():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AbstractInputAutomationWorker_1(inputAutomationActionInterface):
    super.jinit_JObject_0()
    self.jfields_AbstractInputAutomationWorker()
    pass
    return self

func setThread_1(thread):
    pass

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func isAnyDataWorkerRunning_0():
    if ((self.captureThread != null) and ((((self.captureThread.isAlive_0() or getCaptureWorker_0().isRunning_0()) or getMotionRectanglesWorker_0().isRunning_0()) or getImageComparisonWorker_0().isRunning_0()))):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func startDataWorkers_0():
    if (not isAnyDataWorkerRunning_0()):
        self.captureThread = JThread.new().jinit_JThread_1(getCaptureWorker_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3((J.jstrs("Starting CaptureWorkers - Need more images - Thread State: ") + J.jstrs(J.d_toString_0(self.captureThread.getState_0()))), self, "startCaptureWorkers")
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.captureThread.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitForDataWorkers_0():
    while isAnyDataWorkerRunning_0():
        self.logUtil.putF_3("Waiting", self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThread.sleep_1(250)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopDataWorkers_0():
    getCaptureWorker_0().setRunning_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func run_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while isRunning_0():
            timeHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            process_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.index = self.index + 1
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0()))) + J.jstrs(" Index: "))) + J.jstr(self.index)), self, self.commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        stopDataWorkers_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        waitForDataWorkers_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3(self.commonStrings.END, self, self.commonStrings.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInputAutomationActionInterface_0():
    return self.inputAutomationActionInterface

func setInputAutomationActionInterface_1(inputAutomationActionInterface):
    self.inputAutomationActionInterface = inputAutomationActionInterface

func getCaptureWorker_0():
    return self.captureWorkerInterface

func setCaptureWorker_1(captureWorkerInterface):
    self.captureWorkerInterface = captureWorkerInterface

func getImageComparisonWorker_0():
    return self.imageComparisonWorker

func setImageComparisonWorker_1(imageComparisonWorker):
    self.imageComparisonWorker = imageComparisonWorker

func getMotionRectanglesWorker_0():
    return self.motionRectanglesWorker

func setMotionRectanglesWorker_1(motionRectanglesWorker):
    self.motionRectanglesWorker = motionRectanglesWorker

