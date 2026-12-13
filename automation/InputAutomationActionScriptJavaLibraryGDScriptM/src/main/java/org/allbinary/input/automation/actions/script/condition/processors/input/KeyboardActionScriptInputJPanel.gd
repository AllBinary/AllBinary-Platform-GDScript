# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name KeyboardActionScriptInputJPanel
extends JPanel

const jinterfaces_KeyboardActionScriptInputJPanel = " "
const jclassname_KeyboardActionScriptInputJPanel = "org.allbinary.input.automation.actions.script.condition.processors.input.KeyboardActionScriptInputJPanel"
var logUtil = null
var commonStrings = null
var keyActionScriptInputInterface = null
var addKeyJLabel = null
var delayBetweenJLabel = null
var delayJTextField = null
var holdTimeJLabel = null
var inputAutomationTypeJComboBox = null
var inputTypeJLabel = null
var jLabel1 = null
var jPanel1 = null
var keyActionJButton = null
var keyActionJDialog = null
var keyIntegerJComboBox = null
var keyNameJComboBox = null
var normalJRadioButton = null
var okJButton = null
var pressJRadioButton = null
var releaseJRadioButton = null
var sequenceJRadioButton = null
var simultaneousJRadioButton = null
var testJLabel = null
var textJTextField = null
var timeJTextField = null
var titleJLabel = null

func jfields_KeyboardActionScriptInputJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_KeyboardActionScriptInputJPanel_1(keyActionScriptInputInterface):
    super.jinit_JPanel_0()
    self.jfields_KeyboardActionScriptInputJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyActionScriptInputInterface = keyActionScriptInputInterface
    var defaultComboBoxModel = DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    defaultComboBoxModel.addElement_1(TempInputRobotNames.DX_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    defaultComboBoxModel.addElement_1(InputRobot.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.inputAutomationTypeJComboBox.setModel_1(defaultComboBoxModel)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyNameJComboBox.setModel_1(KeyNameDefaultComboBoxModelFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.keyIntegerJComboBox.setModel_1(KeyCharDefaultComboBoxModelFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if self.keyActionScriptInputInterface.isNormal_0():
        self.normalJRadioButton.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.pressJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.releaseJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    elif self.keyActionScriptInputInterface.isPress_0():
        self.normalJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.pressJRadioButton.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.releaseJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    elif self.keyActionScriptInputInterface.isRelease_0():
        self.normalJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.pressJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.releaseJRadioButton.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    var inputTypeComboBoxModel = self.inputAutomationTypeJComboBox.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    inputTypeComboBoxModel.setSelectedItem_1(self.keyActionScriptInputInterface.getInputRobotInterface_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textJTextField.setText_1(self.keyActionScriptInputInterface.getText_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.delayJTextField.setText_1(Integer.toString_1(self.keyActionScriptInputInterface.getDelayBetweenKeys_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeJTextField.setText_1(Integer.toString_1(self.keyActionScriptInputInterface.getTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionScriptInputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateInputType_0():
    var comboBoxModel = self.inputAutomationTypeJComboBox.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var selectedItem = comboBoxModel.getSelectedItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not StringValidationUtil.getInstance_0().isEmpty_1(selectedItem)):
        self.keyActionScriptInputInterface.setInputRobotInterface_1(InputRobotFactory.getInstance_0().get_1(selectedItem))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedKey_0():
    var comboBoxModel = self.keyNameJComboBox.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var selectedItem = comboBoxModel.getSelectedItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not StringValidationUtil.getInstance_0().isEmpty_1(selectedItem)):
        return KeySingletonFactory.getHashtable_0().get_1(selectedItem)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func updateKeys_0():
    var text = self.textJTextField.getText_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionScriptInputInterface.setText_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    updateInputType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateKeys_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionScriptInputInterface.setTime_1(J.d_intValue_0(Integer.valueOf_1(self.timeJTextField.getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionScriptInputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getKeyActionJDialog_0():
    return self.keyActionJDialog

func setKeyActionJDialog_1(keyActionJDialog):
    self.keyActionJDialog = keyActionJDialog

func initComponents_0():
    self.keyActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.addKeyJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyNameJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.holdTimeJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationTypeJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputTypeJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.delayJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.delayBetweenJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pressJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.releaseJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sequenceJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyIntegerJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(255, 280))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setHorizontalAlignment_1(SwingConstants.CENTER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("Keyboard Input Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.addKeyJLabel.setText_1("Add Key:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyNameJComboBox.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.timeJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.holdTimeJLabel.setText_1("Hold Time (ms):")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputTypeJLabel.setText_1("Input Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.delayBetweenJLabel.setText_1("Delay Between Keys (ms):")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.testJLabel.setText_1("Text:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pressJRadioButton.setText_1("Press")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pressJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pressJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pressJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.releaseJRadioButton.setText_1("Release")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.releaseJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.releaseJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.releaseJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton.setText_1("Normal")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.normalJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton.setText_1("Simultaneous")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.simultaneousJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sequenceJRadioButton.setText_1("Sequence")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sequenceJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sequenceJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.sequenceJRadioButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setHorizontalTextPosition_1(SwingConstants.CENTER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.add_1(self.okJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyIntegerJComboBox.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var keyActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.keyActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionJDialog.getContentPane_0().setLayout_1(keyActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    keyActionJDialogLayout.setHorizontalGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addGroup_1(keyActionJDialogLayout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addComponent_4(self.addKeyJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_4(self.inputTypeJLabel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_4(self.inputAutomationTypeJComboBox, 0, 148, Short.MAX_VALUE).addComponent_5(self.textJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 148, Short.MAX_VALUE).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_4(self.keyNameJComboBox, 0, 101, Short.MAX_VALUE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE)))).addComponent_4(self.testJLabel, GroupLayout.PREFERRED_SIZE, 60, GroupLayout.PREFERRED_SIZE).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.normalJRadioButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.pressJRadioButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.releaseJRadioButton).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 48, GroupLayout.PREFERRED_SIZE)).addGroup_2(GroupLayout.Alignment.TRAILING, keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.holdTimeJLabel).addGap_3(22, 22, 22).addComponent_4(self.timeJTextField, GroupLayout.DEFAULT_SIZE, 113, Short.MAX_VALUE)).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.delayBetweenJLabel).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent_4(self.delayJTextField, GroupLayout.PREFERRED_SIZE, 68, GroupLayout.PREFERRED_SIZE)).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.simultaneousJRadioButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.sequenceJRadioButton))).addContainerGap_0()).addComponent_5(self.titleJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    keyActionJDialogLayout.setVerticalGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(keyActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.titleJLabel).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.inputTypeJLabel).addComponent_4(self.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.addKeyJLabel).addComponent_4(self.keyIntegerJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_4(self.keyNameJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.testJLabel).addComponent_4(self.textJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.pressJRadioButton).addComponent_1(self.normalJRadioButton).addComponent_1(self.releaseJRadioButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.holdTimeJLabel).addComponent_4(self.timeJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.delayBetweenJLabel).addComponent_4(self.delayJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(keyActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.simultaneousJRadioButton).addComponent_1(self.sequenceJRadioButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyActionJButton.addActionListener_1(KeyboardActionScriptInputJPanel.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Key:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 49, Short.MAX_VALUE).addComponent_1(self.keyActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.keyActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func prependText_1(integer):
    if (integer != null):
        var newKey = (J.jstrs((J.jstrs("&#") + J.jstrs(J.d_toString_0(integer)))) + J.jstrs(";"))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.textJTextField.setText_1((J.jstrs(newKey) + J.jstr(self.textJTextField.getText_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyIntegerJComboBoxActionPerformed_1(evt):
    self.keyIntegerJComboBox.getSelectedIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyNameJComboBox.setSelectedIndex_1(self.keyIntegerJComboBox.getSelectedIndex_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func sequenceJRadioButtonActionPerformed_1(evt):
    if self.sequenceJRadioButton.isSelected_0():
        self.delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().ONE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.simultaneousJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func simultaneousJRadioButtonActionPerformed_1(evt):
    if self.simultaneousJRadioButton.isSelected_0():
        self.delayJTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.sequenceJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyNameJComboBoxActionPerformed_1(evt):
    var integer = getSelectedKey_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    prependText_1(integer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.keyIntegerJComboBox.setSelectedIndex_1(self.keyNameJComboBox.getSelectedIndex_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func okJButtonActionPerformed_1(evt):
    while true:
        update_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        getKeyActionJDialog_0().setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "okButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyActionJButtonActionPerformed_1(evt):
    getKeyActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func normalJRadioButtonActionPerformed_1(evt):
    if self.normalJRadioButton.isSelected_0():
        self.keyActionScriptInputInterface.setNormal_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.pressJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releaseJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func releaseJRadioButtonActionPerformed_1(evt):
    if self.releaseJRadioButton.isSelected_0():
        self.keyActionScriptInputInterface.setRelease_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.keyActionScriptInputInterface.setPress_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.pressJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.normalJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func pressJRadioButtonActionPerformed_1(evt):
    if self.pressJRadioButton.isSelected_0():
        self.keyActionScriptInputInterface.setPress_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.keyActionScriptInputInterface.setRelease_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.releaseJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.normalJRadioButton.setSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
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
        jouter.keyNameJComboBoxActionPerformed_1(evt)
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
        jouter.pressJRadioButtonActionPerformed_1(evt)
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
        jouter.releaseJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon4 extends ActionListener:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        return self
    
    func actionPerformed_1(evt):
        jouter.normalJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon5 extends ActionListener:
    const jinterfaces_JAnon5 = " "
    const jclassname_JAnon5 = "JAnon5"
    var jouter = null
    static func jnew(o):
        var r = JAnon5.new()
        r.jouter = o
        return r
    func jfields_JAnon5():
        return self
    
    func actionPerformed_1(evt):
        jouter.simultaneousJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends ActionListener:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func actionPerformed_1(evt):
        jouter.sequenceJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon7 extends ActionListener:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        return self
    
    func actionPerformed_1(evt):
        jouter.okJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon8 extends ActionListener:
    const jinterfaces_JAnon8 = " "
    const jclassname_JAnon8 = "JAnon8"
    var jouter = null
    static func jnew(o):
        var r = JAnon8.new()
        r.jouter = o
        return r
    func jfields_JAnon8():
        return self
    
    func actionPerformed_1(evt):
        jouter.keyIntegerJComboBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon9 extends ActionListener:
    const jinterfaces_JAnon9 = " "
    const jclassname_JAnon9 = "JAnon9"
    var jouter = null
    static func jnew(o):
        var r = JAnon9.new()
        r.jouter = o
        return r
    func jfields_JAnon9():
        return self
    
    func actionPerformed_1(evt):
        jouter.keyActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

