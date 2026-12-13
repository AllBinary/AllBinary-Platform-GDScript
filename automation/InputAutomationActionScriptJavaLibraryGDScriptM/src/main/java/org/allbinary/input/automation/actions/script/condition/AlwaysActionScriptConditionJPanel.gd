# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name AlwaysActionScriptConditionJPanel
extends JPanel

const jinterfaces_AlwaysActionScriptConditionJPanel = " "
const jclassname_AlwaysActionScriptConditionJPanel = "org.allbinary.input.automation.actions.script.condition.AlwaysActionScriptConditionJPanel"
var logUtil = null
var commonStrings = null
var alwaysActionScriptConditionInterface = null
var alwaysActionJButton = null
var alwaysActionJDialog = null
var alwaysJComboBox = null
var jLabel1 = null
var jLabel2 = null
var okJButton = null
var titleJLabel = null

func jfields_AlwaysActionScriptConditionJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AlwaysActionScriptConditionJPanel_1(alwaysActionScriptConditionInterface):
    super.jinit_JPanel_0()
    self.jfields_AlwaysActionScriptConditionJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.alwaysActionScriptConditionInterface = alwaysActionScriptConditionInterface
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    if self.alwaysActionScriptConditionInterface.isIsOn_0():
        self.alwaysJComboBox.setSelectedIndex_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.alwaysJComboBox.setSelectedIndex_1(1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    if (self.alwaysJComboBox.getSelectedIndex_0() == 0):
        self.alwaysActionScriptConditionInterface.setIsOn_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.alwaysActionScriptConditionInterface.setIsOn_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAlwaysActionJDialog_0():
    return self.alwaysActionJDialog

func setAlwaysActionJDialog_1(alwaysActionJDialog):
    self.alwaysActionJDialog = alwaysActionJDialog

func initComponents_0():
    self.alwaysActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(250, 150))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("Always Condition Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(AlwaysActionScriptConditionJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("On:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(["true", "false"]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var alwaysActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.alwaysActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionJDialog.getContentPane_0().setLayout_1(alwaysActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    alwaysActionJDialogLayout.setHorizontalGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(47, 47, 47).addGroup_1(alwaysActionJDialogLayout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addGroup_2(GroupLayout.Alignment.TRAILING, alwaysActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.jLabel2).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_4(self.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addComponent_1(self.titleJLabel))).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addGap_3(79, 79, 79).addComponent_1(self.okJButton))).addContainerGap_2(45, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    alwaysActionJDialogLayout.setVerticalGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(alwaysActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.titleJLabel).addGap_3(20, 20, 20).addGroup_1(alwaysActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.alwaysJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel2)).addGap_3(15, 15, 15).addComponent_1(self.okJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.alwaysActionJButton.addActionListener_1(AlwaysActionScriptConditionJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Always:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 33, Short.MAX_VALUE).addComponent_1(self.alwaysActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.alwaysActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func okJButtonActionPerformed_1(evt):
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAlwaysActionJDialog_0().setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func alwaysActionJButtonActionPerformed_1(evt):
    getAlwaysActionJDialog_0().setVisible_1(true)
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
        jouter.okJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ActionListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func actionPerformed_1(evt):
        jouter.alwaysActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

