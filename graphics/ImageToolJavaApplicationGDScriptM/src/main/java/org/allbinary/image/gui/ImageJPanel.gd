# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ImageJPanel
extends JPanel

const jinterfaces_ImageJPanel = " "
const jclassname_ImageJPanel = "org.allbinary.image.gui.ImageJPanel"
var logUtil = null
var commonStrings = null
var canvasStrings = null
var isDrawn = false
var bufferedImage = null

func jfields_ImageJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.canvasStrings = CanvasStrings.getInstance_0()
    return self

func jinit_ImageJPanel_1(bufferedImage):
    super.jinit_JPanel_0()
    self.jfields_ImageJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.bufferedImage = bufferedImage
    setSize_2(self.bufferedImage.getWidth_1(null), self.bufferedImage.getHeight_1(null))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paint_1(graphics):
    if (not self.isDrawn):
        self.logUtil.putF_3(self.commonStrings.START, self, self.canvasStrings.PAINT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphics.drawImage_6(self.bufferedImage, 0, 0, self.bufferedImage.getWidth_1(null), self.bufferedImage.getHeight_1(null), null)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.isDrawn = true
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 400, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 300, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return

