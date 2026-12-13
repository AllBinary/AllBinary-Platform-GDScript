# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name LinesGraphicItem
extends JObject

const jinterfaces_LinesGraphicItem = " GraphicItemInterface "
const jclassname_LinesGraphicItem = "org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem"
var logUtil = null
var commonStrings = null
var gameInputStrings = null
var treeNode = null
var pointTreeNodeVector = null
var currentMousePoint = null
var fulcrumPoint = null
var active = false
var theta = 0.0
var color = null
var points = null
static var RECT = "rect"
static func jget_RECT():
    return RECT
static func jset_RECT(value):
    RECT = value
    return value
static var ARC = "arc"
static func jget_ARC():
    return ARC
static func jset_ARC(value):
    ARC = value
    return value
static var STRING = "string"
static func jget_STRING():
    return STRING
static func jset_STRING(value):
    STRING = value
    return value
static var CHAR = "char"
static func jget_CHAR():
    return CHAR
static func jset_CHAR(value):
    CHAR = value
    return value
static var IMAGE = "image"
static func jget_IMAGE():
    return IMAGE
static func jset_IMAGE(value):
    IMAGE = value
    return value
static var item = 0
static func jget_item():
    return item
static func jset_item(value):
    item = value
    return value
static var NAME = "Line Tool"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_LinesGraphicItem():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.gameInputStrings = GameInputStrings.getInstance_0()
    self.color = JColor.new().jinit_JColor_1_int(J.d_intValue_0(BasicColorFactory.getInstance_0().WHITE))
    return self

