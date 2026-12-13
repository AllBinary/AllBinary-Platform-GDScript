# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESGL11ExtImage
extends OpenGLESImage

const jinterfaces_OpenGLESGL11ExtImage = " "
const jclassname_OpenGLESGL11ExtImage = "org.allbinary.image.opengles.OpenGLESGL11ExtImage"
var logUtil = null
var a = 0
var rectangle = null

func jfields_OpenGLESGL11ExtImage():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OpenGLESGL11ExtImage_3(image, bitmapFactory, textureFactory):
    super.jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory)
    self.jfields_OpenGLESGL11ExtImage()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    onDisplayChangeEvent_1(DisplayInfoSingleton.getInstance_0().displayChangeEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangle = [0, getHeight_0(), getWidth_0(), (((int(-getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func onDisplayChangeEvent_1(displayChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onResize")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.a = (((int(DisplayInfoSingleton.getInstance_0().getLastHeight_0() - getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onResize", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(gl):
    onDisplayChangeEvent_1(DisplayInfoSingleton.getInstance_0().displayChangeEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gl11 = gl
    if super.initTexture_1(gl11):
        self.textureFactory.load_6(gl11, GL10.jget_GL_TEXTURE_2D(), 0, self, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl11.glTexParameteriv_4(GL10.jget_GL_TEXTURE_2D(), GL11Ext.jget_GL_TEXTURE_CROP_RECT_OES(), self.rectangle, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl11.glDisable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        OpenGLLogUtil.getInstance_0().logError_2(gl11, self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func draw_4(gl, x, y, z):
    gl.glEnable_1(GL10.jget_GL_TEXTURE_2D())
    if JThrowable.any_pending and JThrowable.pending != null: return
    gl.glBindTexture_2(GL10.jget_GL_TEXTURE_2D(), self.openGLESImageProperties.textureID)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gl11Ext = gl
    gl11Ext.glDrawTexfOES_5(J.jtofloat(x), J.jtofloat(((((int(self.a - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))), J.jtofloat(z), J.jtofloat(getWidth_0()), J.jtofloat(getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    gl.glDisable_1(GL10.jget_GL_TEXTURE_2D())
    if JThrowable.any_pending and JThrowable.pending != null: return

