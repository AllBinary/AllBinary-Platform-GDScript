# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLImageCache
extends ImageCache

const jinterfaces_OpenGLImageCache = " "
const jclassname_OpenGLImageCache = "org.allbinary.image.opengles.OpenGLImageCache"
var imageCache = null
var preResourceImageUtil = null
var gl = null
var lock_OpenGLImageCache = null
var list = null
var renderer = null

func jfields_OpenGLImageCache():
    self.imageCache = ImageCacheFactory.getInstance_0()
    self.preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    self.gl = NullGL10.jget_NULL_GL10()
    self.lock_OpenGLImageCache = SynchObject.new().jinit_SynchObject_0()
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.renderer = AllBinaryRendererBase3.new().jinit_AllBinaryRendererBase3_0()
    return self

func jinit_OpenGLImageCache_0():
    super.jinit_ImageCache_0()
    self.jfields_OpenGLImageCache()
    pass
    return self

func addListener_1(renderer):
    self.renderer = renderer

func update_1(gl):
    self.gl = gl
    if true:
        if true:
            var index = J.jint(self.list.size_0() - 1)
            while (index >= 0):
                var openGLESImage = (self.list.objectArray[index])
                if not J.jsame(openGLESImage, OpenGLESImage.jget_NULL_OPENGL_IMAGE()):
                    openGLESImage.set_1(gl)
                    if JThrowable.pending != null: return
                if JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

func createImage_3(caller, width, height):
    var textureSize = width
    if (height > width):
        textureSize = height
    while ((J.jrem(textureSize, 4)) != 0):
        textureSize = J.jint(textureSize + 1)
    width = textureSize
    height = textureSize
    var image2 = self.imageCache.get_3(caller, width, height)
    if JThrowable.pending != null: return J.jnil()
    var image = self.preResourceImageUtil.encapsulate_1(image2)
    if JThrowable.pending != null: return J.jnil()
    if true:
        if not J.jsame(image, NullImage.jget_NULL_IMAGE()):
            self.list.add_1(image)
            if JThrowable.pending != null: return J.jnil()
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    return image

func createImageFromInputStream_2(key, inputStream):
    var cachedImage = self.imageCache.getWithKey_1(key)
    if JThrowable.pending != null: return J.jnil()
    var image = self.preResourceImageUtil.encapsulate_1(cachedImage)
    if JThrowable.pending != null: return J.jnil()
    if true:
        if not J.jsame(image, NullImage.jget_NULL_IMAGE()):
            self.list.add_1(image)
            if JThrowable.pending != null: return J.jnil()
        if JThrowable.pending != null: return J.jnil()
    if JThrowable.pending != null: return J.jnil()
    return image

func getGlP_0():
    return self.gl

func init_1(image):
    while true:
        if true:
            if self.list.contains_1(image):
                JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
                break
            if JThrowable.pending != null: break
            self.list.add_1(image)
            if JThrowable.pending != null: break
        if JThrowable.pending != null: break
        self.renderer.add_1(image)
        if JThrowable.pending != null: break
        break
    if JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.pending != null: return
    if JThrowable.pending != null: return

