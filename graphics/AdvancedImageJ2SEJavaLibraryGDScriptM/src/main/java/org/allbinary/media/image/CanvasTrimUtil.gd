# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name CanvasTrimUtil
extends JObject

const jinterfaces_CanvasTrimUtil = " "
const jclassname_CanvasTrimUtil = "org.allbinary.media.image.CanvasTrimUtil"
var logUtil = null
var stringUtil = null
static var instance = null
static func jget_instance():
    jclinit_CanvasTrimUtil()
    return instance
static func jset_instance(value):
    jclinit_CanvasTrimUtil()
    instance = value
    return value

static var jclinitstate_CanvasTrimUtil = false
static func jclinit_CanvasTrimUtil():
    if jclinitstate_CanvasTrimUtil:
        return
    jclinitstate_CanvasTrimUtil = true
    instance = CanvasTrimUtil.new().jinit_CanvasTrimUtil_0()

func jfields_CanvasTrimUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    return self

func jinit_CanvasTrimUtil_0():
    jclinit_CanvasTrimUtil()
    super.jinit_JObject_0()
    self.jfields_CanvasTrimUtil()
    return self

static func getInstance_0():
    jclinit_CanvasTrimUtil()
    return CanvasTrimUtil.instance

func process_6(imageProcessorInput, cutCanvasFromLeftReduction, cutCanvasFromTopReduction, cutCanvasFromRightReduction, cutCanvasFromBottomReduction, visitor):
    var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var subBufferedImageArray = J.jnewarray(J.jlen(bufferedImageArray), null)
    var size = J.jlen(bufferedImageArray)
    var bufferedImage = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            subBufferedImageArray[index] = bufferedImage.getSubimage_4(cutCanvasFromLeftReduction, cutCanvasFromTopReduction, ((bufferedImage.getWidth_0() - cutCanvasFromLeftReduction) - cutCanvasFromRightReduction), ((bufferedImage.getHeight_0() - cutCanvasFromTopReduction) - cutCanvasFromBottomReduction))
            if JThrowable.any_pending and JThrowable.pending != null: return
            visitor.visit_3(subBufferedImageArray[index], self.stringUtil.EMPTY_STRING, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