func jinit_LinesGraphicItem_0():
    super.jinit_JObject_0()
    self.jfields_LinesGraphicItem()
    self.points = Points.new().jinit_Points_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.active = true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.CONSTRUCTOR, e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_LinesGraphicItem_1(linesNode):
    super.jinit_JObject_0()
    self.jfields_LinesGraphicItem()
    self.points = Points.new().jinit_Points_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.active = false
    var lineNodes = DomHelper.getInstance_0().getWithoutTextNodes_1(linesNode.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var numberOfLines = lineNodes.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < numberOfLines):
            var lineNode = lineNodes.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var pointNodes = DomHelper.getInstance_0().getWithoutTextNodes_1(lineNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var pointOneNode = DomHelper.getInstance_0().searchNodeList_2(PointsDomUtil.getInstance_0().POINTONE, pointNodes)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            addPoint_1_NodeList(pointOneNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if (index == (((int(numberOfLines - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                var pointTwoNode = DomHelper.getInstance_0().searchNodeList_2(PointsDomUtil.getInstance_0().POINTTWO, pointNodes)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                addPoint_1_NodeList(pointTwoNode.getChildNodes_0())
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (numberOfLines == 0):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Lines node does not contain a line"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.treeNode = DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1((PointsDomUtil.getInstance_0().LINES + LinesGraphicItem.item))
    if JThrowable.any_pending and JThrowable.pending != null: return
    LinesGraphicItem.item = J.jint(LinesGraphicItem.item + 1)
    self.points.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pointTreeNodeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fulcrumPoint = PointFactory.getInstance_0().createXY_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func translate_2(x, y):
    StatusFactory.getInstance_0().setStatus_1((J.jstrs("Translating: ") + J.jstr(self.points.getPoints_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicGraphicsPipeline = BasicGraphicsPipeline.new().jinit_BasicGraphicsPipeline_1(self.points.getPoints_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    basicGraphicsPipeline.translate_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.points = Points.new().jinit_Points_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.points.addPoints_1(basicGraphicsPipeline.getMatrix_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRotate_1(theta):
    while (theta > (2 * Math.PI_)):
        theta = (theta - (2 * Math.PI_))
    while (theta < 0.0):
        theta = (theta + (2 * Math.PI_))
    self.theta = theta

func addRotate_1(theta):
    setRotate_1((self.theta + theta))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAngle_1(angle):
    setRotate_1(Math.toRadians_1(angle))
    if JThrowable.any_pending and JThrowable.pending != null: return

func addAngle_1(angle):
    setRotate_1((self.theta + Math.toRadians_1(angle)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTreeNode_0():
    return self.treeNode

func getName_0():
    return LinesGraphicItem.NAME

static func getStaticName_0():
    return LinesGraphicItem.NAME

func addPoint_1_NodeList(pointNodes):
    var list = DomHelper.getInstance_0().getWithoutTextNodes_1(pointNodes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xNode = DomHelper.getInstance_0().searchNodeList_2(PositionStrings.getInstance_0().X, list)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xTextNode = xNode.getFirstChild_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xInteger = xTextNode.getNodeValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yNode = DomHelper.getInstance_0().searchNodeList_2(PositionStrings.getInstance_0().Y, list)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yTextNode = yNode.getFirstChild_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yInteger = yTextNode.getNodeValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = PointFactory.getInstance_0().createXY_2(J.d_intValue_0(xInteger), J.d_intValue_0(yInteger))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addPoint_1_GPoint(point)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPoint_1_GPoint(point):
    self.points.getPoints_0().add_1(point)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(point), self, "addPoint")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pointTreeNodeVector.add_1(DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1(J.d_toString_0(point)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.treeNode.add_1(self.pointTreeNodeVector.get_1((((int(self.pointTreeNodeVector.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func removePoint_0():
    var point = null
    if (self.points.getSize_0() > 0):
        var lastPoint = (((int(self.points.getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        point = self.points.getPoints_0().removeAt_1(lastPoint)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var index = (((int(self.pointTreeNodeVector.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (index > 0):
            self.treeNode.remove_1(self.pointTreeNodeVector.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.pointTreeNodeVector.remove_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return point

func isActive_0():
    return self.active

func deactivate_0():
    self.active = false

func activate_0():
    self.active = true

func duplicatePoints_1(list):
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var point = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (point != null):
                self.points.getPoints_0().add_1(PointFactory.getInstance_0().createXY_2(point.getX_0(), point.getY_0()))
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.pointTreeNodeVector.add_1(DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1(J.d_toString_0(point)))
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.treeNode.add_1(self.pointTreeNodeVector.get_1((((int(self.pointTreeNodeVector.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicate_0():
    var linesGraphicItem = LinesGraphicItem.new().jinit_LinesGraphicItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    linesGraphicItem.duplicatePoints_1(self.points.getPoints_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    linesGraphicItem.deactivate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return linesGraphicItem

func getAngle_0():
    return Math.toDegrees_1(self.theta)

func setFulcrumPoint_1(point):
    self.fulcrumPoint = point

func paint_5(g, canvasAngle, dimension, x, y):
    while true:
        var graphics = g
        graphics.setColor_1(getColor_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        graphics.setStroke_1(BasicStroke.new().jinit_BasicStroke_1(x))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (isActive_0() and (self.currentMousePoint != null)):
            self.points.getPoints_0().add_1(self.currentMousePoint)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tempPointVector = PointsUtil.getInstance_0().doTransforms_3(self.points.getPoints_0(), canvasAngle, PointFactory.getInstance_0().createXY_2(dimension.getWidth_0(), dimension.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (isActive_0() and (self.currentMousePoint != null)):
            self.currentMousePoint = self.points.getPoints_0().removeAt_1((((int(self.points.getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = tempPointVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var firstPoint = null
        if (size > 0):
            firstPoint = tempPointVector.get_1(0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 1
            while (index < size):
                var secondPoint = tempPointVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                graphics.drawLine_4((((int(((((int(firstPoint.getX_0() * x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (J.jdiv(x, 4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(((((int(firstPoint.getY_0() * y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (J.jdiv(y, 4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(((((int(secondPoint.getX_0() * x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (J.jdiv(x, 4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(((((int(secondPoint.getY_0() * y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - (J.jdiv(y, 4))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                if JThrowable.any_pending and JThrowable.pending != null: break
                firstPoint = secondPoint
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toDom_1(canvasDom):
    return PointsDomUtil.getInstance_0().toDom_2(canvasDom, self.points.getPoints_0())

func isValid_0():
    return self.points.isValid_0()

func getPointsInterface_0():
    return self.points

func setPointsInterface_1(points):
    self.points = points

func getColor_0():
    return self.color

func setColor_1(color):
    self.color = color

func mouseClicked_3(mouseEvent, x, y):
    while true:
        var mousePoint = PointFactory.getInstance_0().createXY_2(mouseEvent.getPoint_0().x, mouseEvent.getPoint_0().y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(((mouseEvent.getModifiers_0() & mouseEvent.BUTTON1_MASK)), mouseEvent.BUTTON1_MASK):
            var point = PointFactory.getInstance_0().createXY_2(J.jdiv(mousePoint.getX_0(), x), J.jdiv(mousePoint.getY_0(), y))
            if JThrowable.any_pending and JThrowable.pending != null: break
            StatusFactory.getInstance_0().setStatus_1((J.jstrs("Line Point Added: ") + J.jstrs(J.d_toString_0(point))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            addPoint_1_GPoint(point)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif J.jsame(((mouseEvent.getModifiers_0() & mouseEvent.BUTTON3_MASK)), mouseEvent.BUTTON3_MASK):
            StatusFactory.getInstance_0().setStatus_1("Line Point Removed")
            if JThrowable.any_pending and JThrowable.pending != null: break
            removePoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.currentMousePoint = mousePoint
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseEntered_1(mouseEvent):
    pass

func mouseExited_1(mouseEvent):
    pass

func mousePressed_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    pass

func mouseReleased_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    pass

func mouseDragged_3(mouseEvent, xPixelsPerCell, yPixelsPerCell):
    pass

func mouseMoved_3(mouseEvent, x, y):
    while true:
        var mousePoint = PointFactory.getInstance_0().createXY_2(mouseEvent.getPoint_0().x, mouseEvent.getPoint_0().y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var point = PointFactory.getInstance_0().createXY_2(J.jdiv(mousePoint.getX_0(), x), J.jdiv(mousePoint.getY_0(), y))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.currentMousePoint = point
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "mouseMoved", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyPressed_1(keyEvent):
    while true:
        var keyCode = keyEvent.getKeyCode_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (keyCode == keyEvent.VK_ESCAPE):
            StatusFactory.getInstance_0().setStatus_1("Deactivated")
            if JThrowable.any_pending and JThrowable.pending != null: break
            deactivate_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (keyCode == keyEvent.VK_UP):
            translate_2(0, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (keyCode == keyEvent.VK_DOWN):
            translate_2(0, 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (keyCode == keyEvent.VK_LEFT):
            translate_2((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (keyCode == keyEvent.VK_RIGHT):
            translate_2(1, 0)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.gameInputStrings.KEY_PRESSED, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyEvent):
    pass

func keyTyped_1(keyEvent):
    pass

