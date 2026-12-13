# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
class_name CanvasDom
extends JObject

const jinterfaces_CanvasDom = " "
const jclassname_CanvasDom = "org.allbinary.graphics.j2me.workarea.canvas.CanvasDom"
var graphicsStrings = null
var graphicItemHashMap = null
var angle = 0.0
var dimension = null
var grid = null
static var FRAME = "frame"
static func jget_FRAME():
    return FRAME
static func jset_FRAME(value):
    FRAME = value
    return value
static var ROTATE = "rotate"
static func jget_ROTATE():
    return ROTATE
static func jset_ROTATE(value):
    ROTATE = value
    return value
static var SIZE = "size"
static func jget_SIZE():
    return SIZE
static func jset_SIZE(value):
    SIZE = value
    return value
static var X = "X"
static func jget_X():
    return X
static func jset_X(value):
    X = value
    return value
static var Y = "Y"
static func jget_Y():
    return Y
static func jset_Y(value):
    Y = value
    return value
static var ZOOM = "zoom"
static func jget_ZOOM():
    return ZOOM
static func jset_ZOOM(value):
    ZOOM = value
    return value
static var GRID = "grid"
static func jget_GRID():
    return GRID
static func jset_GRID(value):
    GRID = value
    return value
static var ENABLED = "enabled"
static func jget_ENABLED():
    return ENABLED
static func jset_ENABLED(value):
    ENABLED = value
    return value
static var POSSIBLE = "possible"
static func jget_POSSIBLE():
    return POSSIBLE
static func jset_POSSIBLE(value):
    POSSIBLE = value
    return value
static var GRAPHICITEMS = "graphicItems"
static func jget_GRAPHICITEMS():
    return GRAPHICITEMS
static func jset_GRAPHICITEMS(value):
    GRAPHICITEMS = value
    return value
static var REAL_SIZE = "realSize"
static func jget_REAL_SIZE():
    return REAL_SIZE
static func jset_REAL_SIZE(value):
    REAL_SIZE = value
    return value

func jfields_CanvasDom():
    self.graphicsStrings = GraphicsStrings.getInstance_0()
    return self

