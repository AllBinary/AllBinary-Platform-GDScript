# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name MouseActionScriptInputJPanel
extends JPanel

const jinterfaces_MouseActionScriptInputJPanel = " "
const jclassname_MouseActionScriptInputJPanel = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInputJPanel"
var logUtil = null
var commonStrings = null
var mouseActionScriptInputInterface = null
var button1JCheckBox = null
var button2JCheckBox = null
var inputAutomationTypeJComboBox = null
var inputTypeJLabel = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jLabel4 = null
var jLabel5 = null
var jLabel6 = null
var mouseActionJButton = null
var mouseActionJDialog = null
var mouseDelayJTextField = null
var mouseXJTextField = null
var mouseYJTextField = null
var okJButton = null
var titleJLabel = null

func jfields_MouseActionScriptInputJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_MouseActionScriptInputJPanel_1(mouseActionScriptInputInterface):
    super.jinit_JPanel_0()
    self.jfields_MouseActionScriptInputJPanel()
    self.logUtil.putF_3((J.jstrs(CommonLabels.getInstance_0().START) + J.jstr(mouseActionScriptInputInterface)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mouseActionScriptInputInterface = mouseActionScriptInputInterface
    var defaultComboBoxModel = DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    defaultComboBoxModel.addElement_1(TempInputRobotNames.LOW_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    defaultComboBoxModel.addElement_1(TempInputRobotNames.SYS_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    defaultComboBoxModel.addElement_1(InputRobot.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inputAutomationTypeJComboBox.setModel_1(defaultComboBoxModel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    var inputTypeComboBoxModel = self.inputAutomationTypeJComboBox.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    inputTypeComboBoxModel.setSelectedItem_1(self.mouseActionScriptInputInterface.getInputRobotInterface_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON1_MASK)) != 0):
        self.button1JCheckBox.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.button1JCheckBox.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON2_MASK)) != 0):
        self.button2JCheckBox.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.button2JCheckBox.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseDelayJTextField.setText_1(Integer.toString_1(self.mouseActionScriptInputInterface.getTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseXJTextField.setText_1(Integer.toString_1(self.mouseActionScriptInputInterface.getPoint_0().x))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseYJTextField.setText_1(Integer.toString_1(self.mouseActionScriptInputInterface.getPoint_0().y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionScriptInputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateInputType_0():
    var comboBoxModel = self.inputAutomationTypeJComboBox.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var selectedItem = comboBoxModel.getSelectedItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not StringValidationUtil.getInstance_0().isEmpty_1(selectedItem)):
        self.mouseActionScriptInputInterface.setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(selectedItem))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    updateInputType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionScriptInputInterface.setTime_1(Integer.valueOf_1(self.mouseDelayJTextField.getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Button State: ") + J.jstr(self.mouseActionScriptInputInterface.getButtonClicks_0())), self, "update")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.button1JCheckBox.isSelected_0():
        if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON1_MASK)) == 0):
            self.mouseActionScriptInputInterface.setButtonClicks_1((self.mouseActionScriptInputInterface.getButtonClicks_0() | JInputEvent.BUTTON1_MASK))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs("Button 1 Selected: ") + J.jstr(self.mouseActionScriptInputInterface.getButtonClicks_0())), self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON1_MASK)) != 0):
            self.mouseActionScriptInputInterface.setButtonClicks_1((self.mouseActionScriptInputInterface.getButtonClicks_0() ^ JInputEvent.BUTTON1_MASK))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs("Button 1 Deselected: ") + J.jstr(self.mouseActionScriptInputInterface.getButtonClicks_0())), self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.button2JCheckBox.isSelected_0():
        if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON2_MASK)) == 0):
            self.mouseActionScriptInputInterface.setButtonClicks_1((self.mouseActionScriptInputInterface.getButtonClicks_0() | JInputEvent.BUTTON2_MASK))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs("Button 2 Selected: ") + J.jstr(self.mouseActionScriptInputInterface.getButtonClicks_0())), self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (((self.mouseActionScriptInputInterface.getButtonClicks_0() & JInputEvent.BUTTON2_MASK)) != 0):
            self.mouseActionScriptInputInterface.setButtonClicks_1((self.mouseActionScriptInputInterface.getButtonClicks_0() ^ JInputEvent.BUTTON2_MASK))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs("Button 2 Deselected: ") + J.jstr(self.mouseActionScriptInputInterface.getButtonClicks_0())), self, "update")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var mouseXString = self.mouseXJTextField.getText_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not StringValidationUtil.getInstance_0().isEmpty_1(mouseXString)) and StringValidationUtil.getInstance_0().isNumber_1(mouseXString)):
        self.mouseActionScriptInputInterface.getPoint_0().x = Integer.parseInt_1(mouseXString)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var mouseYString = self.mouseYJTextField.getText_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not StringValidationUtil.getInstance_0().isEmpty_1(mouseYString)) and StringValidationUtil.getInstance_0().isNumber_1(mouseYString)):
        self.mouseActionScriptInputInterface.getPoint_0().y = Integer.parseInt_1(mouseYString)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionScriptInputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMouseActionJDialog_0():
    return self.mouseActionJDialog

