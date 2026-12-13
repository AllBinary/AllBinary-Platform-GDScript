# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name SelectionTool
extends JObject

const jinterfaces_SelectionTool = " GraphicItemInterface "
const jclassname_SelectionTool = "org.allbinary.graphics.j2me.workarea.tools.SelectionTool"
var logUtil = null
var commonStrings = null
var canvasJPanel = null
var active = true
var controlIdDown = false
var rectColor = null
var startPoint = null
var endPoint = null
static var NAME = "Selection Tool"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_SelectionTool():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.rectColor = JColor.new().jinit_JColor_1_int(J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
    self.startPoint = PointFactory.getInstance_0().ZERO_ZERO
    self.endPoint = self.startPoint
    return self

func jinit_SelectionTool_1(canvasJPanel):
    super.jinit_JObject_0()
    self.jfields_SelectionTool()
    self.canvasJPanel = canvasJPanel
    return self

func setColor_1(color):
    pass

func getTreeNode_0():
    return J.jnil()

func getPointsInterface_0():
    return J.jnil()

func setPointsInterface_1(points):
    pass

func isValid_0():
    return true

func isActive_0():
    return self.active

func deactivate_0():
    pass

func activate_0():
    pass

func setFulcrumPoint_1(point):
    pass

func translate_2(x, y):
    pass

func setRotate_1(theta):
    pass

func addRotate_1(theta):
    pass

func setAngle_1(angle):
    pass

func addAngle_1(angle):
    pass

func getAngle_0():
    return 0.0

func makeSelection_0():
    var xRect = getXRect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xRect2 = (Math.abs_1((((int(self.endPoint.getX_0() - self.startPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + xRect)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yRect = getYRect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yRect2 = (Math.abs_1((((int(self.endPoint.getY_0() - self.startPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + yRect)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var hashMap = self.canvasJPanel.getGraphicItemHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItemArray = hashMap.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = hashMap.get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(item.getName_0(), LinesGraphicItem.getStaticName_0()):
                if RectangleCollisionPointUtil.allPointsInsideCell_7(xRect, yRect, xRect2, yRect2, item.getPointsInterface_0().getPoints_0(), self.canvasJPanel.getXPixelsPerWorkAreaPixel_0(), self.canvasJPanel.getYPixelsPerWorkAreaPixel_0()):
                    item.setColor_1(JColor.jget_YELLOW())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    item.activate_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (not self.controlIdDown):
                    item.setColor_1(JColor.jget_WHITE())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    item.deactivate_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getXRect_0():
    var xDiff = (((int(self.endPoint.getX_0() - self.startPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var xRect = self.startPoint.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (xDiff < 0):
        xRect = self.endPoint.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return xRect

func getYRect_0():
    var yDiff = (((int(self.endPoint.getY_0() - self.startPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var yRect = self.startPoint.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (yDiff < 0):
        yRect = self.endPoint.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return yRect

func paint_5(g, canvasAngle, dimension, x, y):
    g.setColor_1(self.rectColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xRect = getXRect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = Math.abs_1((((int(self.endPoint.getX_0() - self.startPoint.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yRect = getYRect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = Math.abs_1((((int(self.endPoint.getY_0() - self.startPoint.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    g.drawRect_4(xRect, yRect, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toDom_1(canvasDom):
    return J.jnil()

func removePoint_0():
    return J.jnil()

func addPoint_1(point):
    pass

func getName_0():
    return SelectionTool.NAME

static func getStaticName_0():
    return SelectionTool.NAME

func mouseClicked_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    pass

func mouseMoved_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    pass

func mouseEntered_1(mouseEvent):
    pass

func mouseExited_1(mouseEvent):
    pass

func mousePressed_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    self.logUtil.putF_3(self.commonStrings.START, self, MouseStrings.getInstance_0().MOUSE_PRESSED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.startPoint = PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.endPoint = self.startPoint

func mouseReleased_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    self.logUtil.putF_3(self.commonStrings.START, self, MouseStrings.getInstance_0().MOUSE_RELEASED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.endPoint = PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.active = false
    makeSelection_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseDragged_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    self.endPoint = PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyPressed_1(keyEvent):
    if J.jsame(keyEvent.getKeyCode_0(), keyEvent.VK_CONTROL):
        self.controlIdDown = true
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyEvent):
    if J.jsame(keyEvent.getKeyCode_0(), keyEvent.VK_CONTROL):
        self.controlIdDown = false
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyTyped_1(keyEvent):
    pass

func duplicate_0():
    return J.jnil()

