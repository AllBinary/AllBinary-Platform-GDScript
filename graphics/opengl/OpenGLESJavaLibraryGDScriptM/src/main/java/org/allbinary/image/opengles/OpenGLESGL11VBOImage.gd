# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESGL11VBOImage
extends OpenGLESImage

const jinterfaces_OpenGLESGL11VBOImage = " "
const jclassname_OpenGLESGL11VBOImage = "org.allbinary.image.opengles.OpenGLESGL11VBOImage"
var glUtil = null
var textureVertexFloatBuffer = null
var regionRectangleFloatArray = null
var regionRectangleVertexFloatBuffer = null
var regionTextureRectangleFloatArray = null
var regionTextureVertexFloatBuffer = null

func jfields_OpenGLESGL11VBOImage():
    self.glUtil = GLUtil.getInstance_0()
    self.textureVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
    self.regionRectangleFloatArray = [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
    self.regionRectangleVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
    self.regionTextureRectangleFloatArray = J.jnewarray(8, 0.0)
    self.regionTextureVertexFloatBuffer = ByteBuffer.allocateDirect_1((((int((((int(4 * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).order_1(ByteOrder.nativeOrder_0()).asFloatBuffer_0()
    return self

func jinit_OpenGLESGL11VBOImage_3(image, bitmapFactory, textureFactory):
    super.jinit_OpenGLESImage_3(image, bitmapFactory, textureFactory)
    self.jfields_OpenGLESGL11VBOImage()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initVertices_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.regionRectangleVertexFloatBuffer.put_1(FloatBuffer.wrap_1(self.regionRectangleFloatArray))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.regionTextureVertexFloatBuffer.put_1(FloatBuffer.wrap_1(self.regionTextureRectangleFloatArray))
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
        OpenGLLogUtil.getInstance_0().logError_2(gl10, self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z):
    self.regionRectangleFloatArray[0] = J.jtofloat(x)
    self.regionRectangleFloatArray[7] = J.jtofloat((((int(viewHeight - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    self.regionRectangleFloatArray[1] = J.jtofloat(self.regionRectangleFloatArray[7] - height)
    self.regionRectangleFloatArray[3] = J.jtofloat(J.jtofloat(x) + width)
    self.regionRectangleFloatArray[4] = self.regionRectangleFloatArray[1]
    self.regionRectangleFloatArray[6] = J.jtofloat(x)
    self.regionRectangleFloatArray[9] = self.regionRectangleFloatArray[3]
    self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[7]
    self.regionTextureRectangleFloatArray[0] = J.jtofloat(x_src / J.jtofloat(getWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionTextureRectangleFloatArray[1] = J.jtofloat((J.jtofloat(y_src + height)) / J.jtofloat(getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionTextureRectangleFloatArray[2] = J.jtofloat((J.jtofloat(x_src + width)) / J.jtofloat(getWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionTextureRectangleFloatArray[3] = self.regionTextureRectangleFloatArray[1]
    self.regionTextureRectangleFloatArray[4] = self.regionTextureRectangleFloatArray[0]
    self.regionTextureRectangleFloatArray[5] = J.jtofloat(y_src / J.jtofloat(getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionTextureRectangleFloatArray[6] = self.regionTextureRectangleFloatArray[2]
    self.regionTextureRectangleFloatArray[7] = self.regionTextureRectangleFloatArray[5]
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

func draw_4(gl, x, y, z):
    self.regionRectangleFloatArray[0] = J.jtofloat(x)
    self.regionRectangleFloatArray[7] = J.jtofloat(((((int(DisplayInfoSingleton.getInstance_0().getLastHeight_0() - y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionRectangleFloatArray[1] = J.jtofloat(self.regionRectangleFloatArray[7] - J.jtofloat(getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionRectangleFloatArray[3] = J.jtofloat(((((int(x + getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.regionRectangleFloatArray[4] = self.regionRectangleFloatArray[1]
    self.regionRectangleFloatArray[6] = J.jtofloat(x)
    self.regionRectangleFloatArray[9] = self.regionRectangleFloatArray[3]
    self.regionRectangleFloatArray[10] = self.regionRectangleFloatArray[7]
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

