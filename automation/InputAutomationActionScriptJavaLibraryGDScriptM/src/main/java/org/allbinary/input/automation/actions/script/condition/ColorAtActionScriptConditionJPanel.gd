# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name ColorAtActionScriptConditionJPanel
extends JPanel

const jinterfaces_ColorAtActionScriptConditionJPanel = " "
const jclassname_ColorAtActionScriptConditionJPanel = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel"
var logUtil = null
var commonStrings = null
var colorAtActionScriptConditionInterface = null
var blueJLabel = null
var colorAtActionJButton = null
var colorAtActionJDialog = null
var colorAtXJTextField = null
var colorAtYJTextField = null
var colorRangeJLabel = null
var greenJLabel = null
var jLabel1 = null
var locationJLabel = null
var maxBlueJTextField = null
var maxGreenJTextField = null
var maxJLabel = null
var maxRedJTextField = null
var minBlueJTextField = null
var minGreenJTextField = null
var minJLabel = null
var minRedJTextField = null
var okJButton = null
var redJLabel = null
var titleJLabel = null
var xJLabel = null
var yJLabel = null

func jfields_ColorAtActionScriptConditionJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ColorAtActionScriptConditionJPanel_1(colorAtActionScriptConditionInterface):
    super.jinit_JPanel_0()
    self.jfields_ColorAtActionScriptConditionJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.colorAtActionScriptConditionInterface = colorAtActionScriptConditionInterface
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    var colorRangeInterface = self.colorAtActionScriptConditionInterface.getColorRangeInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMinRedJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMinRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMaxRedJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMaxRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMinGreenJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMinGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMaxGreenJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMaxGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMinBlueJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMinBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMaxBlueJTextField_0().setText_1(Integer.toString_1(colorRangeInterface.getMaxBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getColorAtXJTextField_0().setText_1(Integer.toString_1(self.colorAtActionScriptConditionInterface.getPoint_0().x))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getColorAtYJTextField_0().setText_1(Integer.toString_1(self.colorAtActionScriptConditionInterface.getPoint_0().y))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    var colorRangeInterface = self.colorAtActionScriptConditionInterface.getColorRangeInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMinRed_1(J.d_intValue_0(Integer.valueOf_1(getMinRedJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMaxRed_1(J.d_intValue_0(Integer.valueOf_1(getMaxRedJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMinGreen_1(J.d_intValue_0(Integer.valueOf_1(getMinGreenJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMaxGreen_1(J.d_intValue_0(Integer.valueOf_1(getMaxGreenJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMinBlue_1(J.d_intValue_0(Integer.valueOf_1(getMinBlueJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorRangeInterface.setMaxBlue_1(J.d_intValue_0(Integer.valueOf_1(getMaxBlueJTextField_0().getText_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var xString = getColorAtXJTextField_0().getText_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not StringValidationUtil.getInstance_0().isEmpty_1(xString)) and StringValidationUtil.getInstance_0().isNumber_1(xString)):
        self.colorAtActionScriptConditionInterface.getPoint_0().x = Integer.parseInt_1(xString)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var yString = getColorAtYJTextField_0().getText_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not StringValidationUtil.getInstance_0().isEmpty_1(yString)) and StringValidationUtil.getInstance_0().isNumber_1(yString)):
        self.colorAtActionScriptConditionInterface.getPoint_0().y = Integer.parseInt_1(xString)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionScriptConditionInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getColorAtXJTextField_0():
    return self.colorAtXJTextField

func setColorAtXJTextField_1(colorAtXJTextField):
    self.colorAtXJTextField = colorAtXJTextField

func getColorAtYJTextField_0():
    return self.colorAtYJTextField

func setColorAtYJTextField_1(colorAtYJTextField):
    self.colorAtYJTextField = colorAtYJTextField

func getMaxBlueJTextField_0():
    return self.maxBlueJTextField

func setMaxBlueJTextField_1(maxBlueJTextField):
    self.maxBlueJTextField = maxBlueJTextField

func getMaxGreenJTextField_0():
    return self.maxGreenJTextField

func setMaxGreenJTextField_1(maxGreenJTextField):
    self.maxGreenJTextField = maxGreenJTextField

func getMaxRedJTextField_0():
    return self.maxRedJTextField

func setMaxRedJTextField_1(maxRedJTextField):
    self.maxRedJTextField = maxRedJTextField

func getMinBlueJTextField_0():
    return self.minBlueJTextField

func setMinBlueJTextField_1(minBlueJTextField):
    self.minBlueJTextField = minBlueJTextField

func getMinGreenJTextField_0():
    return self.minGreenJTextField

func setMinGreenJTextField_1(minGreenJTextField):
    self.minGreenJTextField = minGreenJTextField

func getMinRedJTextField_0():
    return self.minRedJTextField

func setMinRedJTextField_1(minRedJTextField):
    self.minRedJTextField = minRedJTextField

func getYJLabel_0():
    return self.yJLabel

func setYJLabel_1(yJLabel):
    self.yJLabel = yJLabel

func getColorAtActionJDialog_0():
    return self.colorAtActionJDialog

func setColorAtActionJDialog_1(colorAtActionJDialog):
    self.colorAtActionJDialog = colorAtActionJDialog

func initComponents_0():
    self.colorAtActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.locationJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtXJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.xJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.yJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtYJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorRangeJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.redJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.greenJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blueJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(350, 250))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("              Color At Action Options            ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.locationJLabel.setText_1("Location:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.xJLabel.setText_1("X:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.yJLabel.setText_1("Y:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorRangeJLabel.setText_1("Color Range")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.redJLabel.setText_1("Red:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minJLabel.setText_1("Minimum")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxJLabel.setText_1("Maximum")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.greenJLabel.setText_1("Green:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blueJLabel.setText_1("Blue:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(ColorAtActionScriptConditionJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var colorAtActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.colorAtActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionJDialog.getContentPane_0().setLayout_1(colorAtActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorAtActionJDialogLayout.setHorizontalGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_1(self.okJButton).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.blueJLabel).addComponent_1(self.greenJLabel).addComponent_1(self.redJLabel).addComponent_1(self.colorRangeJLabel)).addGap_3(29, 29, 29)).addGroup_2(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.locationJLabel).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_1(self.xJLabel).addGap_3(18, 18, 18))).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.minBlueJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent_4(self.minGreenJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent_5(self.minJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_4(self.minRedJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE).addComponent_4(self.colorAtXJTextField, GroupLayout.DEFAULT_SIZE, 40, Short.MAX_VALUE)).addGap_3(16, 16, 16))).addGap_3(6, 6, 6).addComponent_1(self.yJLabel).addGap_3(24, 24, 24).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_5(self.maxJLabel, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup_2(GroupLayout.Alignment.LEADING, colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(1, 1, 1).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addComponent_2(self.maxBlueJTextField, GroupLayout.Alignment.TRAILING).addComponent_5(self.maxRedJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 43, Short.MAX_VALUE).addComponent_5(self.maxGreenJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 43, GroupLayout.PREFERRED_SIZE))).addComponent_5(self.colorAtYJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 44, Short.MAX_VALUE)).addGap_3(22, 22, 22)).addGroup_2(GroupLayout.Alignment.TRAILING, colorAtActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.titleJLabel).addGap_3(33, 33, 33)))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    colorAtActionJDialogLayout.setVerticalGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.titleJLabel).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(15, 15, 15).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.xJLabel).addComponent_1(self.locationJLabel).addComponent_4(self.colorAtXJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.yJLabel)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.minJLabel).addComponent_1(self.colorRangeJLabel)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.redJLabel)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.greenJLabel).addComponent_4(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(colorAtActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.blueJLabel).addComponent_4(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 17, Short.MAX_VALUE).addComponent_1(self.okJButton)).addGroup_1(colorAtActionJDialogLayout.createSequentialGroup_0().addGap_3(14, 14, 14).addComponent_4(self.colorAtYJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.maxJLabel).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPreferredSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorAtActionJButton.addActionListener_1(ColorAtActionScriptConditionJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Color At:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 15, Short.MAX_VALUE).addComponent_1(self.colorAtActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.colorAtActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func okJButtonActionPerformed_1(evt):
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getColorAtActionJDialog_0().setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func colorAtActionJButtonActionPerformed_1(evt):
    getColorAtActionJDialog_0().setVisible_1(true)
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
        jouter.colorAtActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

