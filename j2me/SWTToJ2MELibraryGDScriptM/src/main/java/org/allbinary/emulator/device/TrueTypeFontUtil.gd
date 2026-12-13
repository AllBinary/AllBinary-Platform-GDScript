# Generated Code Do Not Modify
# package org.allbinary.emulator.device
class_name TrueTypeFontUtil
extends TrueTypeFontUtilBase

const jinterfaces_TrueTypeFontUtil = " "
const jclassname_TrueTypeFontUtil = "org.allbinary.emulator.device.TrueTypeFontUtil"
var preResourceImageUtil = null
var widthFloatArray = null
var fontImage = null
var widthScale = 0.0
static var instance = null
static func jget_instance():
    jclinit_TrueTypeFontUtil()
    return instance
static func jset_instance(value):
    jclinit_TrueTypeFontUtil()
    instance = value
    return value

static var jclinitstate_TrueTypeFontUtil = false
static func jclinit_TrueTypeFontUtil():
    if jclinitstate_TrueTypeFontUtil:
        return
    jclinitstate_TrueTypeFontUtil = true
    instance = TrueTypeFontUtil.new().jinit_TrueTypeFontUtil_0()

func jfields_TrueTypeFontUtil():
    self.preResourceImageUtil = PreResourceImageUtil.getInstance_0()
    self.fontImage = OpenGLESImage.jget_NULL_OPENGL_IMAGE()
    return self

static func getInstance_0():
    jclinit_TrueTypeFontUtil()
    return TrueTypeFontUtil.instance

