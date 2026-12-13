# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name CanvasExpandUtil
extends JObject

const jinterfaces_CanvasExpandUtil = " "
const jclassname_CanvasExpandUtil = "org.allbinary.media.image.CanvasExpandUtil"
var logUtil = null
var stringUtil = null
static var instance = null
static func jget_instance():
    jclinit_CanvasExpandUtil()
    return instance
static func jset_instance(value):
    jclinit_CanvasExpandUtil()
    instance = value
    return value

static var jclinitstate_CanvasExpandUtil = false
static func jclinit_CanvasExpandUtil():
    if jclinitstate_CanvasExpandUtil:
        return
    jclinitstate_CanvasExpandUtil = true
    instance = CanvasExpandUtil.new().jinit_CanvasExpandUtil_0()

func jfields_CanvasExpandUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    return self

func jinit_CanvasExpandUtil_0():
    jclinit_CanvasExpandUtil()
    super.jinit_JObject_0()
    self.jfields_CanvasExpandUtil()
    return self

static func getInstance_0():
    jclinit_CanvasExpandUtil()
    return CanvasExpandUtil.instance

func process_4(imageProcessorInput, increaseX, increaseY, visitor):
    var imageUtil = ImageUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var subBufferedImageArray = J.jnewarray(J.jlen(bufferedImageArray), null)
    var size = J.jlen(bufferedImageArray)
    var bufferedImage = null
    if true:
        var index = 0
        while (index < size):
            bufferedImage = bufferedImageArray[index]
            subBufferedImageArray[index] = imageUtil.createBufferedImage_4(bufferedImage, (bufferedImage.getWidth_0() + increaseX), (bufferedImage.getHeight_0() + increaseY), false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            visitor.visit_3(subBufferedImageArray[index], self.stringUtil.EMPTY_STRING, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

