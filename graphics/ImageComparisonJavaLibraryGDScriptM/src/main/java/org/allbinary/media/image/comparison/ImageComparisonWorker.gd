# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparisonWorker
extends BasicEventHandler

const jinterfaces_ImageComparisonWorker = " CapturedImageWorkerResultsListener "
const jclassname_ImageComparisonWorker = "org.allbinary.media.image.comparison.ImageComparisonWorker"
var logUtil_ImageComparisonWorker = null
var commonStrings_ImageComparisonWorker = null
var bufferedImageVector = null
var imageComparatorConstraintsInterface = null
var imageComparator = null
var running = false
var index2 = 0

func jfields_ImageComparisonWorker():
    self.logUtil_ImageComparisonWorker = LogUtil.getInstance_0()
    self.commonStrings_ImageComparisonWorker = CommonStrings.getInstance_0()
    self.bufferedImageVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_ImageComparisonWorker_1(imageComparatorConstraintsInterface):
    super.jinit_BasicEventHandler_0()
    self.jfields_ImageComparisonWorker()
    self.imageComparatorConstraintsInterface = imageComparatorConstraintsInterface
    self.imageComparator = ImageComparator.new().jinit_ImageComparator_1(imageComparatorConstraintsInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func onCaptureEvent_1(capturedImageWorkerResultsEvent):
    self.bufferedImageVector.add_1(capturedImageWorkerResultsEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.bufferedImageVector.size_0() > 1):
        run_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(allBinaryEventObject):
    onCaptureEvent_1(allBinaryEventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

func run_0():
    while true:
        self.logUtil_ImageComparisonWorker.putF_3(self.commonStrings_ImageComparisonWorker.START, self, self.commonStrings_ImageComparisonWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.imageComparatorConstraintsInterface.isFrameAllowed_1(self.index2):
            var capturedImageWorkerResultsEvent = J.jnewarray(2, null)
            capturedImageWorkerResultsEvent[0] = self.bufferedImageVector.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
            capturedImageWorkerResultsEvent[1] = self.bufferedImageVector.get_1(1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.imageComparatorConstraintsInterface.isImageValid_1(capturedImageWorkerResultsEvent[0].getBufferedImage_0()) and self.imageComparatorConstraintsInterface.isImageValid_1(capturedImageWorkerResultsEvent[1].getBufferedImage_0())):
                var imageComparisonResult = self.imageComparator.compare_5(capturedImageWorkerResultsEvent[0].getBufferedImage_0(), capturedImageWorkerResultsEvent[1].getBufferedImage_0(), capturedImageWorkerResultsEvent[0].getFrame_0(), capturedImageWorkerResultsEvent[1].getFrame_0(), 0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var frame = capturedImageWorkerResultsEvent[1].getFrame_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var imageComparisonResultFrameCacheable = ImageComparisonResultFrameCacheable.new().jinit_ImageComparisonResultFrameCacheable_2(imageComparisonResult, frame)
                if JThrowable.any_pending and JThrowable.pending != null: break
                ImageComparisonResultCacheSingleton.getInstance_0().add_1(imageComparisonResultFrameCacheable)
                if JThrowable.any_pending and JThrowable.pending != null: break
                fireEvent_1(ImageComparisonResultsEvent.new().jinit_ImageComparisonResultsEvent_2(self, imageComparisonResult))
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil_ImageComparisonWorker.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Image Comparison Result: ").append_1(J.d_toString_0(imageComparisonResult)).append_1(" for frame: ").appendlong_1(frame)), self, self.commonStrings_ImageComparisonWorker.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil_ImageComparisonWorker.putF_3("An Image Was Not Valid: Image Worker Event Processing terminated", self, self.commonStrings_ImageComparisonWorker.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.bufferedImageVector.remove_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.index2 = J.jint(self.index2 + 1)
        var message = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Frame: ").appendint_1(self.index2).append_1(CommonLabels.getInstance_0().ELAPSED).appendlong_1(timeHelper.getElapsedTNT_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_ImageComparisonWorker.putF_3(message, self, self.commonStrings_ImageComparisonWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_ImageComparisonWorker.putF_3(self.commonStrings_ImageComparisonWorker.END, self, self.commonStrings_ImageComparisonWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_ImageComparisonWorker.put_4(self.commonStrings_ImageComparisonWorker.EXCEPTION, self, self.commonStrings_ImageComparisonWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

