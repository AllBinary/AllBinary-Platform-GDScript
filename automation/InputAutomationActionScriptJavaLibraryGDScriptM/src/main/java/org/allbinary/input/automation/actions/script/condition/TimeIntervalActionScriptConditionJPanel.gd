# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name TimeIntervalActionScriptConditionJPanel
extends JPanel

const jinterfaces_TimeIntervalActionScriptConditionJPanel = " "
const jclassname_TimeIntervalActionScriptConditionJPanel = "org.allbinary.input.automation.actions.script.condition.TimeIntervalActionScriptConditionJPanel"
var logUtil = null
var commonStrings = null
var timeIntervalActionScriptConditionInterface = null
var jLabel1 = null
var jLabel2 = null
var okJButton = null
var timeIntervalActionJButton = null
var timeIntervalActionJDialog = null
var timeIntervalJTextField = null
var titleJLabel = null

func jfields_TimeIntervalActionScriptConditionJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_TimeIntervalActionScriptConditionJPanel_1(timeIntervalActionScriptConditionInterface):
    super.jinit_JPanel_0()
    self.jfields_TimeIntervalActionScriptConditionJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.timeIntervalActionScriptConditionInterface = timeIntervalActionScriptConditionInterface
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    getTimeIntervalJTextField_0().setText_1(Integer.toString_1(self.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().delay))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    self.timeIntervalActionScriptConditionInterface.getTimeDelayHelper_0().delay = Integer.valueOf_1(getTimeIntervalJTextField_0().getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTimeIntervalJTextField_0():
    return self.timeIntervalJTextField

func setTimeIntervalJTextField_1(timeIntervalJTextField):
    self.timeIntervalJTextField = timeIntervalJTextField

func getTimeIntervalActionJDialog_0():
    return self.timeIntervalActionJDialog

func setTimeIntervalActionJDialog_1(timeIntervalActionJDialog):
    self.timeIntervalActionJDialog = timeIntervalActionJDialog

func initComponents_0():
    self.timeIntervalActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(250, 150))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("Time Interval Condition Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(TimeIntervalActionScriptConditionJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Time (ms):")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var timeIntervalActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.timeIntervalActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionJDialog.getContentPane_0().setLayout_1(timeIntervalActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    timeIntervalActionJDialogLayout.setHorizontalGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addGroup_2(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(82, 82, 82).addComponent_1(self.okJButton)).addGroup_2(GroupLayout.Alignment.LEADING, timeIntervalActionJDialogLayout.createSequentialGroup_0().addGap_3(32, 32, 32).addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.jLabel2).addGap_3(16, 16, 16).addComponent_4(self.timeIntervalJTextField, GroupLayout.DEFAULT_SIZE, 85, Short.MAX_VALUE)).addComponent_1(self.titleJLabel)))).addContainerGap_2(36, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    timeIntervalActionJDialogLayout.setVerticalGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(timeIntervalActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.titleJLabel).addGap_3(20, 20, 20).addGroup_1(timeIntervalActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel2).addComponent_4(self.timeIntervalJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGap_3(15, 15, 15).addComponent_1(self.okJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeIntervalActionJButton.addActionListener_1(TimeIntervalActionScriptConditionJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Time Interval:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_1(self.timeIntervalActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.timeIntervalActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func okJButtonActionPerformed_1(evt):
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getTimeIntervalActionJDialog_0().setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func timeIntervalActionJButtonActionPerformed_1(evt):
    getTimeIntervalActionJDialog_0().setVisible_1(true)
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
        jouter.timeIntervalActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

