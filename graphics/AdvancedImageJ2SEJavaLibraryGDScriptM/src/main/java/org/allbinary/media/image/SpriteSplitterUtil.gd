# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name SpriteSplitterUtil
extends JObject

const jinterfaces_SpriteSplitterUtil = " "
const jclassname_SpriteSplitterUtil = "org.allbinary.media.image.SpriteSplitterUtil"
var logUtil = null
var commonSeps = null
var commonStrings = null
var ANIMATIONS_LABELS = null
var DIRECTIONAL_ANIMATIONS = "Directional DLRU"
var HORIZONTAL_ANIMATIONS = "Horizontal Animations"
var HORIZONTAL_SPRITE = "Horizontal A=R=Y F=C=X"
var ROW_NAME = null
var _ROW = "_row"
static var instance = null
static func jget_instance():
    jclinit_SpriteSplitterUtil()
    return instance
static func jset_instance(value):
    jclinit_SpriteSplitterUtil()
    instance = value
    return value

static var jclinitstate_SpriteSplitterUtil = false
static func jclinit_SpriteSplitterUtil():
    if jclinitstate_SpriteSplitterUtil:
        return
    jclinitstate_SpriteSplitterUtil = true
    instance = SpriteSplitterUtil.new().jinit_SpriteSplitterUtil_0()

func jfields_SpriteSplitterUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.ANIMATIONS_LABELS = ["Row Total:", "Column Total:", "Column Total:", "Row Total:", "Column Total:", "Row Total:"]
    self.ROW_NAME = ["idle", "walk", "attack", "defeat"]
    return self

func jinit_SpriteSplitterUtil_0():
    jclinit_SpriteSplitterUtil()
    super.jinit_JObject_0()
    self.jfields_SpriteSplitterUtil()
    return self

static func getInstance_0():
    jclinit_SpriteSplitterUtil()
    return SpriteSplitterUtil.instance

