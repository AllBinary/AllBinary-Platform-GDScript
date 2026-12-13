# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog
class_name NewWorkAreaJDialog
extends JDialog

const jinterfaces_NewWorkAreaJDialog = " "
const jclassname_NewWorkAreaJDialog = "org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog"
var parent = null
var dimension = null
var xSizeJTextField = null
var ySizeJTextField = null
var nameJTextField = null

func jfields_NewWorkAreaJDialog():
    return self

func jinit_NewWorkAreaJDialog_4(parent, modal, dimension, newName):
    super.jinit_JDialog_2(parent, modal)
    self.jfields_NewWorkAreaJDialog()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    while true:
        initComponents_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.parent = parent
        self.xSizeJTextField = JTextField.new().jinit_JTextField_1("12")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.ySizeJTextField = JTextField.new().jinit_JTextField_1("12")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.nameJTextField = JTextField.new().jinit_JTextField_1(newName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.dimension = dimension
        var submitButton = JButton.new().jinit_JButton_1("Ok")
        if JThrowable.any_pending and JThrowable.pending != null: break
        submitButton.addActionListener_1(NewWorkAreaJDialog.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
        if JThrowable.any_pending and JThrowable.pending != null: break
        setSize_2(150, 100)
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().setLayout_1(GridLayout.new().jinit_GridLayout_2(5, 2))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(JLabel.new().jinit_JLabel_1("Please enter"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(JLabel.new().jinit_JLabel_1(" the size."))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(JLabel.new().jinit_JLabel_1("Name:"))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(self.nameJTextField)
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(JLabel.new().jinit_JLabel_1("X: "))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(self.xSizeJTextField)
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(JLabel.new().jinit_JLabel_1("Y: "))
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(self.ySizeJTextField)
        if JThrowable.any_pending and JThrowable.pending != null: break
        getContentPane_0().add_1(submitButton)
        if JThrowable.any_pending and JThrowable.pending != null: break
        show_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func disposeNewDialog_0():
    while true:
        var canvasWidth = self.xSizeJTextField.getText_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var canvasHeight = self.ySizeJTextField.getText_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newName = self.nameJTextField.getText_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (newName == null):
            JThrowable.jraise(GraphicsException.new().jinit_GraphicsException_3("No Name", self, "disposeNewDialog"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var workAreaJPanel = WorkAreaJPanel.new().jinit_WorkAreaJPanel_4(newName, self.dimension, J.d_intValue_0(canvasWidth), J.d_intValue_0(canvasHeight))
        if JThrowable.any_pending and JThrowable.pending != null: break
        workAreaJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.parent.add_1(workAreaJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dispose_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    addWindowListener_1(NewWorkAreaJDialog.JAnon2.jnew(self).jinit_WindowAdapter_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func closeDialog_1(evt):
    setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    while true:
        NewWorkAreaJDialog.new().jinit_NewWorkAreaJDialog_4(MyFrame.new().jinit_MyFrame_0(), true, Dimension.new().jinit_Dimension_2(100, 100), "testing").show_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        pass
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
        while true:
            jouter.disposeNewDialog_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends WindowAdapter:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func windowClosing_1(evt):
        jouter.closeDialog_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

