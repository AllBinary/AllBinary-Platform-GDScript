# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageJ2MEScaleUtil
extends JObject

const jinterfaces_ImageJ2MEScaleUtil = " "
const jclassname_ImageJ2MEScaleUtil = "org.allbinary.media.image.ImageJ2MEScaleUtil"
static var instance = null
static func jget_instance():
    jclinit_ImageJ2MEScaleUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageJ2MEScaleUtil()
    instance = value
    return value

static var jclinitstate_ImageJ2MEScaleUtil = false
static func jclinit_ImageJ2MEScaleUtil():
    if jclinitstate_ImageJ2MEScaleUtil:
        return
    jclinitstate_ImageJ2MEScaleUtil = true
    instance = ImageJ2MEScaleUtil.new().jinit_ImageJ2MEScaleUtil_0()

func jfields_ImageJ2MEScaleUtil():
    return self

static func getInstance_0():
    jclinit_ImageJ2MEScaleUtil()
    return ImageJ2MEScaleUtil.instance

func jinit_ImageJ2MEScaleUtil_0():
    jclinit_ImageJ2MEScaleUtil()
    super.jinit_JObject_0()
    self.jfields_ImageJ2MEScaleUtil()
    pass
    return self

func scaleArray_3(images, width, height):
    if true:
        var index = 0
        while (index < J.jlen(images)):
            var image = images[index]
            images[index] = ImageScaleUtil.getInstance_0().createImage2_7(GameFeatureImageCacheFactory.getInstance_0(), image, J.jtofloat(J.jtofloat(width) / 2.0), J.jtofloat(image.getWidth_0()), J.jtofloat(height), J.jtofloat(image.getHeight_0()), false)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return images

func scale_3(image, width, height):
    return ImageScaleUtil.getInstance_0().createImage2_7(GameFeatureImageCacheFactory.getInstance_0(), image, J.jtofloat(width), J.jtofloat(image.getWidth_0()), J.jtofloat(height), J.jtofloat(image.getHeight_0()), false)

