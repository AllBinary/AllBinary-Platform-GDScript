# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
class_name WorkAreaJTreeJPanel
extends JPanel

const jinterfaces_WorkAreaJTreeJPanel = " "
const jclassname_WorkAreaJTreeJPanel = "org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel"
var logUtil = null
var commonStrings = null
var rootTreeNode = null
var workAreaJTree = null
var highlightedBasicArrayList = null
var copyJMenuItem = null
var deleteJMenuItem = null
var itemJPopupMenu = null
var itemJScrollPane1 = null
var rotateJMenuItem = null
var workAreaPropertiesJPanel = null

func jfields_WorkAreaJTreeJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_WorkAreaJTreeJPanel_1(workAreaName):
    super.jinit_JPanel_0()
    self.jfields_WorkAreaJTreeJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rootTreeNode = DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1(workAreaName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workAreaPropertiesJPanel.removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.highlightedBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func add_1(treeNode):
    self.rootTreeNode.add_1(treeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateTree_0():
    self.workAreaJTree = JTree.new().jinit_JTree_1(self.rootTreeNode)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTree.addMouseListener_1(WorkAreaJTreeJPanel.JAnon1.jnew(self).jinit_MouseAdapter_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel.removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel.add_1(self.workAreaJTree)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNode_1_TreePathArr(treePathArray):
    var basicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (treePathArray != null):
        if true:
            var index = 0
            while (index < J.jlen(treePathArray)):
                basicArrayList.add_1(getNode_1_TreePathArr(treePathArray[index]))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return basicArrayList

func getNode_1_TreePath(treePath):
    if (treePath != null):
        var obj = treePath.getPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (obj != null):
            var node = obj[(((int(J.jlen(obj) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]
            return node
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func deselectAll_0():
    var size = self.highlightedBasicArrayList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("size: ") + J.jstr(size)), self, "deselectAll")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var node = self.highlightedBasicArrayList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            MyGraphicItemEventService.fire_1(MyGraphicItemEvent.new().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource.new().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.DESELECT, node)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.highlightedBasicArrayList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func selectGraphicItem_1(node):
    self.highlightedBasicArrayList.add_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return
    MyGraphicItemEventService.fire_1(MyGraphicItemEvent.new().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource.new().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.SELECT, node)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeGraphicItem_1(node):
    MyGraphicItemEventService.fire_1(MyGraphicItemEvent.new().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource.new().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.DELETE, node)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeCanvas_1(node):
    MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.DELETE, node)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(treePath):
    var node = getNode_1_TreePath(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (node != null):
        if J.jinstanceof(node.getUserObject_0(), "CanvasTreeLabel"):
            removeCanvas_1(node)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            removeGraphicItem_1(node)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var parent = node.getParent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    parent.remove_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return

func copy_0():
    var treePath = self.workAreaJTree.getSelectionPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    copy_1(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    expand_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func copy_1(treePath):
    var node = getNode_1_TreePath(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (node != null):
        if J.jinstanceof(node.getUserObject_0(), "CanvasTreeLabel"):
            MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.DUPLICATE, node)))
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            MyGraphicItemEventService.fire_1(MyGraphicItemEvent.new().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource.new().jinit_MyGraphicItemEventSource_2(MyGraphicItemEventService.DUPLICATE, node)))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func rotate_2(treePath, angle):
    var node = getNode_1_TreePath(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (node != null):
        if J.jinstanceof(node.getUserObject_0(), "CanvasTreeLabel"):
            MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_3(MyCanvasEventService.ROTATE, angle, node)))
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            MyGraphicItemEventService.fire_1(MyGraphicItemEvent.new().jinit_MyGraphicItemEvent_1(MyGraphicItemEventSource.new().jinit_MyGraphicItemEventSource_3(MyGraphicItemEventService.ROTATE, angle, node)))
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getRootTreeNode_0():
    return self.rootTreeNode

func expand_0():
    self.workAreaJTree.expandRow_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaJTree.expandRow_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func expand_1(treePath):
    self.workAreaJTree.expandPath_1(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.itemJPopupMenu = JPopupMenu.new().jinit_JPopupMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJScrollPane1 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJPopupMenu.addPopupMenuListener_1(WorkAreaJTreeJPanel.JAnon2.jnew(self).jinit_PopupMenuListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteJMenuItem.setText_1("Delete")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel.JAnon3.jnew(self).jinit_MouseAdapter_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJPopupMenu.add_1(self.deleteJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyJMenuItem.setText_1("Copy")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel.JAnon4.jnew(self).jinit_MouseAdapter_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJPopupMenu.add_1(self.copyJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJMenuItem.setText_1("Rotate 45*")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJMenuItem.addMouseListener_1(WorkAreaJTreeJPanel.JAnon5.jnew(self).jinit_MouseAdapter_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJPopupMenu.add_1(self.rotateJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel.addMouseListener_1(WorkAreaJTreeJPanel.JAnon6.jnew(self).jinit_MouseAdapter_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemJScrollPane1.setViewportView_1(self.workAreaPropertiesJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.itemJScrollPane1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func rotateJMenuItemMousePressed_1(evt):
    while true:
        var treePath = self.workAreaJTree.getSelectionPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        rotate_2(treePath, 45)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateTree_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        expand_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "rotateJMenuItemMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func workAreaJTreeMousePressed_1(evt):
    while true:
        var selectedTreePathArray = self.workAreaJTree.getSelectionPaths_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var list = getNode_1_TreePathArr(selectedTreePathArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (list.size_0() > 0):
            if J.jsame(((evt.getModifiers_0() & evt.BUTTON3_MASK)), evt.BUTTON3_MASK):
                if true:
                    var index = 0
                    while (index < J.jlen(selectedTreePathArray)):
                        var defaultMutableTreeNode = list.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if J.jinstanceof(defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel"):
                            self.itemJPopupMenu.show_3(self, evt.getX_0(), evt.getY_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        else:
                            self.itemJPopupMenu.show_3(self, evt.getX_0(), evt.getY_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(((evt.getModifiers_0() & evt.BUTTON1_MASK)), evt.BUTTON1_MASK):
                deselectAll_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    var index = 0
                    while (index < J.jlen(selectedTreePathArray)):
                        var defaultMutableTreeNode = list.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        if J.jinstanceof(defaultMutableTreeNode.getUserObject_0(), "CanvasTreeLabel"):
                            MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.SELECT, defaultMutableTreeNode)))
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        else:
                            selectGraphicItem_1(defaultMutableTreeNode)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "workAreaJTreeMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func itemJPopupMenuPopupMenuWillBecomeInvisible_1(evt):
    pass

func itemJPopupMenuPopupMenuWillBecomeVisible_1(evt):
    pass

func copyJMenuItemMousePressed_1(evt):
    while true:
        copy_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "copyJMenuItemMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func deleteJMenuItemMousePressed_1(evt):
    while true:
        var selectedTreePathArray = self.workAreaJTree.getSelectionPaths_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(selectedTreePathArray)):
                var treePath = selectedTreePathArray[index]
                remove_1(treePath)
                if JThrowable.any_pending and JThrowable.pending != null: break
                updateTree_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                expand_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                repaint_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "deleteJMenuItemMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func workAreaPropertiesJPanelMousePressed_1(evt):
    pass

class JAnon1 extends MouseAdapter:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func mousePressed_1(evt):
        jouter.workAreaJTreeMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends PopupMenuListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func popupMenuCanceled_1(evt):
        pass
    
    func popupMenuWillBecomeInvisible_1(evt):
        jouter.itemJPopupMenuPopupMenuWillBecomeInvisible_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func popupMenuWillBecomeVisible_1(evt):
        jouter.itemJPopupMenuPopupMenuWillBecomeVisible_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends MouseAdapter:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func mousePressed_1(evt):
        jouter.deleteJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon4 extends MouseAdapter:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        return self
    
    func mousePressed_1(evt):
        jouter.copyJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon5 extends MouseAdapter:
    const jinterfaces_JAnon5 = " "
    const jclassname_JAnon5 = "JAnon5"
    var jouter = null
    static func jnew(o):
        var r = JAnon5.new()
        r.jouter = o
        return r
    func jfields_JAnon5():
        return self
    
    func mousePressed_1(evt):
        jouter.rotateJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends MouseAdapter:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func mousePressed_1(evt):
        jouter.workAreaPropertiesJPanelMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

