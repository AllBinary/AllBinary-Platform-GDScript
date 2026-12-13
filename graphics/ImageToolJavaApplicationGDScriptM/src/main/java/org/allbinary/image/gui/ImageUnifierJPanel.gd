# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ImageUnifierJPanel
extends JPanel

const jinterfaces_ImageUnifierJPanel = " ImageProcessorInputCompositeInterface "
const jclassname_ImageUnifierJPanel = "org.allbinary.image.gui.ImageUnifierJPanel"
var logUtil = null
var commonStrings = null
var imageStrings = null
var imagesRatioUtil = null
var imageProcessorInput = null
var icon = null
var imageUnifierProperties = null
var result = null
var isImageFillIn = true
var avgRatioJTextField = null
var cellHeightJTextField = null
var cellRatioJTextField = null
var cellWidthJTextField = null
var columnsJTextField = null
var downJButton = null
var fudgeItJButton = null
var imageJList = null
var jButton1 = null
var jButton2 = null
var jButtonOrder = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jLabel4 = null
var jLabel5 = null
var jLabel6 = null
var jPanel1 = null
var jScrollPane1 = null
var jScrollPane2 = null
var rowsJTextField = null
var upJButton = null

func jfields_ImageUnifierJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.imageStrings = ImageStrings.getInstance_0()
    self.imagesRatioUtil = ImagesRatioUtil.getInstance_0()
    return self

