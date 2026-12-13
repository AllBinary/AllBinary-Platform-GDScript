# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name InputAutomationTypeJPanel
extends JPanel

const jinterfaces_InputAutomationTypeJPanel = " "
const jclassname_InputAutomationTypeJPanel = "org.allbinary.input.automation.actions.script.condition.processors.input.InputAutomationTypeJPanel"
var inputAutomationTypeJComboBox = null
var jLabel1 = null

func jfields_InputAutomationTypeJPanel():
    return self

func jinit_InputAutomationTypeJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_InputAutomationTypeJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInputAutomationTypeJComboBox_0():
    return self.inputAutomationTypeJComboBox

func setInputAutomationTypeJComboBox_1(inputAutomationTypeJComboBox):
    self.inputAutomationTypeJComboBox = inputAutomationTypeJComboBox

func initComponents_0():
    self.inputAutomationTypeJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationTypeJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(["DirectX", "DirectX 8", "Low Level", "Java Robot"]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Input Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.inputAutomationTypeJComboBox, 0, 98, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_4(self.inputAutomationTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

