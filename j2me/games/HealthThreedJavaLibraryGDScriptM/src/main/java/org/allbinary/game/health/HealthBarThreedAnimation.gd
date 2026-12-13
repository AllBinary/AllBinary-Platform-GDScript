# Generated Code Do Not Modify
# package org.allbinary.game.health
class_name HealthBarThreedAnimation
extends HealthBarAnimation

const jinterfaces_HealthBarThreedAnimation = " "
const jclassname_HealthBarThreedAnimation = "org.allbinary.game.health.HealthBarThreedAnimation"
var rectangle = null
var basicColorFactory_HealthBarThreedAnimation = null
var object3dProcessor = null

func jfields_HealthBarThreedAnimation():
    self.basicColorFactory_HealthBarThreedAnimation = BasicColorFactory.getInstance_0()
    self.object3dProcessor = Object3dProcessorUtil.getInstance_0().getInstanceObject3dProcessor_0()
    return self

func jinit_HealthBarThreedAnimation_2(layerInterface, location):
    super.jinit_HealthBarAnimation_2(layerInterface, location)
    self.jfields_HealthBarThreedAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicColor = self.basicColorFactory_HealthBarThreedAnimation.GREEN
    self.colorP = J.d_intValue_0(self.basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangle = Rectangle.new().jinit_Rectangle_5(0, 0, 1, 1, self.basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangle.setDoubleSidedEnabled_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangle.setNormalsEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rectangle.setTexturesEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateColor_0():
    var colorBufferList = self.rectangle.getVertices_0().getColor4BufferList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = colorBufferList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = size
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            colorBufferList.set_2(index, self.basicColor)
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSize_0():
    var number3dBufferList = self.rectangle.getVertices_0().getPointsOnFacesNumber3dBufferList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = self.x2
    var height = (self.thickness * 2)
    var segsH = 1
    var segsW = 1
    var row = 0
    var col = 0
    var w = J.jtofloat(J.jdiv(width, segsW))
    var h = J.jtofloat(J.jdiv(height, segsH))
    var width5 = J.jtofloat(J.jtofloat(width) / 2.0)
    var height5 = J.jtofloat(J.jtofloat(height) / 2.0)
    var index = 0
    if true:
        row = 0
        while (row <= segsH):
            if true:
                col = 0
                while (col <= segsW):
                    var jtemp4 = index
                    index = J.jint(index + 1)
                    number3dBufferList.set_4(jtemp4, J.jtofloat(J.jtofloat(J.jtofloat(col) * w) - width5), J.jtofloat(J.jtofloat(J.jtofloat(row) * h) - height5), 0.0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    col = J.jint(col + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onHealthChange_1(newX2):
    super.onHealthChange_1(newX2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateColor_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateSize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    var openGLESGraphics = graphics
    var gl = openGLESGraphics.getGl10_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewPosition = self.allbinaryLayer.getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var positionNumber3d = self.rectangle.getPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    positionNumber3d.x = (-(J.jtofloat(viewPosition.getX_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    positionNumber3d.z = (-(J.jtofloat(viewPosition.getY_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    positionNumber3d.y = J.jtofloat((((int(viewPosition.getZ_0() + self.allbinaryLayer.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.object3dProcessor.drawObject_2(gl, self.rectangle)
    if JThrowable.any_pending and JThrowable.pending != null: return

