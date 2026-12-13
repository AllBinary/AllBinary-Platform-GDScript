# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.dialog
class_name RotateJDialog
extends JDialog

const jinterfaces_RotateJDialog = " "
const jclassname_RotateJDialog = "org.allbinary.graphics.j2me.dialog.RotateJDialog"
var logUtil = null
var hashMap = null
var angleIncrementJTextField = null
var jButton1 = null
var jLabel1 = null
var jLabel2 = null
var jPanel1 = null
var totalRotationJTextField = null

func jfields_RotateJDialog():
    self.logUtil = LogUtil.getInstance_0()
    self.hashMap = StdUtil.getInstance_0().createHashMap_0()
    return self

func jinit_RotateJDialog_2(parent, modal):
    super.jinit_JDialog_2(parent, modal)
    self.jfields_RotateJDialog()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.angleIncrementJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalRotationJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultCloseOperation_1(WindowConstants.DISPOSE_ON_CLOSE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.angleIncrementJTextField.setText_1("36")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Angle Increment:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalRotationJTextField.setText_1("360")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Total Angular Rotation:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.addActionListener_1(RotateJDialog.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addGap_3(62, 62, 62).addComponent_1(self.jButton1).addContainerGap_2(62, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jButton1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_1(self.jLabel1).addComponent_1(self.jLabel2)).addPreferredGap_1(LayoutStyle.ComponentPlacement.UNRELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_5(self.totalRotationJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent_5(self.angleIncrementJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 31, GroupLayout.PREFERRED_SIZE)).addContainerGap_0()).addComponent_5(self.jPanel1, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.angleIncrementJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel1)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.totalRotationJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel2)).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 16, Short.MAX_VALUE).addComponent_4(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton1ActionPerformed_1(evt):
    while true:
        self.hashMap.put_2(Integer.valueOf_1(0), Integer.valueOf_1(self.angleIncrementJTextField.getText_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.hashMap.put_2(Integer.valueOf_1(1), Integer.valueOf_1(self.totalRotationJTextField.getText_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        (getParent_0()).onHashMap_1(self.hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(commonStrings.EXCEPTION, self, "jButton1ActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    EventQueue.invokeLater_1(RotateJDialog.JAnon2.jnew(null).jinit_ARunnable_0().jfields_JAnon2())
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
        var dialog = RotateJDialog.new().jinit_RotateJDialog_2(JFrame.new().jinit_JFrame_0(), true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        dialog.addWindowListener_1(RotateJDialog.JAnon3.jnew(self).jinit_WindowAdapter_0().jfields_JAnon3())
        if JThrowable.any_pending and JThrowable.pending != null: return
        dialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends WindowAdapter:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func windowClosing_1(e):
        System.exit_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return

