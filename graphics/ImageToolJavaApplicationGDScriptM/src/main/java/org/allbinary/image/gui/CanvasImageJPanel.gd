# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name CanvasImageJPanel
extends JPanel

const jinterfaces_CanvasImageJPanel = " ImageProcessedVisitor "
const jclassname_CanvasImageJPanel = "org.allbinary.image.gui.CanvasImageJPanel"
var logUtil = null
var commonStrings = null
var commonSeps = null
var imageStrings = null
var imageProcessorInput = null
var result = null
var generateJButton = null
var heightReductionTextField = null
var heightReductionTextField1 = null
var jLabel4 = null
var jLabel5 = null
var jLabel6 = null
var jLabel7 = null
var jLabel8 = null
var jPanel1 = null
var jPanel2 = null
var widthReductionTextField = null
var widthReductionTextField1 = null
var writeOverOriginalJCheckBox = null

func jfields_CanvasImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.imageStrings = ImageStrings.getInstance_0()
    return self

func jinit_CanvasImageJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_CanvasImageJPanel()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageProcessorInput = imageProcessorInput
    return self

func process_0():
    CanvasImageJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.writeOverOriginalJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = CanvasImageJPanel.JAnon2.jnew(self).jinit_JPanel_0().jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField1 = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField1 = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.setText_1("Write Over Original")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.addActionListener_1(CanvasImageJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 0, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 196, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.setText_1("Generate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.addActionListener_1(CanvasImageJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4.setText_1("Results:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5.setText_1("Right:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField.addActionListener_1(CanvasImageJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6.setText_1("Bottom")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField1.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.widthReductionTextField1.addActionListener_1(CanvasImageJPanel.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7.setText_1("Top")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8.setText_1("Left:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.heightReductionTextField1.setText_1(CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel2Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2.setLayout_1(jPanel2Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.jLabel8).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel5).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 41, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel7).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel6).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, 46, GroupLayout.PREFERRED_SIZE).addContainerGap_2(140, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, jPanel2Layout.createSequentialGroup_0().addGap_3(0, 16, Short.MAX_VALUE).addGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel6).addComponent_4(self.heightReductionTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel8).addComponent_4(self.widthReductionTextField1, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel7).addComponent_4(self.heightReductionTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addGroup_1(jPanel2Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel5).addComponent_4(self.widthReductionTextField, GroupLayout.PREFERRED_SIZE, 22, GroupLayout.PREFERRED_SIZE)))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.jPanel2, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addGap_3(78, 78, 78)).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel4).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.writeOverOriginalJCheckBox).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.generateJButton))).addGap_3(0, 0, Short.MAX_VALUE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.jPanel2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.generateJButton).addComponent_1(self.writeOverOriginalJCheckBox)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel4).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func writeOverOriginalJCheckBoxActionPerformed_1(evt):
    pass

func generateJButtonActionPerformed_1(evt):
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func widthReductionTextFieldActionPerformed_1(evt):
    pass

func widthReductionTextField1ActionPerformed_1(evt):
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
            var canvasTrimUtil = CanvasTrimUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var canvasExpandUtil = CanvasExpandUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var leftReduction = Integer.valueOf_1(jouter.widthReductionTextField1.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var topReduction = Integer.valueOf_1(jouter.heightReductionTextField1.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var widthReduction = Integer.valueOf_1(jouter.widthReductionTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var heightReduction = Integer.valueOf_1(jouter.heightReductionTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if ((((leftReduction <= 0) or (topReduction <= 0)) or (widthReduction <= 0)) or (heightReduction <= 0)):
                canvasTrimUtil.process_6(self.jouter.getImageProcessorInput_0(), (((int(-leftReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-topReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-widthReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-heightReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.jouter)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                canvasExpandUtil.process_4(self.jouter.getImageProcessorInput_0(), leftReduction, topReduction, self.jouter)
                if JThrowable.any_pending and JThrowable.pending != null: break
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
        jouter.generateJButtonActionPerformed_1(evt)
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
        jouter.widthReductionTextFieldActionPerformed_1(evt)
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
        jouter.widthReductionTextField1ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

