# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name SpriteSplitterImageJPanel
extends JPanel

const jinterfaces_SpriteSplitterImageJPanel = " ImageProcessedVisitor "
const jclassname_SpriteSplitterImageJPanel = "org.allbinary.image.gui.SpriteSplitterImageJPanel"
var logUtil = null
var commonStrings = null
var commonSeps = null
var imageStrings = null
var imageProcessorInput = null
var result = null
var generateJButton = null
var heightReductionTextField = null
var increaseHeightTextField = null
var increaseWidthTextField = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jLabel4 = null
var jLabel5 = null
var jLabel6 = null
var jLabel7 = null
var jLabel8 = null
var jPanel1 = null
var jPanel2 = null
var spriteTypeJComboBox = null
var totalAnimationsJComboBox = null
var totalFramesJComboBox = null
var widthReductionTextField = null
var writeOverOriginalJCheckBox = null

func jfields_SpriteSplitterImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.imageStrings = ImageStrings.getInstance_0()
    return self

func jinit_SpriteSplitterImageJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_SpriteSplitterImageJPanel()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageProcessorInput = imageProcessorInput
    return self

func process_0():
    SpriteSplitterImageJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.writeOverOriginalJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = SpriteSplitterImageJPanel.JAnon2.jnew(self).jinit_JPanel_0().jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = 70
    var animationStringArray2 = J.jnewarray((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    if true:
        var index = 1
        while (index < size):
            animationStringArray2[(((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = Integer.toString_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(animationStringArray2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAnimationsJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var animationStringArray = J.jnewarray((((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
    if true:
        var index = 1
        while (index < size):
            animationStringArray[(((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = Integer.toString_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAnimationsJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(animationStringArray))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.spriteTypeJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.spriteTypeJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1([SpriteSplitterUtil.getInstance_0().DIRECTIONAL_ANIMATIONS, SpriteSplitterUtil.getInstance_0().HORIZONTAL_ANIMATIONS, SpriteSplitterUtil.getInstance_0().HORIZONTAL_SPRITE]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.increaseWidthTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.increaseHeightTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.setText_1("Write Over Original")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.addActionListener_1(SpriteSplitterImageJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField.addActionListener_1(SpriteSplitterImageJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5.setText_1("Less Width:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4.setText_1("Results:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(self.jLabel4).addGap_3(0, 0, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(self.jLabel4).addGap_3(0, 184, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6.setText_1("Less Height:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.setText_1("Generate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.addActionListener_1(SpriteSplitterImageJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Row Total:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox.setSelectedIndex_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox.addActionListener_1(SpriteSplitterImageJPanel.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Column Total :")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAnimationsJComboBox.setSelectedIndex_1(3)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAnimationsJComboBox.addActionListener_1(SpriteSplitterImageJPanel.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Type:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.spriteTypeJComboBox.addActionListener_1(SpriteSplitterImageJPanel.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel2Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2.setLayout_1(jPanel2Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.jLabel1).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, 48, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel2).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, 39, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel3).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, 172, GroupLayout.PREFERRED_SIZE).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_4(self.totalFramesJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel2).addComponent_4(self.totalAnimationsJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel3).addComponent_4(self.spriteTypeJComboBox, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7.setText_1("More Width:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.increaseWidthTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.increaseWidthTextField.addActionListener_1(SpriteSplitterImageJPanel.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8.setText_1("More Height:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.increaseHeightTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.jPanel2, GroupLayout.PREFERRED_SIZE, 415, Short.MAX_VALUE).addGap_3(78, 78, 78)).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.writeOverOriginalJCheckBox).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.generateJButton)).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel5).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel6).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel7).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel8).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE))).addGap_3(0, 0, Short.MAX_VALUE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel7).addComponent_4(self.increaseWidthTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel8).addComponent_4(self.increaseHeightTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel5).addComponent_4(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel6).addComponent_4(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.writeOverOriginalJCheckBox).addComponent_1(self.generateJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func writeOverOriginalJCheckBoxActionPerformed_1(evt):
    pass

func generateJButtonActionPerformed_1(evt):
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func spriteTypeJComboBoxActionPerformed_1(evt):
    var spriteSplitterUtil = SpriteSplitterUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1(spriteSplitterUtil.ANIMATIONS_LABELS[self.spriteTypeJComboBox.getSelectedIndex_0()])
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1(spriteSplitterUtil.ANIMATIONS_LABELS[(self.spriteTypeJComboBox.getSelectedIndex_0() + 1)])
    if JThrowable.any_pending and JThrowable.pending != null: return

func totalAnimationsJComboBoxActionPerformed_1(evt):
    pass

func totalFramesJComboBoxActionPerformed_1(evt):
    pass

func widthReductionTextFieldActionPerformed_1(evt):
    pass

func increaseWidthTextFieldActionPerformed_1(evt):
    pass

func getImageProcessorInput_0():
    return self.imageProcessorInput

func setImageProcessorInput_1(imageProcessorInput):
    self.imageProcessorInput = imageProcessorInput

func visit_3(generatedBufferedImage, name, index):
    self.logUtil.putF_3(self.commonStrings.VISIT, self, self.commonStrings.VISIT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.result = generatedBufferedImage
    getParent_0().repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var file = self.imageProcessorInput.getFiles_0()[index]
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.writeOverOriginalJCheckBox.isSelected_0()):
        var filePath = file.getAbsolutePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var extensionIndex = J.s_indexOf_1(filePath, self.imageStrings.PNG_EXTENSION)
        if JThrowable.any_pending and JThrowable.pending != null: return
        filePath = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(J.s_substring_2(filePath, 0, extensionIndex)).append_1(self.commonSeps.UNDERSCORE).append_1(name).append_1(self.imageStrings.PNG_EXTENSION))
        if JThrowable.any_pending and JThrowable.pending != null: return
        file = File.new().jinit_File_1(filePath)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isWritten = ImageIO.write_3(self.result, self.imageStrings.PNG, file)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("File: ").append_1(StringUtil.getInstance_0().toString_1(file)).append_1(" Wrote: ").appendboolean_1(isWritten)), self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends JThread:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var spriteSplitterUtil = SpriteSplitterUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var spriteType = jouter.spriteTypeJComboBox.getSelectedItem_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var totalFrames = Integer.valueOf_1(jouter.totalFramesJComboBox.getSelectedItem_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var totalAnimations = Integer.valueOf_1(jouter.totalAnimationsJComboBox.getSelectedItem_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var widthReduction = Integer.valueOf_1(jouter.widthReductionTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var heightReduction = Integer.valueOf_1(jouter.heightReductionTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var increaseWidth = Integer.valueOf_1(jouter.increaseWidthTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var increaseHeight = Integer.valueOf_1(jouter.increaseHeightTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            spriteSplitterUtil.process_9(self.jouter.getImageProcessorInput_0(), totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, self.jouter)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends JPanel:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func paint_1(graphics):
        if (jouter.result != null):
            graphics.drawImage_6(jouter.result, 0, 0, jouter.result.getWidth_1(null), jouter.result.getHeight_1(null), null)
            if JThrowable.any_pending and JThrowable.pending != null: return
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
        jouter.writeOverOriginalJCheckBoxActionPerformed_1(evt)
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
        jouter.widthReductionTextFieldActionPerformed_1(evt)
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
        jouter.generateJButtonActionPerformed_1(evt)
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
        jouter.totalFramesJComboBoxActionPerformed_1(evt)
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
        jouter.totalAnimationsJComboBoxActionPerformed_1(evt)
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
        jouter.spriteTypeJComboBoxActionPerformed_1(evt)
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
        jouter.increaseWidthTextFieldActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

