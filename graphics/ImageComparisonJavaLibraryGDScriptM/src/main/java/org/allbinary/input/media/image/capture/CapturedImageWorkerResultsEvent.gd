# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name CapturedImageWorkerResultsEvent
extends AllBinaryEventObject

const jinterfaces_CapturedImageWorkerResultsEvent = " "
const jclassname_CapturedImageWorkerResultsEvent = "org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent"
var frame = null
var bufferedImage = null

func jfields_CapturedImageWorkerResultsEvent():
    return self

func jinit_CapturedImageWorkerResultsEvent_3(anyType, frame, bufferedImage):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_CapturedImageWorkerResultsEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.frame = frame
    setBufferedImage_1(bufferedImage)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getBufferedImage_0():
    return self.bufferedImage

func setBufferedImage_1(bufferedImage):
    self.bufferedImage = bufferedImage

func getFrame_0():
    return self.frame

