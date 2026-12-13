# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name ScreenCaptureImagesWorker
extends BasicEventHandler

const jinterfaces_ScreenCaptureImagesWorker = " CaptureWorkerInterface "
const jclassname_ScreenCaptureImagesWorker = "org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker"
var logUtil_ScreenCaptureImagesWorker = null
var commonStrings_ScreenCaptureImagesWorker = null
var running = false
var screenScavangerRobot = null
static var index = 0
static func jget_index():
    return index
static func jset_index(value):
    index = value
    return value

func jfields_ScreenCaptureImagesWorker():
    self.logUtil_ScreenCaptureImagesWorker = LogUtil.getInstance_0()
    self.commonStrings_ScreenCaptureImagesWorker = CommonStrings.getInstance_0()
    return self

func jinit_ScreenCaptureImagesWorker_0():
    super.jinit_BasicEventHandler_0()
    self.jfields_ScreenCaptureImagesWorker()
    self.screenScavangerRobot = ScreenScavangerRobot.new().jinit_ScreenScavangerRobot_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    ScreenCaptureImagesWorker.index = ProcessingFrameIndexFactory.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func setThread_1(thread):
    pass

func run_0():
    while true:
        self.logUtil_ScreenCaptureImagesWorker.putF_3(self.commonStrings_ScreenCaptureImagesWorker.START, self, self.commonStrings_ScreenCaptureImagesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while isRunning_0():
            timeHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImage = self.screenScavangerRobot.getScreenAsBufferedImages_0()[0]
            if JThrowable.any_pending and JThrowable.pending != null: break
            var frame = ScreenCaptureImagesWorker.index
            if JThrowable.any_pending and JThrowable.pending != null: break
            ScreenCaptureImagesWorker.index = ScreenCaptureImagesWorker.index + 1
            CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(BufferedImageFrameCacheable.new().jinit_BufferedImageFrameCacheable_2(bufferedImage, frame))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var capturedImageEvent = CapturedImageWorkerResultsEvent.new().jinit_CapturedImageWorkerResultsEvent_3(self, frame, bufferedImage)
            if JThrowable.any_pending and JThrowable.pending != null: break
            fireEvent_1(capturedImageEvent)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil_ScreenCaptureImagesWorker.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings_ScreenCaptureImagesWorker.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_ScreenCaptureImagesWorker.putF_3(self.commonStrings_ScreenCaptureImagesWorker.END, self, self.commonStrings_ScreenCaptureImagesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_ScreenCaptureImagesWorker.put_4(self.commonStrings_ScreenCaptureImagesWorker.EXCEPTION, self, self.commonStrings_ScreenCaptureImagesWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