func jinit_TrueTypeFontUtil_0():
    jclinit_TrueTypeFontUtil()
    super.jinit_TrueTypeFontUtilBase_1(2)
    self.jfields_TrueTypeFontUtil()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if AvianUtil.isAvian_0():
        self.widthFloatArray = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]
    else:
        self.widthFloatArray = [1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.widthScale = (1.2 if ((self.scale == 2)) else 1.0)
    return self

func getFontBitmapGL_4(gl, filename, cellSize, basicColor):
    while true:
        if J.jsame(self.fontImage, OpenGLESImage.jget_NULL_OPENGL_IMAGE()):
            var canvasStrings = CanvasStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var openGLCapabilities = OpenGLCapabilities.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (openGLCapabilities.isTextureSizeValid_1(1024) and (self.scale == 2)):
                var FONT_ATLAS_1024 = "/font_1024.png"
                var image = JImage.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(FONT_ATLAS_1024))
                if JThrowable.any_pending and JThrowable.pending != null: break
                image.setName_1(canvasStrings.FONT_ATLAS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.fontImage = self.preResourceImageUtil.encapsulate_1(image)
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif openGLCapabilities.isTextureSizeValid_1(512):
                var FONT_ATLAS_512 = "/font_512.png"
                var image = JImage.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(FONT_ATLAS_512))
                if JThrowable.any_pending and JThrowable.pending != null: break
                image.setName_1(canvasStrings.FONT_ATLAS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.fontImage = self.preResourceImageUtil.encapsulate_1(image)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                var FONT_ATLAS_512 = "/font_512.png"
                var image = JImage.createImageFromInputStream_1(ResourceUtil.getInstance_0().getResourceAsStream_1(FONT_ATLAS_512))
                if JThrowable.any_pending and JThrowable.pending != null: break
                image.setName_1(canvasStrings.FONT_ATLAS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.fontImage = self.preResourceImageUtil.encapsulate_1(image)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            return self.fontImage
        else:
            return self.fontImage
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        PreLogUtil.putOE_4(commonStrings.EXCEPTION, self, commonStrings.EXCEPTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func saveFontAtlasAsFile_0():
    var image = getFontBitmap_3(null, self.cellSize, BasicColorFactory.getInstance_0().WHITE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageLoader = EclipseImageLoader.new().jinit_EclipseImageLoader_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = image.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = image.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pixels = J.jnewarray((((int(width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
    image.getRGB_7(pixels, 0, width, 0, 0, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageData = EclipseImageData.new().jinit_EclipseImageData_4(width, height, 32, EclipsePaletteData.new().jinit_EclipsePaletteData_3(0xFF0000, 0xFF00, 0xFF))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < J.jlen(pixels)):
            pixels[index] = (pixels[index] & 0xFFFFFF)
            index = J.jint(index + 1)
    if true:
        var row = 0
        while (row < height):
            imageData.setPixels_5_int_int_int_intArr_int(0, row, width, pixels, (((int(row * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            row = J.jint(row + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    imageData.transparentPixel = imageData.getPixel_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    imageLoader.data = [imageData]
    imageLoader.save_2_String_int((J.jstrs(CommonSeps.getInstance_0().PERIOD) + J.jstrs(CanvasStrings.getInstance_0().FONT_ATLAS)), EclipseSWT.jget_IMAGE_PNG())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFontBitmap_3(filename, cellSize, basicColor):
    var cellsPerRow2 = (self.CELLS_PER_ROW * 2)
    var cellsPerRow3 = (self.CELLS_PER_ROW * 3)
    var cellsPerRow4 = (self.CELLS_PER_ROW * 4)
    var cellsPerRow5 = (self.CELLS_PER_ROW * 5)
    var cellsPerRow6 = (self.CELLS_PER_ROW * 6)
    var cellsPerRow7 = (self.CELLS_PER_ROW * 7)
    var image = JImage.createImageWH_2(self.textureSize, self.textureSize)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var graphics = image.getGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    graphics.setColor_1(basicColor.intValue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var biggestHeight = 0
    var bounds = Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(0, 0), cellSize, cellSize)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var x = 0
    var y = 0
    if true:
        var index = 0
        while (index < self.size):
            self.characterArray[0] = J.d_charAt_1(self.pattern, index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self._characterWidth[index] = bounds.getMaxX_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((((int(bounds.getMaxY_0() - bounds.getPoint_0().getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > biggestHeight):
                biggestHeight = (((int(bounds.getMaxY_0() - bounds.getPoint_0().getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            x = ((J.jfrem(index, self.CELLS_PER_ROW)) * cellSize)
            x = (((int(x + ((cellSize >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            x = (((int(x - ((self._characterWidth[index] >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = (((int(-((cellSize >> (1 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= self.CELLS_PER_ROW):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow2):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow3):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow4):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow5):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow6):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if (index >= cellsPerRow7):
                y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = (((int(y + cellSize) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            y = (((int(y - ((cellSize >> (2 & 31)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            graphics.drawChar_4(self.characterArray[0], x, y, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return image

func getFontWidths_2(filename, fontSize):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < self.size):
            self.characterArray[0] = J.d_charAt_1(self.pattern, index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (self.characterArray[0] == 32):
                self._characterWidth[index] = (J.jdiv(fontSize, 4))
            else:
                var shortPatternIndex = J.d_indexOf_1(self.shortPattern, self.characterArray[0])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var w = (((int(J.jd2i((J.jtofloat(self.widthFloatArray[shortPatternIndex] / 75.0))) + 19) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                self._characterWidth[index] = w
                if ((self.characterArray[0] == 46) or (self.characterArray[0] == 49)):
                    self._characterWidth[index] = (self._characterWidth[index] + 4)
                if ((self.characterArray[0] >= 97) and (self.characterArray[0] < 107)):
                    self._characterWidth[index] = (self._characterWidth[index] - 2)
                if ((self.characterArray[0] >= 107) and (self.characterArray[0] < 118)):
                    self._characterWidth[index] = (self._characterWidth[index] - 4)
                if ((self.characterArray[0] >= 118) and (self.characterArray[0] < 122)):
                    self._characterWidth[index] = (self._characterWidth[index] - 8)
                if (self.characterArray[0] == 68):
                    self._characterWidth[index] = (self._characterWidth[index] - 4)
                if ((self.characterArray[0] >= 65) and (self.characterArray[0] <= 90)):
                    self._characterWidth[index] = (self._characterWidth[index] - 2)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self._characterWidth[index] = J.jd2i(((self._characterWidth[index] * self.widthScale)))
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self._characterWidth

