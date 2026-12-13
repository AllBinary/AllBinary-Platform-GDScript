# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
class_name RemoveActionScriptItemJPanel
extends JPanel

const jinterfaces_RemoveActionScriptItemJPanel = " "
const jclassname_RemoveActionScriptItemJPanel = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.RemoveActionScriptItemJPanel"
var logUtil = null
var genericProfileActionJPanel = null
var profileActionScriptConditionInterface = null
var removeJButton = null

func jfields_RemoveActionScriptItemJPanel():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RemoveActionScriptItemJPanel_2(genericProfileActionJPanel, profileActionScriptConditionInterface):
    super.jinit_JPanel_0()
    self.jfields_RemoveActionScriptItemJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.genericProfileActionJPanel = genericProfileActionJPanel
    self.profileActionScriptConditionInterface = profileActionScriptConditionInterface
    return self

func initComponents_0():
    self.removeJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJButton.setText_1("Remove")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJButton.addActionListener_1(RemoveActionScriptItemJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.removeJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeJButtonActionPerformed_1(evt):
    var genericProfileAction = self.genericProfileActionJPanel.getGenericProfileAction_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (genericProfileAction == null):
        self.logUtil.putF_3("GenericProfileAction was null", self, "removeJButtonActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    genericProfileAction.getGenericProfileActionScript_0().removeCondition_1(self.profileActionScriptConditionInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionJPanel.updateProfileActionUI_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends ActionListener:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func actionPerformed_1(evt):
        jouter.removeJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

