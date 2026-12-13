# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
class_name CanvasJPanel
extends JPanel

const jinterfaces_CanvasJPanel = " MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener "
const jclassname_CanvasJPanel = "org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel"
var logUtil = null
var guiLog = null
var gameInputStrings = null
var selectedTool = null
var graphicItemHashMap = null
var canvasDimension = null
var angle = 0.0
var canvasTreeNode = null
var frameLabel = null
var workAreaJTreeJPanel = null
var grid = null
static var frame = 0
static func jget_frame():
    jclinit_CanvasJPanel()
    return frame
static func jset_frame(value):
    jclinit_CanvasJPanel()
    frame = value
    return value
static var gridColor = null
static func jget_gridColor():
    jclinit_CanvasJPanel()
    return gridColor
static func jset_gridColor(value):
    jclinit_CanvasJPanel()
    gridColor = value
    return value
static var backgroundColor = null
static func jget_backgroundColor():
    jclinit_CanvasJPanel()
    return backgroundColor
static func jset_backgroundColor(value):
    jclinit_CanvasJPanel()
    backgroundColor = value
    return value

static var jclinitstate_CanvasJPanel = false
static func jclinit_CanvasJPanel():
    if jclinitstate_CanvasJPanel:
        return
    jclinitstate_CanvasJPanel = true
    gridColor = JColor.new().jinit_JColor_1_int(J.d_intValue_0(BasicColorFactory.getInstance_0().WHITE))
    backgroundColor = JColor.new().jinit_JColor_1_int(J.d_intValue_0(BasicColorFactory.getInstance_0().CLEAR_COLOR))

func jfields_CanvasJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.guiLog = GuiLog.getInstance_0()
    self.gameInputStrings = GameInputStrings.getInstance_0()
    return self