func process_9(imageProcessorInput, totalFrames, totalAnimations, widthReduction, heightReduction, increaseWidth, increaseHeight, spriteType, visitor):
    var bufferedImage = null
    var generatedBufferedImageArray = null
    var bufferedImageArray = imageProcessorInput.getBufferedImageArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageArray)):
            bufferedImage = bufferedImageArray[index]
            self.logUtil.putF_3(spriteType, self, self.commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(spriteType, self.HORIZONTAL_SPRITE):
                var cellHeight = (bufferedImage.getHeight_0() / totalAnimations)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var cellWidth = (bufferedImage.getWidth_0() / totalFrames)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var columns = totalFrames
                var rows = totalAnimations
                generatedBufferedImageArray = J.jnewarray2(rows, columns, null)
                self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Processing Individual Cells columns: ") + J.jstr(columns))) + J.jstrs(" rows: "))) + J.jstr(rows)), self, self.commonStrings.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Processing Individual Cells cellHeight: ") + J.jstr(cellHeight))) + J.jstrs(" cellWidth: "))) + J.jstr(cellWidth)), self, self.commonStrings.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var imageUtil = ImageUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                var nameEnding = null
                var x = 0
                var y = 0
                if true:
                    var index2 = 0
                    while (index2 < rows):
                        y = (((int(cellHeight * index2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if true:
                            var index3 = 0
                            while (index3 < columns):
                                x = (((int(cellWidth * index3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage_4((((int(x + widthReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + heightReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellWidth - ((((int(widthReduction * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellHeight - ((((int(heightReduction * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                if ((increaseWidth != 0) or (increaseHeight != 0)):
                                    generatedBufferedImageArray[index2][index3] = imageUtil.createBufferedImageAllowTranslate_5(generatedBufferedImageArray[index2][index3], (((int(cellWidth + increaseWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellHeight + increaseHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false, true)
                                    if JThrowable.any_pending and JThrowable.pending != null: return
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                nameEnding = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendint_1(index2).append_1(self.commonSeps.UNDERSCORE).appendint_1(index3))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                visitor.visit_3(generatedBufferedImageArray[index2][index3], nameEnding, index)
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                index3 = J.jint(index3 + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3("Processing Rows from Cells", self, self.commonStrings.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var imageUnifierProperties = ImageUnifierProperties.new().jinit_ImageUnifierProperties_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setRows_1(Integer.valueOf_1(1))
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setColumns_1(Integer.valueOf_1(columns))
                if JThrowable.any_pending and JThrowable.pending != null: return
                var imageUnifierCell = ImageUnifierCell.new().jinit_ImageUnifierCell_2(Integer.valueOf_1((((int(cellWidth - ((((int(2 * widthReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), Integer.valueOf_1((((int(cellHeight - ((((int(2 * heightReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if true:
                    var index2 = 0
                    while (index2 < rows):
                        y = (((int(cellHeight * index2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var tempBufferedImageArray = J.jnewarray(columns, null)
                        if true:
                            var index3 = 0
                            while (index3 < columns):
                                tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                                nameEnding = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().appendint_1(index2).append_1(self.commonSeps.UNDERSCORE).appendint_1(1).append_1(self._ROW))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                index3 = J.jint(index3 + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        var generatedBufferedImage = ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, imageUnifierProperties)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        visitor.visit_3(generatedBufferedImage, nameEnding, index)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif J.jsame(spriteType, self.HORIZONTAL_ANIMATIONS):
                pass
            elif J.jsame(spriteType, self.DIRECTIONAL_ANIMATIONS):
                var totalFrames2 = 4
                var cellHeight = (bufferedImage.getHeight_0() / totalFrames2)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var cellWidth = (bufferedImage.getWidth_0() / totalAnimations)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var columns = totalAnimations
                var rows = totalFrames2
                generatedBufferedImageArray = J.jnewarray2(rows, columns, null)
                self.logUtil.putF_3("Processing Individual Cells for each Direction", self, self.commonStrings.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var nameEnding = null
                var x = 0
                var y = 0
                if true:
                    var index2 = 0
                    while (index2 < rows):
                        y = (((int(cellHeight * index2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        if true:
                            var index3 = 0
                            while (index3 < columns):
                                x = (((int(cellWidth * index3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                                generatedBufferedImageArray[index2][index3] = bufferedImage.getSubimage_4((((int(x + widthReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + heightReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellWidth - ((((int(widthReduction * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellHeight - ((((int(heightReduction * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                if ((increaseWidth != 0) or (increaseHeight != 0)):
                                    generatedBufferedImageArray[index2][index3] = ImageUtil.getInstance_0().createBufferedImageAllowTranslate_5(generatedBufferedImageArray[index2][index3], (((int(cellWidth + increaseWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellHeight + increaseHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), false, true)
                                    if JThrowable.any_pending and JThrowable.pending != null: return
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                nameEnding = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.DIRECTION_NAME[index2]).append_1(self.commonSeps.UNDERSCORE).appendint_1(index3))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                visitor.visit_3(generatedBufferedImageArray[index2][index3], nameEnding, index)
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                index3 = J.jint(index3 + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var imageUnifierProperties = ImageUnifierProperties.new().jinit_ImageUnifierProperties_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setRows_1(Integer.valueOf_1(1))
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setColumns_1(Integer.valueOf_1(columns))
                if JThrowable.any_pending and JThrowable.pending != null: return
                var imageUnifierCell = ImageUnifierCell.new().jinit_ImageUnifierCell_2((Integer.valueOf_1((((int(cellWidth - ((((int(2 * widthReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + increaseWidth), Integer.valueOf_1((((int((((int(cellHeight - ((((int(2 * heightReduction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + increaseHeight) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
                if JThrowable.any_pending and JThrowable.pending != null: return
                imageUnifierProperties.setImageUnifierCell_1(imageUnifierCell)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.logUtil.putF_3("Processing Rows from Cells for each Direction", self, self.commonStrings.RUN)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if true:
                    var index2 = 0
                    while (index2 < rows):
                        y = (((int(cellHeight * index2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        var tempBufferedImageArray = J.jnewarray(columns, null)
                        if true:
                            var index3 = 0
                            while (index3 < columns):
                                tempBufferedImageArray[index3] = generatedBufferedImageArray[index2][index3]
                                nameEnding = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.DIRECTION_NAME[index2]).append_1(self.commonSeps.UNDERSCORE).appendint_1(1).append_1(self._ROW))
                                if JThrowable.any_pending and JThrowable.pending != null: return
                                index3 = J.jint(index3 + 1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        var generatedBufferedImage = ImageUnifierUtil.getInstance_0().getImage_2(tempBufferedImageArray, imageUnifierProperties)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        visitor.visit_3(generatedBufferedImage, nameEnding, index)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 + 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