func jinit_CanvasDom_1_Node(canvasNode):
    super.jinit_JObject_0()
    self.jfields_CanvasDom()
    self.grid = Grid.new().jinit_Grid_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.grid.grid = PointFactory.getInstance_0().createXY_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dimension = IntegerDimension.new().jinit_IntegerDimension_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var name = canvasNode.getNodeName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.s_compareTo_1(name, CanvasDom.FRAME) == 0):
        self.graphicItemHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var angleNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.ROTATE, canvasNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var angleTextNode = angleNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var angle = J.d_doubleValue_0(float(angleTextNode.getNodeValue_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setAngle_1(angle)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var sizeNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.SIZE, canvasNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var xNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.X, sizeNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var xTextNode = xNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var x = J.d_intValue_0(xTextNode.getNodeValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var yNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.Y, sizeNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var yTextNode = yNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var y = J.d_intValue_0(yTextNode.getNodeValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setWorkArea_2(x, y)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var zoomNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.ZOOM, canvasNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var zoomTextNode = zoomNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.grid.setZoom_1(J.d_intValue_0(zoomTextNode.getNodeValue_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.GRID, canvasNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridSizeNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.SIZE, gridNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridXNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.X, gridSizeNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridXTextNode = gridXNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridX = J.d_intValue_0(gridXTextNode.getNodeValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridYNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.Y, gridSizeNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridYTextNode = gridYNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var gridY = J.d_intValue_0(gridYTextNode.getNodeValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        setGrid_2(gridX, gridY)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var enableNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.ENABLED, gridNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var enableTextNode = enableNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.grid.showGrid_1(J.d_booleanValue_0(enableTextNode.getNodeValue_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var possibleNode = DomHelper.getInstance_0().searchNodeList_2(CanvasDom.POSSIBLE, gridNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var possibleTextNode = possibleNode.getFirstChild_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.grid.isGridPossible = J.d_booleanValue_0(possibleTextNode.getNodeValue_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        var graphicItemNodeList = DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(CanvasDom.GRAPHICITEMS, canvasNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (graphicItemNodeList != null):
            self.graphicItemHashMap = GraphicItemFactory.getInstance_0().getInstance_1(graphicItemNodeList)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Frame Element Not Found but Found: ") + J.jstrs(name))))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CanvasDom_1_CanvasJPanel(canvasJPanel):
    super.jinit_JObject_0()
    self.jfields_CanvasDom()
    self.angle = canvasJPanel.getAngle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dimension = canvasJPanel.getCanvasDimension_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.grid = Grid.new().jinit_Grid_1(canvasJPanel.getGrid_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.angle = canvasJPanel.getAngle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getAngle_0():
    return self.angle

func getGraphicItemHashMap_0():
    return self.graphicItemHashMap

func setAngle_1(angle):
    self.angle = angle

func setWorkArea_2(x, y):
    setDimension_1(IntegerDimension.new().jinit_IntegerDimension_2(x, y))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGrid_2(gridX, gridY):
    self.grid.grid = PointFactory.getInstance_0().createXY_2(gridX, gridY)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPointNode_2(point, pointName):
    var document = WorkAreaJPanel.getDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pointNode = document.createElement_1(pointName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xNode = document.createElement_1(CanvasDom.X)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xTextNode = document.createTextNode_1(Integer.toString_1(point.getX_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    xNode.appendChild_1(xTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yNode = document.createElement_1(CanvasDom.Y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yTextNode = document.createTextNode_1(Integer.toString_1(point.getY_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    yNode.appendChild_1(yTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pointNode.appendChild_1(xNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pointNode.appendChild_1(yNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pointNode

func toDom_0():
    var document = WorkAreaJPanel.getDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var frameNode = document.createElement_1(CanvasDom.FRAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var angleNode = document.createElement_1(CanvasDom.ROTATE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var angleTextNode = document.createTextNode_1(J.d_toString_0(float(getAngle_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    angleNode.appendChild_1(angleTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var sizeNode = getPointNode_2(PointFactory.getInstance_0().createXY_2(getDimension_0().getWidth_0(), getDimension_0().getHeight_0()), CanvasDom.SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var zoomNode = document.createElement_1(CanvasDom.ZOOM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var zoomTextNode = document.createTextNode_1(J.d_toString_0(getGrid_0().getZoom_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    zoomNode.appendChild_1(zoomTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gridNode = document.createElement_1(CanvasDom.GRID)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var gridSizeNode = getPointNode_2(getGrid_0().grid, CanvasDom.SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gridNode.appendChild_1(gridSizeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var enableNode = document.createElement_1(CanvasDom.ENABLED)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var enableTextNode = document.createTextNode_1(J.d_toString_0(getGrid_0().isGridOn_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    enableNode.appendChild_1(enableTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gridNode.appendChild_1(enableNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var possibleNode = document.createElement_1(CanvasDom.POSSIBLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var possibleTextNode = document.createTextNode_1(J.d_toString_0(getGrid_0().isGridPossible_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    possibleNode.appendChild_1(possibleTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    gridNode.appendChild_1(possibleNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var realSizeNode = document.createElement_1(CanvasDom.REAL_SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vectorCenterGenerator = VectorCenterGenerator.new().jinit_VectorCenterGenerator_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vectorCenterGenerator.calculate_1(getGraphicItemHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var widthNode = document.createElement_1(self.graphicsStrings.WIDTH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var widthTextNode = document.createTextNode_1(Integer.toString_1(vectorCenterGenerator.getWidth_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    widthNode.appendChild_1(widthTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    realSizeNode.appendChild_1(widthNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var heightNode = document.createElement_1(self.graphicsStrings.HEIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var heightTextNode = document.createTextNode_1(Integer.toString_1(vectorCenterGenerator.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    heightNode.appendChild_1(heightTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    realSizeNode.appendChild_1(heightNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(angleNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(sizeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(zoomNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(gridNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(realSizeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicItemNode = document.createElement_1(CanvasDom.GRAPHICITEMS)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphicItemArray = getGraphicItemHashMap_0().keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = self.graphicItemHashMap.get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(item.getName_0(), LinesGraphicItem.getStaticName_0()):
                if item.isValid_0():
                    graphicItemNode.appendChild_1(item.toDom_1(self))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    frameNode.appendChild_1(graphicItemNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return frameNode

func getDimension_0():
    return self.dimension

func setDimension_1(dimension):
    self.dimension = dimension

func getGrid_0():
    return self.grid

