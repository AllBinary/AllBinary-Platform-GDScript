# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud.basic
class_name ImageHealthGraphic
extends HealthGraphic

const jinterfaces_ImageHealthGraphic = " "
const jclassname_ImageHealthGraphic = "org.allbinary.game.layer.hud.basic.ImageHealthGraphic"
var image = null

func jfields_ImageHealthGraphic():
    return self

func jinit_ImageHealthGraphic_4(animationInterface, healthInterface, location, direction):
    super.jinit_HealthGraphic_4(animationInterface, healthInterface, location, direction)
    self.jfields_ImageHealthGraphic()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.image = J.jnewarray(self.healthInterface.getMaxHealth_0(), null)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageCacheFactory = ImageCacheFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var numOfHealth = 0
        while (numOfHealth <= self.max):
            self.image[numOfHealth] = imageCacheFactory.get_3(self, (((int(numOfHealth + (((int(1 * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            numOfHealth = J.jint(numOfHealth + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var numOfHealth = 0
        while (numOfHealth <= self.max):
            if true:
                var index = 0
                while (index < numOfHealth):
                    self.animationInterface.paint_3(self.image[numOfHealth].getGraphics_0(), (((int(numOfHealth * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            numOfHealth = J.jint(numOfHealth + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func paint_1(graphics):
    graphics.drawImage_4(self.image[self.max], self.x, self.y, Anchor.jget_TOP_LEFT())
    if JThrowable.any_pending and JThrowable.pending != null: return

