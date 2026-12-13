# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name ScaleProcessor
extends ScaleBaseProcessor

const jinterfaces_ScaleProcessor = " "
const jclassname_ScaleProcessor = "org.allbinary.animation.image.ScaleProcessor"
var logUtil = null
var commonStrings = null
var imageScaleUtil = null
static var instanceC = null
static func jget_instanceC():
    jclinit_ScaleProcessor()
    return instanceC
static func jset_instanceC(value):
    jclinit_ScaleProcessor()
    instanceC = value
    return value

static var jclinitstate_ScaleProcessor = false
static func jclinit_ScaleProcessor():
    if jclinitstate_ScaleProcessor:
        return
    jclinitstate_ScaleProcessor = true
    instanceC = ScaleProcessor.new().jinit_ScaleProcessor_0()

func jfields_ScaleProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageScaleUtil = ImageScaleUtil.getInstance_0()
    return self

func jinit_ScaleProcessor_0():
    jclinit_ScaleProcessor()
    super.jinit_ScaleBaseProcessor_0()
    self.jfields_ScaleProcessor()
    return self

static func getInstance_0():
    jclinit_ScaleProcessor()
    return ScaleProcessor.instanceC

func update_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY):
    while true:
        self.imageScaleUtil.scale2_8(originalImage, originalImageArray, ximageToShowArray, unused, scaleX, scaleY, maxScaleX, maxScaleY)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.UPDATE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