func setMouseActionJDialog_1(mouseActionJDialog):
    self.mouseActionJDialog = mouseActionJDialog

func initComponents_0():
    self.mouseActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button1JCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button2JCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseXJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseYJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputTypeJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationTypeJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseDelayJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(275, 185))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("Mouse Input Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(MouseActionScriptInputJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Buttons:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Move To:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button1JCheckBox.setText_1(CommonPhoneStrings.getInstance_0().ONE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button1JCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button1JCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button2JCheckBox.setText_1(CommonPhoneStrings.getInstance_0().TWO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button2JCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button2JCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.button2JCheckBox.addActionListener_1(MouseActionScriptInputJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4.setText_1("x:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseXJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5.setText_1("y:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseYJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputTypeJLabel.setText_1("Input Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6.setText_1("Delay:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseDelayJTextField.setText_1("100")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var mouseActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.mouseActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionJDialog.getContentPane_0().setLayout_1(mouseActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    mouseActionJDialogLayout.setHorizontalGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.inputTypeJLabel).addGroup_2(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.jLabel2).addGap_3(25, 25, 25)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel3).addComponent_1(self.jLabel6)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED))).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_5(self.mouseDelayJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 154, Short.MAX_VALUE).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.titleJLabel).addGap_3(45, 45, 45)).addGroup_2(GroupLayout.Alignment.TRAILING, mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.inputAutomationTypeJComboBox, 0, 154, Short.MAX_VALUE)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.button1JCheckBox).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.button2JCheckBox)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.okJButton)).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.jLabel4).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 5, Short.MAX_VALUE).addComponent_4(self.mouseXJTextField, GroupLayout.PREFERRED_SIZE, 59, GroupLayout.PREFERRED_SIZE))).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel5).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.mouseYJTextField, GroupLayout.DEFAULT_SIZE, 62, Short.MAX_VALUE))))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    mouseActionJDialogLayout.setVerticalGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(mouseActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.titleJLabel).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.inputTypeJLabel).addComponent_4(self.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.jLabel2, GroupLayout.PREFERRED_SIZE, 15, GroupLayout.PREFERRED_SIZE).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.button1JCheckBox).addComponent_1(self.button2JCheckBox))).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel6).addComponent_4(self.mouseDelayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(mouseActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel3).addComponent_1(self.jLabel4).addComponent_1(self.jLabel5).addComponent_4(self.mouseYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_4(self.mouseXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_1(self.okJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mouseActionJButton.addActionListener_1(MouseActionScriptInputJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Mouse:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 36, Short.MAX_VALUE).addComponent_1(self.mouseActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.mouseActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func button2JCheckBoxActionPerformed_1(evt):
    pass

func okJButtonActionPerformed_1(evt):
    while true:
        update_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        getMouseActionJDialog_0().setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "okButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mouseActionJButtonActionPerformed_1(evt):
    getMouseActionJDialog_0().setVisible_1(true)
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
        jouter.button2JCheckBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends ActionListener:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func actionPerformed_1(evt):
        jouter.mouseActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

