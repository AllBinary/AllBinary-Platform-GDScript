# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name SavedCaptureImagesWorker
extends BasicEventHandler

const jinterfaces_SavedCaptureImagesWorker = " CaptureWorkerInterface "
const jclassname_SavedCaptureImagesWorker = "org.allbinary.input.automation.module.generic.SavedCaptureImagesWorker"
var logUtil_SavedCaptureImagesWorker = null
var commonStrings_SavedCaptureImagesWorker = null
var running = false
var screenScavangerRobot = null
var savedCaptureGenericProfileDataWorkerType = null
static var index = 0
static func jget_index():
    return index
static func jset_index(value):
    index = value
    return value

func jfields_SavedCaptureImagesWorker():
    self.logUtil_SavedCaptureImagesWorker = LogUtil.getInstance_0()
    self.commonStrings_SavedCaptureImagesWorker = CommonStrings.getInstance_0()
    return self

func jinit_SavedCaptureImagesWorker_1(savedCaptureGenericProfileDataWorkerType):
    super.jinit_BasicEventHandler_0()
    self.jfields_SavedCaptureImagesWorker()
    self.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType
    self.screenScavangerRobot = ScreenScavangerRobot.new().jinit_ScreenScavangerRobot_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    SavedCaptureImagesWorker.index = ProcessingFrameIndexFactory.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setThread_1(thread):
    pass

func isRunning_0():
    return self.running

func setRunning_1(running):
    self.running = running

func run_0():
    while true:
        self.logUtil_SavedCaptureImagesWorker.putF_3(self.commonStrings_SavedCaptureImagesWorker.START, self, self.commonStrings_SavedCaptureImagesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while isRunning_0():
            timeHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var frame = SavedCaptureImagesWorker.index
            if JThrowable.any_pending and JThrowable.pending != null: break
            var filePathStringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            filePathStringBuffer.append_1(self.savedCaptureGenericProfileDataWorkerType.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            filePathStringBuffer.append_1(LongUtil.fillIn_1(J.d_toString_0(frame)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            filePathStringBuffer.append_1(MediaDataFactory.getInstance_0().JPG.getExtension_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var filePath = J.d_toString_0(filePathStringBuffer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil_SavedCaptureImagesWorker.putF_3((J.jstrs("Loading Image File Path: ") + J.jstrs(filePath)), self, self.commonStrings_SavedCaptureImagesWorker.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var file = File.new().jinit_File_1(filePath)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if file.isFile_0():
                var bufferedImage = ImageIO.read_1(file)
                if JThrowable.any_pending and JThrowable.pending != null: break
                SavedCaptureImagesWorker.index = SavedCaptureImagesWorker.index + 1
                CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(BufferedImageFrameCacheable.new().jinit_BufferedImageFrameCacheable_2(bufferedImage, frame))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var capturedImageEvent = CapturedImageWorkerResultsEvent.new().jinit_CapturedImageWorkerResultsEvent_3(self, frame, bufferedImage)
                if JThrowable.any_pending and JThrowable.pending != null: break
                fireEvent_1(capturedImageEvent)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil_SavedCaptureImagesWorker.putF_3((J.jstrs("Could Not Load File: ") + J.jstrs(filePath)), self, self.commonStrings_SavedCaptureImagesWorker.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil_SavedCaptureImagesWorker.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings_SavedCaptureImagesWorker.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_SavedCaptureImagesWorker.putF_3(self.commonStrings_SavedCaptureImagesWorker.END, self, self.commonStrings_SavedCaptureImagesWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_SavedCaptureImagesWorker.put_4(self.commonStrings_SavedCaptureImagesWorker.EXCEPTION, self, self.commonStrings_SavedCaptureImagesWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

