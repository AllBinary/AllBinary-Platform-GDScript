# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name AndroidImageUtil
extends JObject

const jinterfaces_AndroidImageUtil = " "
const jclassname_AndroidImageUtil = "org.allbinary.media.image.AndroidImageUtil"
static var instance = null
static func jget_instance():
    jclinit_AndroidImageUtil()
    return instance
static func jset_instance(value):
    jclinit_AndroidImageUtil()
    instance = value
    return value

static var jclinitstate_AndroidImageUtil = false
static func jclinit_AndroidImageUtil():
    if jclinitstate_AndroidImageUtil:
        return
    jclinitstate_AndroidImageUtil = true
    instance = AndroidImageUtil.new().jinit_AndroidImageUtil_0()

func jfields_AndroidImageUtil():
    return self

func jinit_AndroidImageUtil_0():
    jclinit_AndroidImageUtil()
    super.jinit_JObject_0()
    self.jfields_AndroidImageUtil()
    return self

static func getInstance_0():
    jclinit_AndroidImageUtil()
    return AndroidImageUtil.instance

func paintBitmap_3(bitmap, originalBitmap, paint):
    bitmap.eraseColor_1(JColor.jget_TRANSPARENT())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = Canvas.new().jinit_Canvas_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.setBitmap_1(bitmap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.drawBitmap_4(originalBitmap, 0.0, 0.0, paint)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_3(image, originalImage, paint):
    var androidImage = image
    androidImage.getBitmap_0().eraseColor_1(JColor.jget_TRANSPARENT())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = androidImage.getCanvas_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalAndroidImage = originalImage
    canvas.drawBitmap_4(originalAndroidImage.getBitmap_0(), 0.0, 0.0, paint)
    if JThrowable.any_pending and JThrowable.pending != null: return

func rotate_4(image, originalImage, matrix, paint):
    var androidImage = image
    androidImage.getBitmap_0().eraseColor_1(JColor.jget_TRANSPARENT())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvas = androidImage.getCanvas_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvas.concat_1(matrix)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalAndroidImage = originalImage
    canvas.drawBitmap_4(originalAndroidImage.getBitmap_0(), 0.0, 0.0, paint)
    if JThrowable.any_pending and JThrowable.pending != null: return

