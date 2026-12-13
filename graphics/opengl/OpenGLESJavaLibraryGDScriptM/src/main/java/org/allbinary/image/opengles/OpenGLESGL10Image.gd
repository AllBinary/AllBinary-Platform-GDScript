# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESGL10Image
extends OpenGLESImage

const jinterfaces_OpenGLESGL10Image = " "
const jclassname_OpenGLESGL10Image = "org.allbinary.image.opengles.OpenGLESGL10Image"
var textureVertexFloatBuffer = null
var realOpenGLESImageDraw = null
var openGLESImageDraw = null

func jfields_OpenGLESGL10Image():
    self.textureVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
    self.realOpenGLESImageDraw = OpenGLESGL10Image.JAnon1.jnew(self).jinit_OpenGLESImageDraw_0().jfields_JAnon1()
    self.openGLESImageDraw = OpenGLESImageDraw.getInstance_0()
    return self

func jinit_OpenGLESGL10Image_3(image, bitmapFactory, textureFactory):
    super.jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory)
    self.jfields_OpenGLESGL10Image()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initVertices_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initVertices_0():
    self.textureVertexFloatBuffer.put_1(0.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(0.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(0.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(1.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.put_1(0.0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textureVertexFloatBuffer.rewind_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func set_1(gl):
    var gl10 = gl
    if super.initTexture_1(gl10):
        self.textureFactory.load_6(gl10, GL10.jget_GL_TEXTURE_2D(), 0, self, 0, true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl10.glDisable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.openGLESImageDraw = self.realOpenGLESImageDraw
        OpenGLLogUtil.getInstance_0().logError_2(gl10, self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z):
    self.openGLESImageDraw.drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func draw_4(gl, x, y, z):
    self.openGLESImageDraw.draw_4(gl, x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends OpenGLESImageDraw:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        self.glUtil = GLUtil.getInstance_0()
        self.displayInfoSingleton = DisplayInfoSingleton.getInstance_0()
        self.textureVertexFloatBuffer = self.textureVertexFloatBuffer
        self.regionTextureRectangleFloatArray = J.jnewarray(8, 0.0)
        self.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
        self.regionRectangleFloatArray = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
        self.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
        self.openGLESImageProperties = self.openGLESImageProperties
        return self
    var glUtil = null
    var displayInfoSingleton = null
    var textureVertexFloatBuffer = null
    var regionTextureRectangleFloatArray = null
    var regionTextureVertexFloatBuffer = null
    var regionRectangleFloatArray = null
    var regionRectangleVertexFloatBuffer = null
    var openGLESImageProperties = null
    
    func drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z):
        var imageWidth = self.jouter.getWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var imageHeight = self.jouter.getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionRectangleFloatArray[7] = J.jtofloat(viewHeight)
        self.regionRectangleFloatArray[1] = (self.regionRectangleFloatArray[7] - height)
        self.regionRectangleFloatArray[3] = width
        self.regionRectangleFloatArray[4] = self.regionRectangleFloatArray[1]
        self.regionRectangleFloatArray[9] = self.regionRectangleFloatArray[3]
        self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[7]
        self.regionTextureRectangleFloatArray[0] = (x_src / imageWidth)
        self.regionTextureRectangleFloatArray[1] = (((y_src + height)) / imageHeight)
        self.regionTextureRectangleFloatArray[2] = (((x_src + width)) / imageWidth)
        self.regionTextureRectangleFloatArray[3] = self.regionTextureRectangleFloatArray[1]
        self.regionTextureRectangleFloatArray[4] = self.regionTextureRectangleFloatArray[0]
        self.regionTextureRectangleFloatArray[5] = (y_src / imageHeight)
        self.regionTextureRectangleFloatArray[6] = self.regionTextureRectangleFloatArray[2]
        self.regionTextureRectangleFloatArray[7] = self.regionTextureRectangleFloatArray[5]
        var u_center = (((self.regionTextureRectangleFloatArray[0] + self.regionTextureRectangleFloatArray[2])) / 2.0)
        var v_center = (((self.regionTextureRectangleFloatArray[5] + self.regionTextureRectangleFloatArray[1])) / 2.0)
        self.glUtil.rotateUVs_4(self.regionTextureRectangleFloatArray, J.jtofloat((((int(-self.openGLESImageProperties.angle) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), u_center, v_center)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glPushMatrix_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var imageProcessor = jouter.imageProcessor
        jouter.openGLESImageTranslate.translate_4(gl, self.jouter, J.jtofloat(x), J.jtofloat((-y)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        imageProcessor.scale_3(gl, self.openGLESImageProperties.scaleX, self.openGLESImageProperties.scaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        imageProcessor.colorMask_5(gl, self.openGLESImageProperties.redf, self.openGLESImageProperties.greenf, self.openGLESImageProperties.bluef, self.openGLESImageProperties.alphaf)
        if JThrowable.any_pending and JThrowable.pending != null: return
        jouter.openGLESImageTranslate.translate2_2(gl, self.jouter)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionRectangleVertexFloatBuffer.put_1(self.regionRectangleFloatArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.position_2(self.regionRectangleVertexFloatBuffer, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glVertexPointer_4(3, GL10.jget_GL_FLOAT(), 0, self.regionRectangleVertexFloatBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnableClientState_1(GL10.jget_GL_VERTEX_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glBindTexture_2(GL10.jget_GL_TEXTURE_2D(), self.openGLESImageProperties.textureID)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnableClientState_1(GL10.jget_GL_TEXTURE_COORD_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionTextureVertexFloatBuffer.put_1(self.regionTextureRectangleFloatArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.position_2(self.regionTextureVertexFloatBuffer, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glTexCoordPointer_4(2, GL10.jget_GL_FLOAT(), 0, self.regionTextureVertexFloatBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDrawArrays_3(GL10.jget_GL_TRIANGLE_STRIP(), 0, 4)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisableClientState_1(GL10.jget_GL_VERTEX_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisableClientState_1(GL10.jget_GL_TEXTURE_COORD_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glPopMatrix_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func draw_4(gl, x, y, z):
        var width = self.jouter.getWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var height = self.jouter.getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionRectangleFloatArray[7] = J.jtofloat(self.displayInfoSingleton.getLastHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionRectangleFloatArray[1] = (self.regionRectangleFloatArray[7] - height)
        self.regionRectangleFloatArray[3] = J.jtofloat(width)
        self.regionRectangleFloatArray[4] = self.regionRectangleFloatArray[1]
        self.regionRectangleFloatArray[9] = self.regionRectangleFloatArray[3]
        self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[7]
        self.regionTextureRectangleFloatArray[0] = 0.0
        self.regionTextureRectangleFloatArray[1] = 1.0
        self.regionTextureRectangleFloatArray[2] = 1.0
        self.regionTextureRectangleFloatArray[3] = 1.0
        self.regionTextureRectangleFloatArray[4] = 0.0
        self.regionTextureRectangleFloatArray[5] = 0.0
        self.regionTextureRectangleFloatArray[6] = 1.0
        self.regionTextureRectangleFloatArray[7] = 0.0
        gl.glPushMatrix_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        jouter.openGLESImageTranslate.translate_4(gl, self.jouter, J.jtofloat(x), J.jtofloat((-y)))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var imageProcessor = jouter.imageProcessor
        imageProcessor.scale_3(gl, self.openGLESImageProperties.scaleX, self.openGLESImageProperties.scaleY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        imageProcessor.colorMask_5(gl, self.openGLESImageProperties.redf, self.openGLESImageProperties.greenf, self.openGLESImageProperties.bluef, self.openGLESImageProperties.alphaf)
        if JThrowable.any_pending and JThrowable.pending != null: return
        jouter.openGLESImageTranslate.translate2_2(gl, self.jouter)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.regionRectangleVertexFloatBuffer.put_1(self.regionRectangleFloatArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.position_2(self.regionRectangleVertexFloatBuffer, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glVertexPointer_4(3, GL10.jget_GL_FLOAT(), 0, self.regionRectangleVertexFloatBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnableClientState_1(GL10.jget_GL_VERTEX_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glBindTexture_2(GL10.jget_GL_TEXTURE_2D(), self.openGLESImageProperties.textureID)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glEnableClientState_1(GL10.jget_GL_TEXTURE_COORD_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.rotateUVs_4(self.regionTextureRectangleFloatArray, J.jtofloat((((int(-self.openGLESImageProperties.angle) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), 0.5, 0.5)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.position_2(self.textureVertexFloatBuffer, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.textureVertexFloatBuffer.put_1(self.regionTextureRectangleFloatArray)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.glUtil.position_2(self.textureVertexFloatBuffer, 0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glTexCoordPointer_4(2, GL10.jget_GL_FLOAT(), 0, self.textureVertexFloatBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDrawArrays_3(GL10.jget_GL_TRIANGLE_STRIP(), 0, 4)
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisableClientState_1(GL10.jget_GL_VERTEX_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisableClientState_1(GL10.jget_GL_TEXTURE_COORD_ARRAY())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glDisable_1(GL10.jget_GL_TEXTURE_2D())
        if JThrowable.any_pending and JThrowable.pending != null: return
        gl.glPopMatrix_0()
        if JThrowable.any_pending and JThrowable.pending != null: return

