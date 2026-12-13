# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.properties
class_name PropertiesJPanel
extends JPanel

const jinterfaces_PropertiesJPanel = " "
const jclassname_PropertiesJPanel = "org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel"
var rotateJButton = null
var copyVerticalJButton = null
var leftJButton = null
var rotateJPanel = null
var angleJTextField = null
var workAreaPropertiesJPanel = null
var modifierJPanel = null
var upJButton = null
var jPanel8 = null
var downJButton = null
var jPanel7 = null
var rightJButton = null
var copyHorizontalJButton = null

func jfields_PropertiesJPanel():
    return self

func jinit_PropertiesJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_PropertiesJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_1(panel):
    self.workAreaPropertiesJPanel.add_1(panel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.workAreaPropertiesJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyVerticalJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyHorizontalJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.angleJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel7 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel8 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.leftJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rightJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(2, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.workAreaPropertiesJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.workAreaPropertiesJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(6, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyVerticalJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyVerticalJButton.setText_1("Copy Vertical")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.add_1(self.copyVerticalJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyHorizontalJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyHorizontalJButton.setText_1("Copy Horizontal")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.add_1(self.copyHorizontalJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJButton.setText_1("Rotate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJPanel.add_1(self.rotateJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.angleJTextField.setText_1("Angle")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotateJPanel.add_1(self.angleJTextField)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.add_1(self.rotateJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel7.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton.setText_1("Up")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel7.add_1(self.upJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton.setText_1("Down")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel7.add_1(self.downJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.add_1(self.jPanel7)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel8.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.leftJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.leftJButton.setText_1("Left")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel8.add_1(self.leftJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rightJButton.setFont_1(JFont.new().jinit_JFont_3("Dialog", 0, 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rightJButton.setText_1("Right")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel8.add_1(self.rightJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modifierJPanel.add_1(self.jPanel8)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.modifierJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return

