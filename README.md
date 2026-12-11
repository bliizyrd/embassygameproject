# SunnyMoney 
##this is a 2d platformer game made for embassy hackclub program which includes a main menu screen with an initial transition from black, 2 buttons for start and quit, a label for the game's name. the next scene is a loading scene which contains 3 life icons, 5 initially dimmed coins, a scenic background and a timer. the loading screen proceeds to level 1 which is a platformer game scene with 2 collectible coins and a timer for the coins to be collected in. it also contains a cool feature which makes it so that collected coins do not appear again if the player dies. next scene is level 2 of the platformer game containing multiple platforms(moving and static), contains 3 remaining coins and a coin checkpoint system which urges players to continue onto a certain platform to unlock that coin.
last but not least, the loser and winner screens with their own unique backgrounds/textures. all textures were drawn by me. 
## screenshots
! [SunnyMoney Gameplay.](embassyimage1.png)

! [SunnyMoney Gameplay2.](embassyimage2.png)

! [SunnyMoney Gameplay3.](embassyimage3.png)

! [SunnyMoney Gameplay4.](embassyimage4.png)

! [SunnyMoney Gameplay5.](embassyimage5.png)

## Play the game
[Play SunnMoney on itch.io](https://bliizyrd.itch.io/sunnymoney)

## How to run the project in godot
### Requirements
: Godot Engine [my version: 4.7.2.stable.official]
### Instructions
1. download the zip file from this repository
2. extract the zip file
3. open godot
4. click import in the project manager
5. locate and select the 'project.godot' file.
6. open the imported project
7. press F5 to launch the game

### Technologies used
godot engine - for game building and assembling
gdscript - for gameplay logic and other abilities
krita - for creation of textures and background images

### Or you can run it via browser:
[Play SunnMoney](https://bliizyrd.itch.io/sunnymoney) 

## Game controls
move: WASD
jump: space

# Development
## Achievements : all textures were hand-made by me in krita which took me a while and I am proud of my creations. another thing I'm happy about is the coin system,
## I've made it so that whenever a player picks up a coin during a run and die afterwards while on the same level, that particular coin will not reappear when the player respawns
## and the player will have one coin plus in the loading screen. another feat is the coin checkpoint system in level 2 where initially the coins except the first one are dimmed to indicate
## that we cannot get them yet but as soon as the player jumps atop a particular platform, the checkpoint activates and the coin becomes visible therefore enabling the player to get that coin.
## lastly I've put a reset_run logic inside global script which initiates everytime the player plays again, resetting lives and coins to default.
# Challenges
## as apparent, textures took me a while to draw because I wanted them to look perfect to me but I did not succeed as I had wanted to, however I am still happy with my creations.
## another challenge I faced was when making the coin checkpoint and coin disappear scripts because Im not particularly good at coding in which case I had to take help from AI to debug some
## frustrating errors.

# AI DISCLOSURE: USAGE OF AI IN DEBUGGING AT SOME POINTS

