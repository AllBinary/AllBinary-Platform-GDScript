# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name MirrorSpriteImageJPanel
extends JPanel

const jinterfaces_MirrorSpriteImageJPanel = " ImageProcessorInputCompositeInterface "
const jclassname_MirrorSpriteImageJPanel = "org.allbinary.image.gui.MirrorSpriteImageJPanel"
var logUtil = null
var commonStrings = null
var imageStrings = null
var imageProcessorInput = null
var result = null
var generateJButton = null
var horizontalJCheckBox = null
var imageHeightIsFrameSizeJCheckBox = null
var jLabel2 = null
var jLayeredPane1 = null
var jPanel1 = null
var jPanel2 = null
var jPanel3 = null
var verticleJCheckBox = null
var writeOverOriginalJCheckBox = null

func jfields_MirrorSpriteImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageStrings = ImageStrings.getInstance_0()
    return self

func jinit_MirrorSpriteImageJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_MirrorSpriteImageJPanel()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3("Starting", self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageProcessorInput = imageProcessorInput
    return self

func process_0():
    MirrorSpriteImageJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.jLayeredPane1 = JLayeredPane.new().jinit_JLayeredPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = MirrorSpriteImageJPanel.JAnon2.jnew(self).jinit_JPanel_0().jfields_JAnon2()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageHeightIsFrameSizeJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.horizontalJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.verticleJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel3 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_3(0, 507, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_3(0, 230, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageHeightIsFrameSizeJCheckBox.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageHeightIsFrameSizeJCheckBox.setText_1("Image Height Is Frame Size")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageHeightIsFrameSizeJCheckBox.setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageHeightIsFrameSizeJCheckBox.addActionListener_1(MirrorSpriteImageJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.horizontalJCheckBox.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.horizontalJCheckBox.setText_1("Horizontal")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.horizontalJCheckBox.setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.verticleJCheckBox.setText_1("Verticle")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.verticleJCheckBox.setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.writeOverOriginalJCheckBox.setText_1("Write Over Original")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.setText_1("Generate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJButton.addActionListener_1(MirrorSpriteImageJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel2Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel2.setLayout_1(jPanel2Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setHorizontalGroup_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel2Layout.createSequentialGroup_0().addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add_1(self.verticleJCheckBox).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.UNRELATED).add_1(self.horizontalJCheckBox).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.imageHeightIsFrameSizeJCheckBox).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.writeOverOriginalJCheckBox).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(self.generateJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel2Layout.setVerticalGroup_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel2Layout.createSequentialGroup_0().add_1(jPanel2Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_4(self.imageHeightIsFrameSizeJCheckBox, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add_1(self.horizontalJCheckBox).add_1(self.verticleJCheckBox).add_1(self.writeOverOriginalJCheckBox).add_4(self.generateJButton, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Results:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel3Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel3)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel3.setLayout_1(jPanel3Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel3Layout.setHorizontalGroup_1(jPanel3Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(jPanel3Layout.createSequentialGroup_0().add_1(self.jLabel2).addContainerGap_2(448, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel3Layout.setVerticalGroup_1(jPanel3Layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(self.jLabel2))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_2(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup_0().addContainerGap_0().add_4(self.jPanel3, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addContainerGap_0()).add_4(self.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add_1(layout.createSequentialGroup_0().add_4(self.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(layout.createSequentialGroup_0().add_4(self.jPanel2, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 25, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_4(self.jPanel3, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_4(self.jPanel1, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateJButtonActionPerformed_1(evt):
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func imageHeightIsFrameSizeJCheckBoxActionPerformed_1(evt):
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
                    generatedBufferedImageArray = MirrorImageUtil.getInstance_0().getImages_3(bufferedImageArray[index], jouter.verticleJCheckBox.isSelected_0(), jouter.horizontalJCheckBox.isSelected_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    jouter.result = BufferedImageUtil2.getInstance_0().createSpriteImage_1(generatedBufferedImageArray)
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
                        filePath = (J.jstrs((J.jstrs(J.s_substring_2(filePath, 0, extensionIndex)) + J.jstrs("_mirror"))) + J.jstr(jouter.imageStrings.PNG_EXTENSION))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        logUtil.putF_3((J.jstrs("Renamed File: ") + J.jstrs(filePath)), self, jouter.commonStrings.RUN)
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
        jouter.imageHeightIsFrameSizeJCheckBoxActionPerformed_1(evt)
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