func jinit_ImageUnifierJPanel_1(imageProcessorInput):
    super.jinit_JPanel_0()
    self.jfields_ImageUnifierJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setImageProcessorInput_1(imageProcessorInput)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    while true:
        var imageProcessorInput = getImageProcessorInput_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.icon = J.jnewarray(J.jlen(bufferedImageArray), null)
        var defaultListModel = DefaultListModel.new().jinit_DefaultListModel_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(bufferedImageArray)):
                var width = bufferedImageArray[index].getWidth_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var height = bufferedImageArray[index].getHeight_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var newWidth = 52
                var oldRatio = (float(width) / height)
                var newHeight = J.jd2i(((float(float(newWidth)) / oldRatio)))
                var iconBufferedImage = ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[index], newWidth, newHeight, true)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.icon[index] = ImageIconUnique.new().jinit_ImageIconUnique_2(iconBufferedImage, index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                defaultListModel.addElement_1(self.icon[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.imageJList.setModel_1(defaultListModel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateOnPropertiesChange_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImage_0():
    while true:
        var bufferedImageArray = getImageProcessorInput_0().getBufferedImageArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tempBufferedImageArray = J.jnewarray(J.jlen(bufferedImageArray), null)
        if true:
            var index = 0
            while (index < J.jlen(bufferedImageArray)):
                var indexedImageIcon = self.imageJList.getModel_0().getElementAt_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var bufferedImage = ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[indexedImageIcon.getId_0()], self.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), self.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false)
                if JThrowable.any_pending and JThrowable.pending != null: break
                tempBufferedImageArray[index] = bufferedImage
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalImages = (self.imageUnifierProperties.getRows_0() * self.imageUnifierProperties.getColumns_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var averageRatio = self.imagesRatioUtil.getAverage_2(tempBufferedImageArray, totalImages)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var averageRatioString = J.d_toString_0(float(averageRatio))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_length_0(averageRatioString) > 4):
            averageRatioString = J.s_substring_2(averageRatioString, 0, 4)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.avgRatioJTextField.setText_1(averageRatioString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fudgeItJButton.setEnabled_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not self.imagesRatioUtil.isEqual_2(tempBufferedImageArray, totalImages)):
            if self.isImageFillIn:
                self.fudgeItJButton.setEnabled_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateImage_1(tempBufferedImageArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "updateImage", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImageWithFudgedImages_0():
    while true:
        var bufferedImageArray = getImageProcessorInput_0().getBufferedImageArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tempBufferedImageArray = J.jnewarray(J.jlen(bufferedImageArray), null)
        if true:
            var index = 0
            while (index < J.jlen(bufferedImageArray)):
                var indexedImageIcon = self.imageJList.getModel_0().getElementAt_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var bufferedImage = ImageUtil.getInstance_0().createBufferedImage_4(bufferedImageArray[indexedImageIcon.getId_0()], self.imageUnifierProperties.getImageUnifierCell_0().getWidth_0(), self.imageUnifierProperties.getImageUnifierCell_0().getHeight_0(), false)
                if JThrowable.any_pending and JThrowable.pending != null: break
                tempBufferedImageArray[index] = bufferedImage
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var totalImages = (self.imageUnifierProperties.getRows_0() * self.imageUnifierProperties.getColumns_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var averageRatio = self.imagesRatioUtil.getAverage_2(tempBufferedImageArray, totalImages)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fudgedBufferedImageArray = self.imagesRatioUtil.fudge_3(tempBufferedImageArray, totalImages, averageRatio)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateImage_1(fudgedBufferedImageArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "updateImageWithFudgedImages", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImage_1(tempBufferedImageArray):
    self.result = ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, self.imageUnifierProperties)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var image = ImageIcon.new().jinit_ImageIcon_1(self.result)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var label = JLabel.new().jinit_JLabel_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane2.getViewport_0().add_1(label)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateUI_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateOnPropertiesChange_0():
    if ((((J.d_length_0(self.rowsJTextField.getText_0()) > 0) and (J.d_length_0(self.columnsJTextField.getText_0()) > 0)) and (J.d_length_0(self.cellWidthJTextField.getText_0()) > 0)) and (J.d_length_0(self.cellHeightJTextField.getText_0()) > 0)):
        self.imageUnifierProperties = ImageUnifierProperties.new().jinit_ImageUnifierProperties_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageUnifierProperties.setRows_1(self.rowsJTextField.getText_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageUnifierProperties.setColumns_1(self.columnsJTextField.getText_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var imageUnifierCell = ImageUnifierCell.new().jinit_ImageUnifierCell_2(self.cellWidthJTextField.getText_0(), self.cellHeightJTextField.getText_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var cellRatio = ((float(float(imageUnifierCell.getWidth_0())) / imageUnifierCell.getHeight_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var cellRatioString = J.d_toString_0(float(cellRatio))
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (J.s_length_0(cellRatioString) > 4):
            cellRatioString = J.s_substring_2(cellRatioString, 0, 4)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.cellRatioJTextField.setText_1(cellRatioString)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    var commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane2 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fudgeItJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.columnsJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rowsJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellWidthJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellHeightJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellRatioJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgRatioJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButtonOrder = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(500, 375))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPreferredSize_1(Dimension.new().jinit_Dimension_2(0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.imageJList.setMinimumSize_1(Dimension.new().jinit_Dimension_2(50, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1.setViewportView_1(self.imageJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.setText_1("Save")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.addActionListener_1(ImageUnifierJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton.setText_1("Up")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upJButton.addActionListener_1(ImageUnifierJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton.setText_1("Down")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downJButton.addActionListener_1(ImageUnifierJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fudgeItJButton.setText_1("Fudge It!")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fudgeItJButton.addActionListener_1(ImageUnifierJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Columns:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.columnsJTextField.setText_1(commonPhoneStrings.TWO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.columnsJTextField.addActionListener_1(ImageUnifierJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.columnsJTextField.addPropertyChangeListener_1(ImageUnifierJPanel.JAnon6.jnew(self).jinit_PropertyChangeListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.columnsJTextField.addKeyListener_1(ImageUnifierJPanel.JAnon7.jnew(self).jinit_KeyAdapter_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Rows:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rowsJTextField.setText_1(commonPhoneStrings.TWO)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rowsJTextField.addActionListener_1(ImageUnifierJPanel.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Cell Width:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellWidthJTextField.setText_1("200")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellWidthJTextField.addActionListener_1(ImageUnifierJPanel.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4.setText_1("Cell Height:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellHeightJTextField.setText_1("150")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellHeightJTextField.addActionListener_1(ImageUnifierJPanel.JAnon10.jnew(self).jinit_ActionListener_0().jfields_JAnon10())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5.setText_1("Cell Ratio:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.cellRatioJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6.setText_1("Avg Image Ratio:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgRatioJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2.setText_1(self.commonStrings.UPDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2.addActionListener_1(ImageUnifierJPanel.JAnon11.jnew(self).jinit_ActionListener_0().jfields_JAnon11())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButtonOrder.setText_1("Order")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButtonOrder.addActionListener_1(ImageUnifierJPanel.JAnon12.jnew(self).jinit_ActionListener_0().jfields_JAnon12())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_4(self.jButton1, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_4(self.upJButton, GroupLayout.PREFERRED_SIZE, 71, GroupLayout.PREFERRED_SIZE).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 10, Short.MAX_VALUE).addComponent_4(self.downJButton, GroupLayout.PREFERRED_SIZE, 70, GroupLayout.PREFERRED_SIZE)).addComponent_5(self.fudgeItJButton, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup_2(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup_0().addComponent_1(self.jLabel3).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 99, GroupLayout.PREFERRED_SIZE)).addGroup_2(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup_0().addComponent_1(self.jLabel4).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 96, GroupLayout.PREFERRED_SIZE)).addComponent_5(self.avgRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.jLabel6, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.cellRatioJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.jLabel5, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.cellHeightJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.cellWidthJTextField, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addComponent_5(self.jButton2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE).addGroup_2(GroupLayout.Alignment.LEADING, jPanel1Layout.createSequentialGroup_0().addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel2).addComponent_1(self.jLabel1)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.rowsJTextField, GroupLayout.DEFAULT_SIZE, 103, Short.MAX_VALUE).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_4(self.columnsJTextField, GroupLayout.DEFAULT_SIZE, 102, Short.MAX_VALUE).addGap_3(1, 1, 1)))).addComponent_4(self.jButtonOrder, GroupLayout.DEFAULT_SIZE, 151, Short.MAX_VALUE)).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.jButton1).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.upJButton).addComponent_1(self.downJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jButtonOrder).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.fudgeItJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel2).addComponent_4(self.columnsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_4(self.rowsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel3).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.cellWidthJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel4).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.cellHeightJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jButton2).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel5).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_4(self.cellRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap_3(7, 7, 7).addComponent_1(self.jLabel6).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.avgRatioJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap_3(66, 66, 66)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 84, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jScrollPane2, GroupLayout.DEFAULT_SIZE, 527, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.TRAILING).addComponent_5(self.jPanel1, GroupLayout.Alignment.LEADING, 0, 445, Short.MAX_VALUE).addComponent_5(self.jScrollPane2, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE).addComponent_5(self.jScrollPane1, GroupLayout.Alignment.LEADING, GroupLayout.DEFAULT_SIZE, 445, Short.MAX_VALUE)).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton2ActionPerformed_1(evt):
    updateOnPropertiesChange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func columnsJTextFieldKeyPressed_1(evt):
    pass

func columnsJTextFieldKeyTyped_1(evt):
    pass

func columnsJTextFieldPropertyChange_1(evt):
    pass

func fudgeItJButtonActionPerformed_1(evt):
    updateImageWithFudgedImages_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func cellHeightJTextFieldActionPerformed_1(evt):
    updateOnPropertiesChange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func cellWidthJTextFieldActionPerformed_1(evt):
    updateOnPropertiesChange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func columnsJTextFieldActionPerformed_1(evt):
    updateOnPropertiesChange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func rowsJTextFieldActionPerformed_1(evt):
    updateOnPropertiesChange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton1ActionPerformed_1(evt):
    while true:
        var fileArray = self.imageProcessorInput.getFiles_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = fileArray[0]
        var filePath = file.getAbsolutePath_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var extensionIndex = J.s_indexOf_1(filePath, self.imageStrings.PNG_EXTENSION)
        if JThrowable.any_pending and JThrowable.pending != null: break
        filePath = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(J.s_substring_2(filePath, 0, extensionIndex)).append_1(CommonSeps.getInstance_0().UNDERSCORE).appendint_1(self.imageUnifierProperties.getColumns_0()).append_1("_By_").appendint_1(self.imageUnifierProperties.getRows_0()).append_1("_Unified").append_1(self.imageStrings.PNG_EXTENSION))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs("New File Path: ") + J.jstrs(filePath)), self, StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outputFile = File.new().jinit_File_1(filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImagePersistanceUtil.getInstance_0().saveWithBatik_2(FileWrapperUtil.wrapFile_1(outputFile), self.result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "jButton1ActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func downJButtonActionPerformed_1(evt):
    var index = self.imageJList.getSelectedIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var defaultListModel = self.imageJList.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((index >= 0) and ((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < defaultListModel.size_0())):
        var indexedImageIcon = defaultListModel.remove_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        defaultListModel.insertElementAt_2(indexedImageIcon, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageJList.setSelectedIndex_1((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func upJButtonActionPerformed_1(evt):
    var index = self.imageJList.getSelectedIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index > 0):
        var defaultListModel = self.imageJList.getModel_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var indexedImageIcon = defaultListModel.remove_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        defaultListModel.insertElementAt_2(indexedImageIcon, (((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.imageJList.setSelectedIndex_1((((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButtonOrderActionPerformed_1(evt):
    var defaultListModel = self.imageJList.getModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = defaultListModel.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var last = (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = last
        while (index >= 0):
            var indexedImageIcon = defaultListModel.remove_1(last)
            if JThrowable.any_pending and JThrowable.pending != null: return
            defaultListModel.insertElementAt_2(indexedImageIcon, (((int(last - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        self.imageJList.setSelectedIndex_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateImage_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getImageProcessorInput_0():
    return self.imageProcessorInput

func setImageProcessorInput_1(imageProcessorInput):
    self.imageProcessorInput = imageProcessorInput
    init_0()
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
        jouter.upJButtonActionPerformed_1(evt)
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
        jouter.downJButtonActionPerformed_1(evt)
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
        jouter.fudgeItJButtonActionPerformed_1(evt)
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
        jouter.columnsJTextFieldActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends PropertyChangeListener:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func propertyChange_1(evt):
        jouter.columnsJTextFieldPropertyChange_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon7 extends KeyAdapter:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        return self
    
    func keyPressed_1(evt):
        jouter.columnsJTextFieldKeyPressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func keyTyped_1(evt):
        jouter.columnsJTextFieldKeyTyped_1(evt)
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
        jouter.rowsJTextFieldActionPerformed_1(evt)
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
        jouter.cellWidthJTextFieldActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon10 extends ActionListener:
    const jinterfaces_JAnon10 = " "
    const jclassname_JAnon10 = "JAnon10"
    var jouter = null
    static func jnew(o):
        var r = JAnon10.new()
        r.jouter = o
        return r
    func jfields_JAnon10():
        return self
    
    func actionPerformed_1(evt):
        jouter.cellHeightJTextFieldActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon11 extends ActionListener:
    const jinterfaces_JAnon11 = " "
    const jclassname_JAnon11 = "JAnon11"
    var jouter = null
    static func jnew(o):
        var r = JAnon11.new()
        r.jouter = o
        return r
    func jfields_JAnon11():
        return self
    
    func actionPerformed_1(evt):
        jouter.jButton2ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon12 extends ActionListener:
    const jinterfaces_JAnon12 = " "
    const jclassname_JAnon12 = "JAnon12"
    var jouter = null
    static func jnew(o):
        var r = JAnon12.new()
        r.jouter = o
        return r
    func jfields_JAnon12():
        return self
    
    func actionPerformed_1(evt):
        jouter.jButtonOrderActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

