# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageRotationUtil
extends JObject

const jinterfaces_ImageRotationUtil = " "
const jclassname_ImageRotationUtil = "org.allbinary.media.image.ImageRotationUtil"
var imageSwtRotationUtil = null
var features = null
static var instance = null
static func jget_instance():
    jclinit_ImageRotationUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageRotationUtil()
    instance = value
    return value

static var jclinitstate_ImageRotationUtil = false
static func jclinit_ImageRotationUtil():
    if jclinitstate_ImageRotationUtil:
        return
    jclinitstate_ImageRotationUtil = true
    instance = ImageRotationUtil.new().jinit_ImageRotationUtil_0()

func jfields_ImageRotationUtil():
    self.imageSwtRotationUtil = ImageSwtRotationUtil.getInstance_0()
    self.features = Features.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImageRotationUtil()
    return ImageRotationUtil.instance

func jinit_ImageRotationUtil_0():
    jclinit_ImageRotationUtil()
    super.jinit_JObject_0()
    self.jfields_ImageRotationUtil()
    pass
    return self

func rotateImage_3(originalImage, image, totalAngle):
    var originalImage2 = originalImage
    if self.features.isFeature_1(OpenGLFeatureFactory.getInstance_0().OPENGL):
        if (image.getType_0() >= OpenGLESImage.jget_TYPE()):
            var openGLESImage = SwtOpenGLESImageBridge.getOpenGLESImage_1(image)
            if JThrowable.any_pending and JThrowable.pending != null: return
            openGLESImage.openGLESImageProperties.angle = totalAngle
            return
        else:
            PreLogUtil.put_3((J.jstrs((J.jstrs((J.jstrs("OpenGL but image is: ") + J.jstr(image))) + J.jstrs(" type: "))) + J.jstr(image.getType_0())), self, "rotateImage")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalSwtImage = (originalImage2.getImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gc = null
    var copySwtImage = null
    if image.isMutable_0():
        var swtImage = image
        copySwtImage = swtImage.getImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        gc = swtImage.getGc_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageSwtRotationUtil.rotateImage_4(originalSwtImage, copySwtImage, gc, totalAngle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        PreLogUtil.put_3((J.jstrs("No rotation for: ") + J.jstrs(J.d_toString_0(image))), self, "rotateImage")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createRotatedImage_2(originalImage, rotationInDegrees):
    return originalImage

