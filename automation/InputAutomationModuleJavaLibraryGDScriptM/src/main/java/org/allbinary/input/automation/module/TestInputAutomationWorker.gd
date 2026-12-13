# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name TestInputAutomationWorker
extends JObject

const jinterfaces_TestInputAutomationWorker = " "
const jclassname_TestInputAutomationWorker = "org.allbinary.input.automation.module.TestInputAutomationWorker"
var captureWorker = null
var imageComparisonWorker = null
var motionRectanglesWorker = null
var changedPixelsImageComparisonResultsWorker = null
var saveMotionRectanglesAsImagesWorker = null
var moveMouseToFirstMotionRectanglesResultsWorker = null

func jfields_TestInputAutomationWorker():
    return self

func jinit_TestInputAutomationWorker_0():
    super.jinit_JObject_0()
    self.jfields_TestInputAutomationWorker()
    self.captureWorker = ScreenCaptureImagesWorker.new().jinit_ScreenCaptureImagesWorker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.changedPixelsImageComparisonResultsWorker = SaveImageComparisonWorker.new().jinit_SaveImageComparisonWorker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.saveMotionRectanglesAsImagesWorker = SaveMotionRectanglesResultsWorker.new().jinit_SaveMotionRectanglesResultsWorker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.moveMouseToFirstMotionRectanglesResultsWorker = TestInputForMotionRectanglesResultsWorker.new().jinit_TestInputForMotionRectanglesResultsWorker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.motionRectanglesWorker.addListenerInterface_1(self.saveMotionRectanglesAsImagesWorker)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.motionRectanglesWorker.addListenerInterface_1(self.moveMouseToFirstMotionRectanglesResultsWorker)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageComparisonWorker.addListenerInterface_1(self.changedPixelsImageComparisonResultsWorker)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageComparisonWorker.addListenerInterface_1(self.motionRectanglesWorker)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.captureWorker.addListenerInterface_1(self.imageComparisonWorker)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

