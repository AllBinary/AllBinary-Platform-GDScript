# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
class_name BasicTextJDialog
extends JDialog

const jinterfaces_BasicTextJDialog = " "
const jclassname_BasicTextJDialog = "org.allbinary.gui.dialog.BasicTextJDialog"
var closeListenerInterface = null
var jButton1 = null
var textJLabel = null

func jfields_BasicTextJDialog():
    return self

func jinit_BasicTextJDialog_3(parent, modal, text):
    super.jinit_JDialog_2(parent, modal)
    self.jfields_BasicTextJDialog()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setText_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setText_1(text):
    self.textJLabel.setText_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addCloseListener_1(closeListenerInterface):
    self.closeListenerInterface = closeListenerInterface

func jinit_BasicTextJDialog_1(text):
    super.jinit_JDialog_0()
    self.jfields_BasicTextJDialog()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.textJLabel.setText_1(text)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.jButton1 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultCloseOperation_1(WindowConstants.DISPOSE_ON_CLOSE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.addActionListener_1(BasicTextJDialog.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.textJLabel.setText_1("No Text Set")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(self.jButton1)).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_4(self.textJLabel, GroupLayout.DEFAULT_SIZE, 184, Short.MAX_VALUE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGap_3(20, 20, 20).addComponent_4(self.textJLabel, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE).addGap_3(30, 30, 30).addComponent_1(self.jButton1)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton1ActionPerformed_1(evt):
    setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.closeListenerInterface != null):
        self.closeListenerInterface.onClose_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    EventQueue.invokeLater_1(BasicTextJDialog.JAnon2.jnew(null).jinit_ARunnable_0().jfields_JAnon2())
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
        jouter.jButton1ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ARunnable:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func run_0():
        BasicTextJDialog.new().jinit_BasicTextJDialog_3(JFrame.new().jinit_JFrame_0(), true, "Test").setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return

