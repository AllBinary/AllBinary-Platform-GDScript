# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
class_name WorkAreaJPanel
extends JPanel

const jinterfaces_WorkAreaJPanel = " WorkAreaJPanelInterface MyCanvasEventListener EventListener Runnable "
const jclassname_WorkAreaJPanel = "org.allbinary.graphics.j2me.workarea.WorkAreaJPanel"
var logUtil = null
var canvasJPanelList = null
var canvasHolderJPanel = null
var name = null
var selectedFrame = 0
var propertiesJPanel = null
var workAreaJTreeJPanel = null
var isPlaying = false
var innerJPanel = null
static var document = null
static func jget_document():
    return document
static func jset_document(value):
    document = value
    return value

func jfields_WorkAreaJPanel():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_WorkAreaJPanel_4(name, dimension, x, y):
    super.jinit_JPanel_0()
    self.jfields_WorkAreaJPanel()
    while true:
        initComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.name = name
        initMyComponents_1(dimension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.workAreaJTreeJPanel = WorkAreaJTreeJPanel.new().jinit_WorkAreaJTreeJPanel_1(self.name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var canvasJPanel = CanvasJPanel.new().jinit_CanvasJPanel_4(self.workAreaJTreeJPanel, getSize_0(), x, y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.canvasJPanelList.add_1(canvasJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.selectedFrame = 0
        self.propertiesJPanel.set_1(self.workAreaJTreeJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.canvasHolderJPanel.add_1(canvasJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_WorkAreaJPanel_2(workAreaDom, dimension):
    super.jinit_JPanel_0()
    self.jfields_WorkAreaJPanel()
    while true:
        initComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.name = workAreaDom.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        initMyComponents_1(dimension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var canvasNodeList = workAreaDom.getCanvasNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var numberOfFrames = canvasNodeList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < numberOfFrames):
                var node = canvasNodeList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var canvasJPanel = CanvasJPanel.new().jinit_CanvasJPanel_3(self.workAreaJTreeJPanel, getSize_0(), CanvasDom.new().jinit_CanvasDom_1(node))
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.canvasJPanelList.add_1(canvasJPanel)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.selectedFrame = 0
        self.canvasHolderJPanel.add_1(getCurrentFrame_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.propertiesJPanel.set_1(self.workAreaJTreeJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.LOADINGERROR):
            self.logUtil.put_4("Constructor Error", self, "WorkAreaJPanel", e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initMyComponents_1(dimension):
    self.workAreaJTreeJPanel = WorkAreaJTreeJPanel.new().jinit_WorkAreaJTreeJPanel_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasHolderJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasHolderJPanel.setSize_1(dimension)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasHolderJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSize_1(dimension)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasJPanelList = LinkedList.new().jinit_LinkedList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gridBagLayout = GridBagLayout.new().jinit_GridBagLayout_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gridBagConstraints = GridBagConstraints.new().jinit_GridBagConstraints_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.innerJPanel.setLayout_1(gridBagLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagConstraints.gridx = 0
    gridBagConstraints.gridy = 0
    gridBagConstraints.gridwidth = 1
    gridBagConstraints.fill = GridBagConstraints.BOTH
    gridBagConstraints.weightx = 0.05
    gridBagConstraints.weighty = 0.05
    var toolJPanel = ToolJPanel.new().jinit_ToolJPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagLayout.setConstraints_2(toolJPanel, gridBagConstraints)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.innerJPanel.add_1(toolJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagConstraints = GridBagConstraints.new().jinit_GridBagConstraints_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagConstraints.gridx = 1
    gridBagConstraints.gridy = 0
    gridBagConstraints.gridwidth = 6
    gridBagConstraints.fill = GridBagConstraints.BOTH
    gridBagConstraints.weightx = 1
    gridBagConstraints.weighty = 1
    gridBagLayout.setConstraints_2(self.canvasHolderJPanel, gridBagConstraints)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.innerJPanel.add_1(self.canvasHolderJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagConstraints = GridBagConstraints.new().jinit_GridBagConstraints_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagConstraints.gridx = 8
    gridBagConstraints.gridy = 0
    gridBagConstraints.gridwidth = GridBagConstraints.REMAINDER
    gridBagConstraints.fill = GridBagConstraints.BOTH
    gridBagConstraints.weightx = 0.1
    gridBagConstraints.weighty = 0.1
    self.propertiesJPanel = PropertiesJPanel.new().jinit_PropertiesJPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gridBagLayout.setConstraints_2(self.propertiesJPanel, gridBagConstraints)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.innerJPanel.add_1(self.propertiesJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    MyCanvasEventService.addListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCanvasHashMap_0():
    var canvasJPanelHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.canvasJPanelList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var canvasJPanel = self.canvasJPanelList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            canvasJPanelHashMap.put_2(canvasJPanel.getTreeNode_0(), index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return canvasJPanelHashMap

func play_0():
    self.isPlaying = true

func stop_0():
    self.isPlaying = false

func isPlaying_0():
    return self.isPlaying

func getName_0():
    return self.name

func setName_1(value):
    self.name = value

func disableCanvas_0():
    self.canvasHolderJPanel.removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func enableCanvas_0():
    self.canvasHolderJPanel.add_1(getCurrentFrame_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselect_0():
    super.setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func select_0():
    super.setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.canvasHolderJPanel.getComponentCount_0() == 1):
        var component = self.canvasHolderJPanel.getComponent_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (component != null):
            component.repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeZoom_1(factor):
    var size = self.canvasJPanelList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var canvasJPanel = self.canvasJPanelList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            canvasJPanel.getGrid_0().setZoom_1((canvasJPanel.getGrid_0().getZoom_0() + factor))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCurrentFrame_0():
    return self.canvasJPanelList.get_1(self.selectedFrame)

func initDuplicate_1(newCanvasJPanel):
    if (newCanvasJPanel != null):
        self.canvasJPanelList.add_1(newCanvasJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: return
        select_1_int((((int(self.canvasJPanelList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicate_1_MutableTreeNode(treeNode):
    var canvasJPanelHashMap = getCanvasHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if canvasJPanelHashMap.containsKey_1(treeNode):
        var frameInteger = canvasJPanelHashMap.get_1(treeNode)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var canvasJPanel = self.canvasJPanelList.get_1(J.d_intValue_0(frameInteger))
        if JThrowable.any_pending and JThrowable.pending != null: return
        initDuplicate_1(canvasJPanel.duplicate_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoRotate_2(increments, totalAngle):
    var incrementAngle = (J.jdiv(totalAngle, increments))
    if true:
        var index = 1
        while (index < increments):
            var canvasJPanel = getCurrentFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var newCanvasJPanel = canvasJPanel.duplicate_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            newCanvasJPanel.setAngle_1((((int(incrementAngle * index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            initDuplicate_1(newCanvasJPanel)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func explodeAll_0():
    var canvasJPanel = getCurrentFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvasJPanel.explodeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoExplode_2(numberOfFrames, explodeType):
    if true:
        var index = 1
        while (index < numberOfFrames):
            var canvasJPanel = getCurrentFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var newCanvasJPanel = canvasJPanel.duplicate_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            newCanvasJPanel.explode_2((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), explodeType)
            if JThrowable.any_pending and JThrowable.pending != null: return
            initDuplicate_1(newCanvasJPanel)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoMirror_0():
    var canvasJPanel = getCurrentFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newCanvasJPanel = canvasJPanel.duplicate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    newCanvasJPanel.mirror_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    initDuplicate_1(newCanvasJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func select_1_int(index):
    if (index < self.canvasJPanelList.size_0()):
        var canvasJPanel = self.canvasJPanelList.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (canvasJPanel != null):
            self.canvasHolderJPanel.removeAll_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.canvasHolderJPanel.add_1(canvasJPanel)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.selectedFrame = index
            canvasJPanel.changed_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.canvasHolderJPanel.repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            canvasJPanel.repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func select_1_MutableTreeNode(treeNode):
    var canvasJPanelHashMap = getCanvasHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var frameInteger = canvasJPanelHashMap.get_1(treeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (frameInteger != null):
        select_1_int(J.d_intValue_0(frameInteger))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getDocument_0():
    return WorkAreaJPanel.document

func toDocument_0():
    WorkAreaJPanel.document = DomHelper.getInstance_0().createDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var workAreaNode = WorkAreaJPanel.document.createElement_1(WorkAreaDom.WORKAREA)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameNode = WorkAreaJPanel.document.createElement_1(WorkAreaDom.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameTextNode = WorkAreaJPanel.document.createTextNode_1(self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    nameNode.appendChild_1(nameTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var framesNode = WorkAreaJPanel.document.createElement_1(WorkAreaDom.FRAMES)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.canvasJPanelList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var canvasJPanel = self.canvasJPanelList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            framesNode.appendChild_1(canvasJPanel.toDom_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    workAreaNode.appendChild_1(nameNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    workAreaNode.appendChild_1(framesNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    WorkAreaJPanel.document.appendChild_1(workAreaNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return WorkAreaJPanel.document

func initComponents_0():
    self.innerJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.innerJPanel.addKeyListener_1(WorkAreaJPanel.JAnon1.jnew(self).jinit_KeyAdapter_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.innerJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func innerJPanelKeyReleased_1(evt):
    StatusFactory.getInstance_0().setStatus_1("Key Pressed1")
    if JThrowable.any_pending and JThrowable.pending != null: return

func innerJPanelKeyPressed_1(evt):
    StatusFactory.getInstance_0().setStatus_1("Key Pressed2")
    if JThrowable.any_pending and JThrowable.pending != null: return

func innerJPanelKeyTyped_1(evt):
    StatusFactory.getInstance_0().setStatus_1("Key Pressed3")
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyPressed_1(keyEvent):
    getCurrentFrame_0().keyPressed_1(keyEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyEvent):
    pass

func keyTyped_1(keyEvent):
    pass

func delete_1(evt):
    var canvasJPanelHashMap = getCanvasHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if canvasJPanelHashMap.containsKey_1(evt.getTreeNode_0()):
        self.canvasHolderJPanel.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var frameInt = canvasJPanelHashMap.get_1(evt.getTreeNode_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.canvasJPanelList.remove_1(J.d_intValue_0(frameInt))
        if JThrowable.any_pending and JThrowable.pending != null: return
        select_1_int(J.d_intValue_0(frameInt))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func duplicate_1_MyCanvasEvent(evt):
    duplicate_1_MutableTreeNode(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func select_1_MyCanvasEvent(evt):
    select_1_int(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    StatusFactory.getInstance_0().setStatus_1("Frame Selected")
    if JThrowable.any_pending and JThrowable.pending != null: return

func rotate_1(evt):
    var canvasJPanelHashMap = getCanvasHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var treeNode = evt.getTreeNode_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var frameInt = canvasJPanelHashMap.get_1(evt.getTreeNode_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var canvasJPanel = self.canvasJPanelList.get_1(J.d_intValue_0(frameInt))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (canvasJPanel != null):
        canvasJPanel.addAngle_1(evt.getAngle_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        select_1_int(J.d_intValue_0(frameInt))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    StatusFactory.getInstance_0().setStatus_1("Canvas Rotated")
    if JThrowable.any_pending and JThrowable.pending != null: return

func explode_1(evt):
    explodeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoExplode_1(evt):
    autoExplode_2(10, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func center_0():
    var canvasJPanel = getCurrentFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    canvasJPanel.center_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func center_1(evt):
    center_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func run_0():
    while true:
        while true:
            if isPlaying_0():
                var size = self.canvasJPanelList.size_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    var index = 0
                    while (index < size):
                        if (not isPlaying_0()):
                            break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        select_1_int(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        JThread.sleep_1(100)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThread.sleep_1(500)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            JThread.sleep_1(250)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends KeyAdapter:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func keyTyped_1(evt):
        jouter.innerJPanelKeyTyped_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func keyPressed_1(evt):
        jouter.innerJPanelKeyPressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func keyReleased_1(evt):
        jouter.innerJPanelKeyReleased_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

