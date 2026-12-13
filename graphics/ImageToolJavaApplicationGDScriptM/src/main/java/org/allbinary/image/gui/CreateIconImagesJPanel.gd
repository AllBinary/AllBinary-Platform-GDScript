# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name CreateIconImagesJPanel
extends JPanel

const jinterfaces_CreateIconImagesJPanel = " ImageProcessorInputCompositeInterface "
const jclassname_CreateIconImagesJPanel = "org.allbinary.image.gui.CreateIconImagesJPanel"
var logUtil = null
var commonStrings = null
var imageProcessorInput = null
var aboveJButton = null

func jfields_CreateIconImagesJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CreateIconImagesJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_CreateIconImagesJPanel()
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
    CreateIconImagesJPanel.JAnon1.jnew(self).jinit_JThread_0().jfields_JAnon1().start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageProcessorInput_0():
    return self.imageProcessorInput

func setImageProcessorInput_1(imageProcessorInput):
    self.imageProcessorInput = imageProcessorInput

func initComponents_0():
    self.aboveJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboveJButton.setText_1("Process")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboveJButton.addActionListener_1(CreateIconImagesJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.aboveJButton).addGap_3(0, 335, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.aboveJButton).addContainerGap_2(286, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func aboveJButtonActionPerformed_1(evt):
    process_0()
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
            var stringMaker = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var imageProcessorInput = self.jouter.getImageProcessorInput_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var files = imageProcessorInput.getFiles_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var iconWidthList = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var iconHeightList = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            iconWidthList.add_1(864)
            if JThrowable.any_pending and JThrowable.pending != null: break
            iconHeightList.add_1(864)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var ANDROID = "android-icon-"
            var IOS = "ios-icon-"
            var size = iconWidthList.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var width = 0
            var height = 0
            if true:
                var index2 = 0
                while (index2 < size):
                    width = J.d_intValue_0((iconWidthList.get_1(index2)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    height = J.d_intValue_0((iconHeightList.get_1(index2)))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var generatedBufferedImageArray = imageUtil.createBufferedImage3_4(imageProcessorInput.getBufferedImageArray_0(), width, height, true)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var imagePersistanceUtil = ImagePersistanceUtil.getInstance_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if true:
                        var index = 0
                        while (index < J.jlen(generatedBufferedImageArray)):
                            var filePath = files[index].getAbsolutePath_0()
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            var endIndex = J.s_lastIndexOf_1(filePath, 92)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            var path = J.s_substring_2(filePath, 0, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            stringMaker.delete_2(0, stringMaker.length_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            stringMaker.append_1(path).append_1(ANDROID).appendint_1(width).append_1(CanvasStrings.getInstance_0()._PNG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            var newFilePath = J.d_toString_0(stringMaker)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            imagePersistanceUtil.saveWithBatik_2(AbFile.createAbFile_1(newFilePath), generatedBufferedImageArray[index])
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            stringMaker.delete_2(0, stringMaker.length_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            stringMaker.append_1(path).append_1(IOS).appendint_1(width).append_1(CanvasStrings.getInstance_0()._PNG)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            newFilePath = J.d_toString_0(stringMaker)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            imagePersistanceUtil.saveWithBatik_2(AbFile.createAbFile_1(newFilePath), generatedBufferedImageArray[index])
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            index = J.jint(index + 1)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index2 = J.jint(index2 + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.jouter.getParent_0().repaint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(jouter.commonStrings.EXCEPTION, self, jouter.commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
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
        jouter.aboveJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

