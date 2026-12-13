# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.color
class_name ColorChooser
extends JPanel

const jinterfaces_ColorChooser = " "
const jclassname_ColorChooser = "org.allbinary.graphics.j2me.workarea.color.ColorChooser"
var jColorChooser1 = null

func jfields_ColorChooser():
    return self

func jinit_ColorChooser_0():
    super.jinit_JPanel_0()
    self.jfields_ColorChooser()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.jColorChooser1 = JColorChooser.new().jinit_JColorChooser_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(BorderLayout.new().jinit_BorderLayout_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_2(self.jColorChooser1, BorderLayout.CENTER)
    if JThrowable.any_pending and JThrowable.pending != null: return