func jinit_CanvasJPanel_4(workAreaJTreeJPanel, dimension, x, y):
    jclinit_CanvasJPanel()
    super.jinit_JPanel_0()
    self.jfields_CanvasJPanel()
    self.grid = Grid.new().jinit_Grid_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.workAreaJTreeJPanel = workAreaJTreeJPanel
        initComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        initMyComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setSize_1(dimension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setCanvasSize_2(x, y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.GRAPHICSCREATION):
            self.guiLog.put_4("Constructor Error", self, "contructor", e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CanvasJPanel_3(workAreaJTreeJPanel, dimension, canvasDom):
    jclinit_CanvasJPanel()
    super.jinit_JPanel_0()
    self.jfields_CanvasJPanel()
    self.grid = Grid.new().jinit_Grid_1(canvasDom.getGrid_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        self.workAreaJTreeJPanel = workAreaJTreeJPanel
        initComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        initMyComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setSize_1(dimension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setCanvasSize_2(canvasDom.getDimension_0().getWidth_0(), canvasDom.getDimension_0().getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.graphicItemHashMap = canvasDom.getGraphicItemHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var graphicItemArray = self.graphicItemHashMap.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(graphicItemArray)
        if true:
            var index = 0
            while (index < size):
                var graphicItemTreeNode = graphicItemArray[index]
                self.canvasTreeNode.add_1(graphicItemTreeNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setAngle_1(canvasDom.getAngle_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.workAreaJTreeJPanel.updateTree_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.workAreaJTreeJPanel.expand_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.workAreaJTreeJPanel.repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.GRAPHICSCREATION):
            self.guiLog.put_4("Constructor Error", self, "contructor", e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initMyComponents_0():
    self.frameLabel = CanvasTreeLabel.new().jinit_CanvasTreeLabel_1((J.jstrs("FrameLabel") + J.jstrs(J.d_toString_0(CanvasJPanel.frame))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasTreeNode = DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1(self.frameLabel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    CanvasJPanel.frame = J.jint(CanvasJPanel.frame + 1)
    self.workAreaJTreeJPanel.add_1(getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.graphicItemHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.grid = PointFactory.getInstance_0().createXY_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCanvasDimension_1(IntegerDimension.new().jinit_IntegerDimension_2(0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectedTool = null
    addKeyListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addMouseListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addMouseMotionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    MyGraphicItemEventService.addListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTreeNode_0():
    return self.canvasTreeNode

func initComponents_0():
    setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setCanvasSize_2(x, y):
    self.grid.isGridPossible = true
    if (x <= 0):
        self.grid.isGridPossible = false
        JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3((J.jstrs("X Size Error: ") + J.jstr(x)), self, "setWorkAreaSize"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y <= 0):
        self.grid.isGridPossible = false
        JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3((J.jstrs("Y Size Error: ") + J.jstr(y)), self, "setWorkAreaSize"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (x > getWidth_0()):
        self.grid.isGridPossible = false
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (y > getHeight_0()):
        self.grid.isGridPossible = false
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCanvasDimension_1(IntegerDimension.new().jinit_IntegerDimension_2(x, y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true

func setGrid_1(point):
    setGrid_2(point.getX_0(), point.getY_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGrid_2(xSize, ySize):
    while true:
        if ((xSize >= (getCanvasDimension_0().getWidth_0() / 2)) or (xSize < 1)):
            JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3((J.jstrs((J.jstrs((J.jstrs("X Size Error: ") + J.jstr(xSize))) + J.jstrs(" WorkArea X: "))) + J.jstr(getCanvasDimension_0().getWidth_0())), self, "setGrid"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((ySize >= (getCanvasDimension_0().getHeight_0() / 2)) or (ySize < 1)):
            JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3((J.jstrs((J.jstrs((J.jstrs("Y Size Error") + J.jstr(ySize))) + J.jstrs(" WorkArea Y: "))) + J.jstr(getCanvasDimension_0().getHeight_0())), self, "setGrid"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.grid.grid = PointFactory.getInstance_0().createXY_2(xSize, ySize)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.grid.isChanged = true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDefaultGrid_0():
    var xPixelsPerWorkAreaPixel = (getWidth_0() / getCanvasDimension_0().getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yPixelsPerWorkAreaPixel = (getHeight_0() / getCanvasDimension_0().getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setGrid_2(1, 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true

func getAngle_0():
    return self.angle

func setAngle_1(angle):
    self.angle = angle

func addAngle_1(angle):
    setAngle_1((self.angle + angle))
    if JThrowable.any_pending and JThrowable.pending != null: return

func explodeAll_0():
    var newPoints = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItemArray = getGraphicItemHashMap_0().keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var graphicItemNode = graphicItemArray[index]
            var graphicItem = getGraphicItemHashMap_0().get_1(graphicItemNode)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(graphicItem.getName_0(), LinesGraphicItem.getStaticName_0()):
                while (graphicItem.getPointsInterface_0().getSize_0() > 2):
                    var newGraphicItem = GraphicItemFactory.getInstance_0().getInstance_1(graphicItem.getName_0()).getInstance_1(self)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var pointOne = GPoint.getInstance_1(graphicItem.removePoint_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var pointTwo = GPoint.getInstance_1(graphicItem.removePoint_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if ((pointOne != null) and (pointTwo != null)):
                        newGraphicItem.addPoint_1(pointOne)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        newGraphicItem.addPoint_1(pointTwo)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    newPoints.add_1(newGraphicItem)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size2 = newPoints.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size2):
            var newGraphicItem = newPoints.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.canvasTreeNode.add_1(newGraphicItem.getTreeNode_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            getGraphicItemHashMap_0().put_2(newGraphicItem.getTreeNode_0(), newGraphicItem)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.expand_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func explode_2(howMuch, explosionType):
    var graphicItemArray = getGraphicItemHashMap_0().keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = getGraphicItemHashMap_0().get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            var basicArrayList = VectorExplosionGenerator.getInstance_0().createList_3(item.getPointsInterface_0().getPoints_0(), howMuch, VectorExplosionGenerator.getInstance_0().RANDOM)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var newPoints = Points.new().jinit_Points_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            newPoints.addPoints_1(basicArrayList)
            if JThrowable.any_pending and JThrowable.pending != null: return
            item.setPointsInterface_1(newPoints)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var angleDelta = RandomRotationFactory.getInstance_0().getNextRandomAngle_1(howMuch)
            if JThrowable.any_pending and JThrowable.pending != null: return
            item.setAngle_1(angleDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mirror_0():
    var width = getCanvasDimension_0().getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItemArray = getGraphicItemHashMap_0().keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = getGraphicItemHashMap_0().get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            var basicArrayList = VectorMirrorGenerator.getInstance_0().getInstance_2_intArrArrArr_int(item.getPointsInterface_0().getPoints_0(), width)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var newPoints = Points.new().jinit_Points_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            newPoints.addPoints_1(basicArrayList)
            if JThrowable.any_pending and JThrowable.pending != null: return
            item.setPointsInterface_1(newPoints)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func center_0():
    VectorCenterGenerator.new().jinit_VectorCenterGenerator_0().transform_1(getGraphicItemHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setNewTool_0():
    while true:
        StatusFactory.getInstance_0().setStatus_1("Tool Selected")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.selectedTool = ToolFactory.getInstance_0().getSelectedToolFactory_0().getInstance_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newNode = self.selectedTool.getTreeNode_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        getGraphicItemHashMap_0().put_2(newNode, self.selectedTool)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.canvasTreeNode.add_1(newNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getSelectedTool_0() == null):
            JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3("No Tool Selected", self, "setSelectedTool"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicateGraphicItem_1(graphicItem):
    var graphicItemClone = graphicItem.duplicate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGraphicItemHashMap_0().put_2(graphicItemClone.getTreeNode_0(), graphicItemClone)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasTreeNode.add_1(graphicItemClone.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicateGraphicItemHashMap_1(hashMap):
    var mutableTreeNodeArray = hashMap.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(mutableTreeNodeArray)
    if true:
        var index = 0
        while (index < size):
            var treeNode = mutableTreeNodeArray[index]
            var graphicItem = hashMap.get_1(treeNode)
            if JThrowable.any_pending and JThrowable.pending != null: return
            duplicateGraphicItem_1(graphicItem)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGraphicItemHashMap_0():
    return self.graphicItemHashMap

func getXPixelsPerWorkAreaPixel_0():
    var x = ((getGrid_0().grid.getX_0() * ((getWidth_0() - 10))) / getCanvasDimension_0().getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (getGrid_0().getZoom_0() == 1):
        return 1
    else:
        return x
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getYPixelsPerWorkAreaPixel_0():
    var y = ((getGrid_0().grid.getY_0() * ((getHeight_0() - 10))) / getCanvasDimension_0().getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (getGrid_0().getZoom_0() == 1):
        return 1
    else:
        return y
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getSelectedTool_0():
    return self.selectedTool

func drawItems_1(graphics):
    var angleDouble = float(self.angle)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItemArray = getGraphicItemHashMap_0().keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = getGraphicItemHashMap_0().get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            item.paint_5(graphics, angleDouble, getCanvasDimension_0(), getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func drawGrid_1(graphics):
    var xAdjust = ((J.jfrem(getWidth_0(), getXPixelsPerWorkAreaPixel_0())) / 2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yAdjust = ((J.jfrem(getHeight_0(), getYPixelsPerWorkAreaPixel_0())) / 2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xLeft = xAdjust
    var yUpper = yAdjust
    var xRight = (getWidth_0() - xAdjust)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yLower = (getHeight_0() - yAdjust)
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(CanvasJPanel.gridColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var value = yAdjust
        while (value <= (getHeight_0() - yAdjust)):
            graphics.drawLine_4(xLeft, value, xRight, value)
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = (((int(value + getYPixelsPerWorkAreaPixel_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var value = xAdjust
        while (value <= (getWidth_0() - xAdjust)):
            graphics.drawLine_4(value, yUpper, value, yLower)
            if JThrowable.any_pending and JThrowable.pending != null: return
            value = (((int(value + getYPixelsPerWorkAreaPixel_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    while true:
        if getGrid_0().isChanged:
            graphics.setColor_1(CanvasJPanel.backgroundColor)
            if JThrowable.any_pending and JThrowable.pending != null: break
            graphics.fillRect_4(0, 0, getWidth_0(), getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (((getGrid_0().getZoom_0() > 2) and getGrid_0().isGridOn) and getGrid_0().isGridPossible):
                setDefaultGrid_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                drawGrid_1(graphics)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            drawItems_1(graphics)
            if JThrowable.any_pending and JThrowable.pending != null: break
            graphics.drawString_3(J.d_toString_0(float(getAngle_0())), (getWidth_0() - 75), (getHeight_0() - 15))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.grid.isChanged = false
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

func repaint_0():
    if (self.grid != null):
        self.grid.isChanged = true
    super.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func toDom_0():
    return CanvasDom.new().jinit_CanvasDom_1(self).toDom_0()

func changed_0():
    self.grid.isChanged = true

func mouseClicked_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().MOUSE_CLICKED_LABEL + logMouseEvent_1(mouseEvent)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((getSelectedTool_0() != null) and getSelectedTool_0().isActive_0()):
        var graphicItem = getSelectedTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItem.mouseClicked_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setNewTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var graphicItem = getSelectedTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (graphicItem != null):
            graphicItem.mouseClicked_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.expand_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseEntered_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1(logMouseEvent_1(mouseEvent))
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseExited_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1(logMouseEvent_1(mouseEvent))
    if JThrowable.any_pending and JThrowable.pending != null: return

func mousePressed_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().MOUSE_PRESSED_LABEL + logMouseEvent_1(mouseEvent)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (getSelectedTool_0() != null):
        var graphicItem = getSelectedTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItem.mousePressed_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    requestFocus_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseReleased_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().MOUSE_RELEASED_LABEL + logMouseEvent_1(mouseEvent)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItem = getSelectedTool_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItem != null):
        graphicItem.mouseReleased_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    requestFocus_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseDragged_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().MOUSE_DRAGGED_LABEL + logMouseEvent_1(mouseEvent)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItem = getSelectedTool_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItem != null):
        graphicItem.mouseDragged_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    requestFocus_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseMoved_1(mouseEvent):
    StatusFactory.getInstance_0().setStatusNoLog_1((MouseStrings.getInstance_0().MOUSE_MOVED_LABEL + logMouseEvent_1(mouseEvent)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((getSelectedTool_0() != null) and getSelectedTool_0().isActive_0()):
        var graphicItem = getSelectedTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItem.mouseMoved_3(mouseEvent, getXPixelsPerWorkAreaPixel_0(), getYPixelsPerWorkAreaPixel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    requestFocus_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func logMouseEvent_1(mouseEvent):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PositionStrings.getInstance_0().X_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(J.jdiv(mouseEvent.getX_0(), getXPixelsPerWorkAreaPixel_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(PositionStrings.getInstance_0().Y_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(J.jdiv(mouseEvent.getY_0(), getYPixelsPerWorkAreaPixel_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func keyPressed_1(keyEvent):
    StatusFactory.getInstance_0().setStatus_1("Key Pressed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var graphicItemArray = self.graphicItemHashMap.keySet_0().toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(graphicItemArray)
        if true:
            var index = 0
            while (index < size):
                var graphicItemInterface = self.graphicItemHashMap.get_1(graphicItemArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                var keyCode = keyEvent.getKeyCode_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if graphicItemInterface.isActive_0():
                    if (keyCode == keyEvent.VK_UP):
                        graphicItemInterface.translate_2(0, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    elif (keyCode == keyEvent.VK_DOWN):
                        graphicItemInterface.translate_2(0, 1)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    elif (keyCode == keyEvent.VK_LEFT):
                        graphicItemInterface.translate_2((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    elif (keyCode == keyEvent.VK_RIGHT):
                        graphicItemInterface.translate_2(1, 0)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, self.gameInputStrings.KEY_PRESSED, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((getSelectedTool_0() != null) and getSelectedTool_0().isActive_0()):
        StatusFactory.getInstance_0().setStatus_1("Key Pressed for Tool")
        if JThrowable.any_pending and JThrowable.pending != null: return
        var graphicItem = getSelectedTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItem.keyPressed_1(keyEvent)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setNewTool_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.grid.isChanged = true
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyEvent):
    pass

func keyTyped_1(keyEvent):
    pass

func delete_1(evt):
    getGraphicItemHashMap_0().remove_1(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.expand_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTreeJPanel.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselect_1(evt):
    var graphicItemInterface = getGraphicItemHashMap_0().get_1(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItemInterface != null):
        graphicItemInterface.setColor_1(JColor.jget_WHITE())
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItemInterface.deactivate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.workAreaJTreeJPanel.repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func highlight_1(evt):
    var graphicItemInterface = getGraphicItemHashMap_0().get_1(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItemInterface != null):
        graphicItemInterface.setColor_1(JColor.jget_YELLOW())
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphicItemInterface.activate_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.workAreaJTreeJPanel.repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicate_0():
    var newCanvasJPanel = CanvasJPanel.new().jinit_CanvasJPanel_4(self.workAreaJTreeJPanel, getSize_0(), getCanvasDimension_0().getWidth_0(), getCanvasDimension_0().getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newCanvasJPanel.setGrid_1(getGrid_0().getGrid_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newCanvasJPanel.setAngle_1(getAngle_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    newCanvasJPanel.duplicateGraphicItemHashMap_1(getGraphicItemHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.workAreaJTreeJPanel.updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.workAreaJTreeJPanel.expand_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.workAreaJTreeJPanel.repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newCanvasJPanel

func duplicate_1(event):
    var treeNode = event.getTreeNode_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItem = getGraphicItemHashMap_0().get_1(treeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItem != null):
        duplicateGraphicItem_1(graphicItem)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.workAreaJTreeJPanel.updateTree_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.workAreaJTreeJPanel.expand_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.workAreaJTreeJPanel.repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func rotate_1(event):
    var treeNode = event.getTreeNode_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItem = getGraphicItemHashMap_0().get_1(treeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (graphicItem != null):
        graphicItem.addAngle_1(event.getAngle_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCanvasDimension_0():
    return self.canvasDimension

func setCanvasDimension_1(canvasDimension):
    self.canvasDimension = canvasDimension

func getGrid_0():
    return self.grid

