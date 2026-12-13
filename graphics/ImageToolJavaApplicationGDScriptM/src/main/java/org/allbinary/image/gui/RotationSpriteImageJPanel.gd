# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name RotationSpriteImageJPanel
extends JPanel

const jinterfaces_RotationSpriteImageJPanel = " ImageProcessorInputCompositeInterface "
const jclassname_RotationSpriteImageJPanel = "org.allbinary.image.gui.RotationSpriteImageJPanel"
var logUtil = null
var commonStrings = null
var imageStrings = null
var imageProcessorInput = null
var result = null
var generateJButton = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jPanel1 = null
var jPanel2 = null
var jPanel3 = null
var totalAngleJComboBox = null
var totalFramesJComboBox = null
var writeOverOriginalJCheckBox = null

func jfields_RotationSpriteImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageStrings = ImageStrings.getInstance_0()
    return self

func jinit_RotationSpriteImageJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_RotationSpriteImageJPanel()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageProcessorInput = imageProcessorInput
    return self

func process_0():
    RotationSpriteImageJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.jPanel1 = RotationSpriteImageJPanel.JAnon2.jnew(self).jinit_JPanel_0().jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAngleJComboBox = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel3 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_3(0, 436, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_3(0, 227, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalFramesJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1([CommonPhoneStrings.getInstance_0().FOUR, CommonPhoneStrings.getInstance_0().NINE, "18", "20", "36"]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Total Frames:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.setText_1("Generate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.addActionListener_1(RotationSpriteImageJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAngleJComboBox.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(["360", "90"]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalAngleJComboBox.addActionListener_1(RotationSpriteImageJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Total Angle:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.setText_1("Write Over Original")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel2Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2.setLayout_1(jPanel2Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel2Layout.createSequentialGroup_0().add_3(8, 8, 8).add_1(self.jLabel1).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_4(self.totalFramesJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.jLabel3).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_4(self.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.writeOverOriginalJCheckBox).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.generateJButton).addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_1(self.jLabel1).add_4(self.totalFramesJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_1(self.generateJButton).add_4(self.totalAngleJComboBox, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_1(self.jLabel3).add_1(self.writeOverOriginalJCheckBox)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Results:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel3Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel3)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel3.setLayout_1(jPanel3Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel3Layout.setHorizontalGroup_1(jPanel3Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel3Layout.createSequentialGroup_0().add_1(self.jLabel2).addContainerGap_2(377, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel3Layout.setVerticalGroup_1(jPanel3Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(self.jLabel2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_5(org.jdesktop.layout.GroupLayout.TRAILING, self.jPanel2, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add_1(layout.createSequentialGroup_0().addContainerGap_0().add_4(self.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap_0()).add_4(self.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(layout.createSequentialGroup_0().add_4(self.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.UNRELATED).add_4(self.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_4(self.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateJButtonActionPerformed_1(evt):
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func totalAngleJComboBoxActionPerformed_1(evt):
    pass

func getImageProcessorInput_0():
    return self.imageProcessorInput

func setImageProcessorInput_1(imageProcessorInput):
    self.imageProcessorInput = imageProcessorInput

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
            var generatedBufferedImageArray = null
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < J.jlen(bufferedImageArray)):
                    var totalFrames = Integer.valueOf_1(jouter.totalFramesJComboBox.getSelectedItem_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var totalAngle = Integer.valueOf_1(jouter.totalAngleJComboBox.getSelectedItem_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    generatedBufferedImageArray = ImageJ2SERotationUtil.getInstance_0().getRotatedImages_3(bufferedImageArray[index], totalFrames, totalAngle)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    jouter.result = ImageJ2SERotationUtil.getInstance_0().createSpriteImage_1(generatedBufferedImageArray)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.jouter.getParent_0().repaint_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var file = imageProcessorInput.getFiles_0()[index]
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (not jouter.writeOverOriginalJCheckBox.isSelected_0()):
                        var filePath = file.getAbsolutePath_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        var extensionIndex = J.s_indexOf_1(filePath, jouter.imageStrings.PNG_EXTENSION)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        filePath = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(J.s_substring_2(filePath, 0, extensionIndex)).append_1(CommonSeps.getInstance_0().UNDERSCORE).append_1("sprite").append_1(jouter.imageStrings.PNG_EXTENSION))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        logUtil.putF_3((J.jstrs("New File Path: ") + J.jstrs(filePath)), self, jouter.commonStrings.RUN)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        file = File.new().jinit_File_1(filePath)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var isWritten = ImageIO.write_3(jouter.result, jouter.imageStrings.PNG, file)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("File: ") + J.jstr(file))) + J.jstrs(" Wrote: "))) + J.jstr(isWritten)), self, jouter.commonStrings.RUN)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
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
        jouter.generateJButtonActionPerformed_1(evt)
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
        jouter.totalAngleJComboBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

