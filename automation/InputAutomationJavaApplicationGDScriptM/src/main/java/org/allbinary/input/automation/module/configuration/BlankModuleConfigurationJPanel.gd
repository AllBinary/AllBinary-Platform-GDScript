# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
class_name BlankModuleConfigurationJPanel
extends JPanel

const jinterfaces_BlankModuleConfigurationJPanel = " "
const jclassname_BlankModuleConfigurationJPanel = "org.allbinary.input.automation.module.configuration.BlankModuleConfigurationJPanel"
var jLabel1 = null

func jfields_BlankModuleConfigurationJPanel():
    return self

func jinit_BlankModuleConfigurationJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_BlankModuleConfigurationJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("No Configuration Available")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup_0().addContainerGap_2(231, Short.MAX_VALUE).addComponent_1(self.jLabel1).addGap_3(225, 225, 225)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.jLabel1).addContainerGap_2(362, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

