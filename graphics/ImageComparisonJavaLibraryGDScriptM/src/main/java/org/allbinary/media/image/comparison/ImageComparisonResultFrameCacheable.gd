# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparisonResultFrameCacheable
extends JObject

const jinterfaces_ImageComparisonResultFrameCacheable = " CacheableInterface "
const jclassname_ImageComparisonResultFrameCacheable = "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable"
var frame = null
var imageComparisonResult = null

func jfields_ImageComparisonResultFrameCacheable():
    return self

func jinit_ImageComparisonResultFrameCacheable_2(imageComparisonResult, frame):
    super.jinit_JObject_0()
    self.jfields_ImageComparisonResultFrameCacheable()
    setImageComparisonResult_1(imageComparisonResult)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.frame = frame
    return self

func getKey_0():
    return self.frame

func getFrame_0():
    return self.frame

func setFrame_1(frame):
    self.frame = frame

func getImageComparisonResult_0():
    return self.imageComparisonResult

func setImageComparisonResult_1(imageComparisonResult):
    self.imageComparisonResult = imageComparisonResult

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Frame: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendlong_1(getFrame_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

