![Boss's HudBar](https://codeberg.org/pixelzone/boss_s_hudbar/raw/branch/main/bossshudbar.jpg)

#### The purpose of this simple mod is to add a life bar to bosses from some mods, making PVE battles more interesting!!
#### Attention: this mod only works with mobs that use the "Mobs redo" api...

 - BY : DuckGo / [PixelZone](https://codeberg.org/pixelzone)
 - LICENSE : MIT
 - TEXTURE : CC BY-SA 4.0 
 - depends = 
 - optional_depends = nssm,forgotten_monsters,ethereal_bosses,livingnether,lottmobs,dmobs

---


###### If you want to add a boss to the boss list, you can use the function.

	boss_s_hudbar.add_boss(boss_id, boss_tag, hudbar_size,hudbar_texture)

	boss_id (The boss id, example: "nssm:giant_sandworm")
	boss_tag (Boss name above the bar)
	hudbar_size (The width represents the boss's health; if there's a maximum and minimum value, set it to the maximum)
	hudbar_texture (The texture of the bar, in the textures folder, has several colors; do not add .png at the end.)

    

##### Example:
	boss_s_hudbar.add_boss("nssm:giant_sandworm", "Giant Sandworm Boss", 330, "boss_bar_brown")



---

##### This mod is simple and not perfect, but it can be fun, never forget that!




###### Have fun! ..

