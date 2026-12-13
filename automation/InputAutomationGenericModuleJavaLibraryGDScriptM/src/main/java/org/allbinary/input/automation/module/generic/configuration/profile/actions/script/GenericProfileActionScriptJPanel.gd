# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
class_name GenericProfileActionScriptJPanel
extends JPanel

const jinterfaces_GenericProfileActionScriptJPanel = " JTreeInterface "
const jclassname_GenericProfileActionScriptJPanel = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScriptJPanel"
var logUtil = null
var commonStrings = null
var defaultMutableTreeNode = null
var genericProfileActionScript = null
var actionScriptJTree = null
var jScrollPane1 = null

func jfields_GenericProfileActionScriptJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.defaultMutableTreeNode = DefaultMutableTreeNode.new().jinit_DefaultMutableTreeNode_1("Root")
    return self

func jinit_GenericProfileActionScriptJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_GenericProfileActionScriptJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateJTree_0():
    var defaultTreeModel = DefaultTreeModel.new().jinit_DefaultTreeModel_1(getGenericProfileActionScript_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getActionScriptJTree_0().setModel_1(defaultTreeModel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Updated UI", self, "updateJTree")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGenericProfileActionScript_0():
    return self.genericProfileActionScript

func setGenericProfileActionScript_1(genericProfileActionScript):
    self.genericProfileActionScript = genericProfileActionScript

func getActionScriptJTree_0():
    return self.actionScriptJTree

func setActionScriptJTree_1(actionScriptJTree):
    self.actionScriptJTree = actionScriptJTree

func initComponents_0():
    self.jScrollPane1 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.actionScriptJTree = JTree.new().jinit_JTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.actionScriptJTree.setPreferredSize_1(Dimension.new().jinit_Dimension_2(500, 500))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.actionScriptJTree.addMouseListener_1(GenericProfileActionScriptJPanel.JAnon1.jnew(self).jinit_MouseAdapter_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1.setViewportView_1(self.actionScriptJTree)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.jScrollPane1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func actionScriptJTreeMouseReleased_1(evt):
    var button = evt.getButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (button == MouseEvent.jget_BUTTON3()):
        var treePath = getActionScriptJTree_0().getSelectionPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (treePath != null):
            var anyType = treePath.getLastPathComponent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jinstanceof(anyType, "CustomTreeNodeInterface"):
                var customTreeNodeInterface = anyType
                var jPopupMenu = customTreeNodeInterface.getJPopupMenu_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                jPopupMenu.show_3(evt.getSource_0(), evt.getX_0(), evt.getY_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func actionScriptJTreeMouseClicked_1(evt):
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
    
    func mouseClicked_1(evt):
        jouter.actionScriptJTreeMouseClicked_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func mouseReleased_1(evt):
        jouter.actionScriptJTreeMouseReleased_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

