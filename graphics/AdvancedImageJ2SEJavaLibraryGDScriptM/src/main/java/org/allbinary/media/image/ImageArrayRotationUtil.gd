# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageArrayRotationUtil
extends JObject

const jinterfaces_ImageArrayRotationUtil = " "
const jclassname_ImageArrayRotationUtil = "org.allbinary.media.image.ImageArrayRotationUtil"
var logUtil = null
var commonStrings = null
var TOTAL_ANGLE = "totalAngle: "
static var instance = null
static func jget_instance():
    jclinit_ImageArrayRotationUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageArrayRotationUtil()
    instance = value
    return value

static var jclinitstate_ImageArrayRotationUtil = false
static func jclinit_ImageArrayRotationUtil():
    if jclinitstate_ImageArrayRotationUtil:
        return
    jclinitstate_ImageArrayRotationUtil = true
    instance = ImageArrayRotationUtil.new().jinit_ImageArrayRotationUtil_0()

func jfields_ImageArrayRotationUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ImageArrayRotationUtil_0():
    jclinit_ImageArrayRotationUtil()
    super.jinit_JObject_0()
    self.jfields_ImageArrayRotationUtil()
    return self

static func getInstance_0():
    jclinit_ImageArrayRotationUtil()
    return ImageArrayRotationUtil.instance

func process_3(imageProcessorInput, input, visitor):
    var totalAngle = null
    if J.jsame(input, self.commonStrings.UP):
        totalAngle = Integer.valueOf_1((((int(-90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif J.jsame(input, self.commonStrings.DOWN):
        totalAngle = Integer.valueOf_1(90)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        totalAngle = Integer.valueOf_1(input)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var generatedBufferedImage = null
    var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageArray)):
            self.logUtil.putF_3((J.jstrs(self.TOTAL_ANGLE) + J.jstr(totalAngle)), self, self.commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: return
            generatedBufferedImage = ImageJ2SERotationUtil.getInstance_0().getRotatedImage_2(bufferedImageArray[index], J.d_intValue_0(totalAngle))
            if JThrowable.any_pending and JThrowable.pending != null: return
            visitor.visit_3(generatedBufferedImage, input, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

