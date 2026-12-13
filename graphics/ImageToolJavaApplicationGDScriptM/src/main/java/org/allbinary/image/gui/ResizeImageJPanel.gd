# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ResizeImageJPanel
extends JPanel

const jinterfaces_ResizeImageJPanel = " ImageProcessorInputCompositeInterface "
const jclassname_ResizeImageJPanel = "org.allbinary.image.gui.ResizeImageJPanel"
var logUtil = null
var commonStrings = null
var imageProcessorInput = null
var aboveJButton = null
var adjustFor16AboveJButton = null
var adjustFor16BelowJButton = null
var floatPercentJTextField = null
var jComboBox1 = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jTextField1 = null
var jTextField2 = null
var updateJButton = null

func jfields_ResizeImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ResizeImageJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_ResizeImageJPanel()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageProcessorInput = imageProcessorInput
    var numberStringArray = J.jnewarray(101, null)
    numberStringArray[0] = Integer.toString_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 1
        while (index < 100):
            numberStringArray[index] = Integer.toString_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.jComboBox1.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(numberStringArray))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var araster = self.imageProcessorInput.getBufferedImageArray_0()[0].getAlphaRaster_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (araster == null):
        System.out.println_1("there is no Alpha channel!!!!!!!!!")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        System.out.println_1("Alpha channel found !")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    ResizeImageJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    ResizeImageJPanel.JAnon2.jnew(self).jinit_JThread_0().jfields_JAnon2().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateFor16Above_0():
    ResizeImageJPanel.JAnon3.jnew(self).jinit_JThread_0().jfields_JAnon3().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateFor16Below_0():
    ResizeImageJPanel.JAnon4.jnew(self).jinit_JThread_0().jfields_JAnon4().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageProcessorInput_0():
    return self.imageProcessorInput

func setImageProcessorInput_1(imageProcessorInput):
    self.imageProcessorInput = imageProcessorInput

func initComponents_0():
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jComboBox1 = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboveJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jTextField1 = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jTextField2 = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.floatPercentJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16AboveJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16BelowJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Percent:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jComboBox1.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1(["Item 1", "Item 2", "Item 3", "Item 4"]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboveJButton.setText_1("Process")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboveJButton.addActionListener_1(ResizeImageJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Width:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Height:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updateJButton.setText_1("Update")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updateJButton.addActionListener_1(ResizeImageJPanel.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.floatPercentJTextField.setText_1("-1.000000")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.floatPercentJTextField.setMinimumSize_1(Dimension.new().jinit_Dimension_2(120, 22))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16AboveJButton.setText_1("Adjust for 16 Above")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16AboveJButton.addActionListener_1(ResizeImageJPanel.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16BelowJButton.setText_1("Adjust for 16 Below")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.adjustFor16BelowJButton.addActionListener_1(ResizeImageJPanel.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel1).addComponent_1(self.jLabel2).addComponent_1(self.jLabel3)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addComponent_4(self.jComboBox1, 0, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_1(self.jTextField1).addComponent_1(self.jTextField2)).addPreferredGap_1(LayoutStyle.ComponentPlacement.UNRELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.adjustFor16AboveJButton).addComponent_1(self.adjustFor16BelowJButton)).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.updateJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.aboveJButton).addGap_3(0, 250, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_4(self.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_4(self.floatPercentJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.jTextField1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel2).addComponent_1(self.adjustFor16AboveJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel3).addComponent_4(self.jTextField2, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.adjustFor16BelowJButton)).addGap_3(18, 18, 18).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.aboveJButton).addComponent_1(self.updateJButton)).addContainerGap_2(175, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func aboveJButtonActionPerformed_1(evt):
    process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateJButtonActionPerformed_1(evt):
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func adjustFor16AboveJButtonActionPerformed_1(evt):
    updateFor16Above_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func adjustFor16BelowJButtonActionPerformed_1(evt):
    updateFor16Below_0()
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
            var imageUtil = ImageUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var percent = Integer.valueOf_1(jouter.jComboBox1.getSelectedItem_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var percentAsFloat = Float.parseFloat_1(jouter.floatPercentJTextField.getText_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var files = imageProcessorInput.getFiles_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var generatedBufferedImageArray = null
            if (J.d_intValue_0(percentAsFloat) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                generatedBufferedImageArray = imageUtil.createBufferedImage2_3(imageProcessorInput.getBufferedImageArray_0(), percentAsFloat, true)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_intValue_0(percent) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                generatedBufferedImageArray = imageUtil.createBufferedImageForResize_3(imageProcessorInput.getBufferedImageArray_0(), percent, true)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                var width = Integer.valueOf_1(jouter.jTextField1.getText_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                var height = Integer.valueOf_1(jouter.jTextField2.getText_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                generatedBufferedImageArray = imageUtil.createBufferedImage3_4(imageProcessorInput.getBufferedImageArray_0(), width, height, true)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var araster = generatedBufferedImageArray[0].getAlphaRaster_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (araster == null):
                System.out.println_1("No Alpha Channel In Result")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                System.out.println_1("Found Alpha Channel In Result")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var imagePersistanceUtil = ImagePersistanceUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < J.jlen(generatedBufferedImageArray)):
                    imagePersistanceUtil.saveWithBatik_2(FileWrapperUtil.wrapFile_1(files[index]), generatedBufferedImageArray[index])
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.jouter.getParent_0().repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends JThread:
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
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = J.jlen(imageProcessorInput.getBufferedImageArray_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImage = null
            if true:
                var index = 0
                while (index < size):
                    bufferedImage = bufferedImageArray[0]
                    jouter.jTextField1.setText_1(Integer.toString_1(bufferedImage.getWidth_0()))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    jouter.jTextField2.setText_1(Integer.toString_1(bufferedImage.getHeight_0()))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.jouter.getParent_0().repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends JThread:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = J.jlen(imageProcessorInput.getBufferedImageArray_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImage = null
            if true:
                var index = 0
                while (index < size):
                    bufferedImage = bufferedImageArray[0]
                    jouter.jTextField1.setText_1(Integer.toString_1(((bufferedImage.getWidth_0() / 16) * 16)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    jouter.jTextField2.setText_1(Integer.toString_1(((bufferedImage.getHeight_0() / 16) * 16)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.jouter.getParent_0().repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon4 extends JThread:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = J.jlen(imageProcessorInput.getBufferedImageArray_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var bufferedImage = null
            if true:
                var index = 0
                while (index < size):
                    bufferedImage = bufferedImageArray[0]
                    jouter.jTextField1.setText_1(Integer.toString_1((((((bufferedImage.getWidth_0() / 16)) + 1)) * 16)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    jouter.jTextField2.setText_1(Integer.toString_1((((((bufferedImage.getHeight_0() / 16)) + 1)) * 16)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.jouter.getParent_0().repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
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
        jouter.aboveJButtonActionPerformed_1(evt)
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
        jouter.updateJButtonActionPerformed_1(evt)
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
        jouter.adjustFor16AboveJButtonActionPerformed_1(evt)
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
        jouter.adjustFor16BelowJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

