# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESImage
extends JImage

const jinterfaces_OpenGLESImage = " OpenGLSurfaceChangedInterface "
const jclassname_OpenGLESImage = "org.allbinary.image.opengles.OpenGLESImage"
var logUtil = null
var commonStrings = null
var textureFactory = null
var openGLBitmap = null
var imageProcessor = null
var openGLESImageTranslate = null
var openGLESImageProperties = null
static var NULL_OPENGL_IMAGE = null
static func jget_NULL_OPENGL_IMAGE():
    jclinit_OpenGLESImage()
    return NULL_OPENGL_IMAGE
static func jset_NULL_OPENGL_IMAGE(value):
    jclinit_OpenGLESImage()
    NULL_OPENGL_IMAGE = value
    return value
static var texture2dList = null
static func jget_texture2dList():
    jclinit_OpenGLESImage()
    return texture2dList
static func jset_texture2dList(value):
    jclinit_OpenGLESImage()
    texture2dList = value
    return value
static var TYPE_OpenGLESImage = 4
static func jget_TYPE():
    jclinit_OpenGLESImage()
    return TYPE_OpenGLESImage
static func jset_TYPE(value):
    jclinit_OpenGLESImage()
    TYPE_OpenGLESImage = value
    return value

static var jclinitstate_OpenGLESImage = false
static func jclinit_OpenGLESImage():
    if jclinitstate_OpenGLESImage:
        return
    jclinitstate_OpenGLESImage = true
    NULL_OPENGL_IMAGE = OpenGLESImage.new().jinit_OpenGLESImage_3(NullImage.jget_NULL_IMAGE(), PlatformBitmapBaseFactory.jget_NULL_PLATFORM_BITMAP_BASE_FACTORY(), PlatformTextureBaseFactory.jget_NULL_PLATFORM_TEXTURE_BASE_FACTORY())
    texture2dList = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_OpenGLESImage():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageProcessor = OpenGLESImageProcessor.getInstance_0()
    self.openGLESImageTranslate = OpenGLESImageTranslate.getInstance_0()
    self.openGLESImageProperties = OpenGLESImageProperties.new().jinit_OpenGLESImageProperties_0()
    return self

func jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory):
    jclinit_OpenGLESImage()
    super.jinit_JImage_2(image.getName_0(), PostLoadImageProcessor.jget_NULL_POST_LOAD_IMAGE_PROCESSOR())
    self.jfields_OpenGLESImage()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.openGLBitmap = bitmapFactory.createBitmap_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.textureFactory = textureFactory
    OpenGLImageCacheFactory.getInstance_0().init_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.platformImage = OpenGLESPostLoadPlatformImage.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getHeight_0():
    return J.jd2i(((self.openGLBitmap.getHeight_0() * self.openGLESImageProperties.scaleY2)))

func getWidth_0():
    return J.jd2i(((self.openGLBitmap.getWidth_0() * self.openGLESImageProperties.scaleX2)))

func set_1(gl):
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return

func initTexture_1(gl):
    if (not OpenGLESImage.texture2dList.contains_1(self)):
        OpenGLESImage.texture2dList.add_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var textures = J.jnewarray(1, 0)
        gl.glEnable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (self.openGLESImageProperties.textureID != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            textures[0] = self.openGLESImageProperties.textureID
            gl.glDeleteTextures_3(1, textures, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gl.glGenTextures_3(1, textures, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.openGLESImageProperties.textureID = textures[0]
        gl.glBindTexture_2(GL10.jget_GL_TEXTURE_2D(), self.openGLESImageProperties.textureID)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gl.glTexParameterf_3(GL10.jget_GL_TEXTURE_2D(), GL10.jget_GL_TEXTURE_MIN_FILTER(), GL10.jget_GL_NEAREST())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gl.glTexParameterf_3(GL10.jget_GL_TEXTURE_2D(), GL10.jget_GL_TEXTURE_WRAP_S(), GL10.jget_GL_CLAMP_TO_EDGE())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        gl.glTexParameterf_3(GL10.jget_GL_TEXTURE_2D(), GL10.jget_GL_TEXTURE_WRAP_T(), GL10.jget_GL_CLAMP_TO_EDGE())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z):
    pass

func draw_4(gl, x, y, z):
    pass

func getType_0():
    return OpenGLESImage.TYPE_OpenGLESImage

func toString_0():
    var graphicsStrings = GraphicsStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(getName_0()).append_1(super.toString_0()).append_1(graphicsStrings.OPACITY).appendfloat_1(self.openGLESImageProperties.alphaf))

