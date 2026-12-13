# Generated Code Do Not Modify
# package org.allbinary.media.image.search
class_name ImageComparisonSearchWorker
extends BasicEventHandler

const jinterfaces_ImageComparisonSearchWorker = " ImageComparisonResultsListener "
const jclassname_ImageComparisonSearchWorker = "org.allbinary.media.image.search.ImageComparisonSearchWorker"
var logUtil_ImageComparisonSearchWorker = null
var commonStrings_ImageComparisonSearchWorker = null
var imageComparisonInfoVector = null
var index = 0
var running = false
var imageSearchConstraintsInterface = null

func jfields_ImageComparisonSearchWorker():
    self.logUtil_ImageComparisonSearchWorker = LogUtil.getInstance_0()
    self.commonStrings_ImageComparisonSearchWorker = CommonStrings.getInstance_0()
    return self

func jinit_ImageComparisonSearchWorker_1(imageSearchConstraintsInterface):
    super.jinit_BasicEventHandler_0()
    self.jfields_ImageComparisonSearchWorker()
    self.imageComparisonInfoVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageSearchConstraintsInterface = imageSearchConstraintsInterface
    return self

func onImageComparisonResultsEvent_1(imageComparisonResultsEvent):
    self.imageComparisonInfoVector.add_1(imageComparisonResultsEvent.getImageComparisonResult_0())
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
        self.logUtil_ImageComparisonSearchWorker.putF_3(self.commonStrings_ImageComparisonSearchWorker.START, self, self.commonStrings_ImageComparisonSearchWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(1000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        timeHelper.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageComparisonInfo = self.imageComparisonInfoVector.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_ImageComparisonSearchWorker.putF_3(J.d_toString_0(imageComparisonInfo), self, self.commonStrings_ImageComparisonSearchWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var latestBufferedImage = imageComparisonInfo.getBufferedImages_0()[1]
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.imageComparisonInfoVector.remove_1(imageComparisonInfo)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.index = self.index + 1
        self.logUtil_ImageComparisonSearchWorker.putF_3((J.jstrs(CommonLabels.getInstance_0().ELAPSED) + J.jstr(timeHelper.getElapsedTNT_0())), self, self.commonStrings_ImageComparisonSearchWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil_ImageComparisonSearchWorker.putF_3(self.commonStrings_ImageComparisonSearchWorker.END, self, self.commonStrings_ImageComparisonSearchWorker.RUN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_ImageComparisonSearchWorker.put_4(self.commonStrings_ImageComparisonSearchWorker.EXCEPTION, self, self.commonStrings_ImageComparisonSearchWorker.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

