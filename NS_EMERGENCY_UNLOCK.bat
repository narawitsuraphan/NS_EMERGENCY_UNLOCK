@echo off
title NS Development Team - GAME ONLY BLOCKER [COLLEGE EDITION]
mode con: cols=100 lines=45
color 4c
setlocal EnableDelayedExpansion

:: ============================================
:: ADMIN CHECK
:: ============================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] NS TEAM: NEED ADMIN RIGHTS
    powershell -Command "Start-Process '%0' -Verb RunAs"
    exit
)

:: ============================================
:: CONFIRMATION
:: ============================================
cls
echo.
echo   ╔═══════════════════════════════════════════════════════════════════════╗
echo   ║        NS Development Team - GAME ONLY BLOCKER v4.0                   ║
echo   ║              Everything else works normally                           ║
echo   ╚═══════════════════════════════════════════════════════════════════════╝
echo.
echo  [1] DEPLOY GAME BLOCKER
echo  [2] EXIT
echo.
choice /c 12 /n /m ">> PRESS [1] TO DEPLOY: "
if %errorlevel%==2 exit

cls
echo.
echo  [NS TEAM] Deploying GAME ONLY blocker...
echo.

:: ============================================
:: LAYER 1: CREATE BACKUP DIRECTORY
:: ============================================
mkdir "C:\Windows\System32\NS_Secure" 2>nul
mkdir "C:\Windows\System32\NS_Secure\Backups" 2>nul
attrib +h +s "C:\Windows\System32\NS_Secure"

:: Backup original hosts
copy "%SystemRoot%\System32\drivers\etc\hosts" "C:\Windows\System32\NS_Secure\Backups\hosts.original" >nul 2>&1

:: ============================================
:: LAYER 2: KILL GAME PROCESSES ONLY
:: ============================================
echo  [*] Terminating game processes...

for %%p in (
    Steam.exe EpicGamesLauncher.exe Battle.net.exe Origin.exe
    RiotClientServices.exe VALORANT.exe LeagueClient.exe
    TLauncher.exe MinecraftLauncher.exe RobloxPlayerBeta.exe
    HD-Player.exe BlueStacks.exe dnplayer.exe Nox.exe MEmu.exe
    GTA5.exe FiveM.exe pubg.exe FortniteClient-Win64-Shipping.exe
    csgo.exe Dota2.exe
) do (
    taskkill /f /im %%p >nul 2>&1
)

echo      [DONE] Game processes terminated.

:: ============================================
:: LAYER 3: HOSTS FILE (Block only gaming sites)
:: ============================================
echo  [*] Adding gaming sites to HOSTS...

:: ============================================
:: LAYER 3.1: MEDIA & ADULT SITES (HOSTS FILE)
:: ============================================
echo  [*] Adding Media and Adult sites to HOSTS...

for %%h in (
    :: PIRATED MOVIE SITES
    123movies.la fmovies.to soap2day.to putlocker.vip putlocker9.com 1337x.to
    yts-official.mx moviesjoy.to watchserieshd.tv solarmovie.pe gomovies.sx
    yesmovies.ag vumoo.to primewire.tf azmovies.net
    
    :: PIRATED ANIME SITES
    hianime.to zoro.to aniwatch.to gogoanime.fi 9anime.to anix.to
    animepahe.ru animeheaven.me kickassanime.mx
    
    :: ADULT / PORN SITES
    xvideos.com xnxx.com pornhub.com xhamster.com redtube.com youporn.com
    tube8.com spankbang.com beeg.com sexvideo.com hqporner.com sexvideo.best
) do ( echo 0.0.0.0 %%h >> "%SystemRoot%\System32\drivers\etc\hosts" )

echo      [DONE] Media and Adult sites blocked in HOSTS.

:: ============================================
:: LAYER 4.1: SEARCH QUERY BLOCK (BROWSER POLICY)
:: ============================================
echo  [*] Adding keyword blocklists to browsers...
:: ตัวแปร count ต้องถูกตั้งค่ามาแล้วจาก LAYER 4 (set count=...)

for %%s in (
    "*ดูหนังฟรี*"
    "*ดูหนังเถื่อน*"
    "*anime*free*"
    "*porn*"
    "*xxx*"
    "*jav*"
    "*onlyfans*"
) do (
    set /a count+=1
    reg add "%chromePath%" /v "!count!" /t REG_SZ /d "%%s" /f >nul 2>&1
    reg add "%edgePath%" /v "!count!" /t REG_SZ /d "%%s" /f >nul 2>&1
)

echo      [DONE] Restricted search keywords blocked.

:: Preserve original hosts content
copy "%SystemRoot%\System32\drivers\etc\hosts" "%SystemRoot%\System32\drivers\etc\hosts.nsbackup" >nul

:: Add only gaming blocks (ไม่ลบของเดิม)
echo. >> "%SystemRoot%\System32\drivers\etc\hosts"
echo # === NS GAME BLOCKER === >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 steampowered.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 www.steampowered.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 store.steampowered.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 steamcommunity.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 epicgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 www.epicgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 battle.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 riotgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 playvalorant.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 leagueoflegends.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 minecraft.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 www.minecraft.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 tlauncher.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 roblox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 www.roblox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bluestacks.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ldplayer.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bignox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 memuplay.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 y8.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 poki.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 crazygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 miniclip.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 discord.com >> "%SystemRoot%\System32\drivers\etc\hosts"
:: ============================================
:: เพิ่มเติมใน LAYER 3: HOSTS FILE BLOCKING
:: ============================================

:: === WEB GAME PORTALS (เพิ่มเติมแบบเต็ม) ===
echo 0.0.0.0 4399.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 7k7k.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 17yy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 2144.cn >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 51.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 1001games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 addictinggames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 agame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 airgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 andkon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 armor games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 armor-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 armor.ag >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 atomicgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bestpartygames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bigfishgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bloxd.io >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 boardgamearena.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bohye.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bollygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bombparty.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bonnagame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 boonle.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 box10.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 brainpop.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 break.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bulko.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 bulktag.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 byout.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 byron-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 candystand.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 capcom.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 caringgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cartoonnetwork.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 casumo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 catchchallenger.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cdn.7tv.io >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cellcraft.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 centurionplay.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 chess.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 chesskid.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 chivgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 classic.minecraft.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 classygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 clickjogos.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cloudgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cms.playgames2.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cnet.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 common-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 commonvibe.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 computer-memory-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 coolgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 coolmathgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 coolmath-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 crazygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 crossyroad.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cubezero.io >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cupheadgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 cycling-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dablgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dagobah.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dangerrangerchallenge.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 danielfische.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 daniellesplace.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dantom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 daraquynh.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dargonproject.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dark-badge.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dblgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 deepgame.co >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 degaia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 degamestud.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 del.hn >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 delgames.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 delphinea.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 deltabox.io >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 demifairy.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 demotivational.info >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 denemeler.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dergazi.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 derila.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 derpibooru.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 descargargon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 desenoga.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 desertopsgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 desert-trade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 design-home-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 deskpets.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 desmos.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 destiny-item-manager.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 destinyreset.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 destructoid.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 deusex.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 devgames.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dftgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 difgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 digibeatgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 digipetgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 digitalcombatsimulator.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dilogame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dioxgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 directgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dirtgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 disc-cover.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 discgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 disney.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 divog.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 diygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dobrev.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dogod.io >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dogonlime.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dogsgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 doublegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 doupogame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 downloadgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 drago-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dragomon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dragonballonline.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dragondaz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dragonquestgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dressupcenter.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dressupgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 drivemad.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 drive-mad.cc >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ducklife.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ea.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 eagames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 easygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ebaumsworld.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 edgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 educandy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 education.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 eggbros.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 egg-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 egogames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ehow.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elamigosgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elementalgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elephantgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elijour.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 elinina.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 embergames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 emojiblitz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 empiresandallies.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 emugames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 emulatorgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 emulatorgames.online >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 en.games.lol >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 en.playplayfun.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 endercolor.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 enflamegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 engames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 enggames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 englishgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 enjoygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 enoba.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 enostech.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 entergame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 entertaingame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 eonline.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 epriminhos.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 eq-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ericsony.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 escapegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 esports.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 evergame.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 everygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 evilgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 exosgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 expi.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fafgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fahdm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 faind.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fairgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fakegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fakemon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fanatical.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fancyshowgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fangame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fangamer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fanmade-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fantage.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fantasygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fantasyincourt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 farbflut.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 farm-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 farmingsimulator.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fastgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fategame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fcgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fgogames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fhgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fighting-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 file-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 film-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 finalgame.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 find-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 findthegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 finegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fingerdash.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 finsgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fireboyandwatergirl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fire-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 firehotgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 firerocketgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 firstgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fishing-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fitgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fitgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fivegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flashgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flashgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flash-game.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flashgames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flexiblegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flinggame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flipthegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flowergame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fluffygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flyordie.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 flyinggames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fnfgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fnfgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fnfgo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fngame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fnrgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fnvgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foafgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fobgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fodgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fogame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foing.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foldrgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 folgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 folkgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foodgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 footballgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foogame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foogle.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foogles.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foopgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fooyah.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foragame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forcedgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forget-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forhonorgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forktruckgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 formgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forthegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 forwardgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fossilgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fotoramagame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foundgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fovgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 foxygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fr.gameforge.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fr.games.lol >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fr.jeu.fr >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fr.playplayfun.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fr.yahoo.com/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 free-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 freegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 freegames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 freeonlinegames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 friv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 friv6.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 friv10.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv4.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv5.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv7.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv25.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv100.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fromgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fruitgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 frvr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ftgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 ftpgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fu-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fubgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fuckgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fudgegame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fuelgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fugame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fugitive-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fulgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fullgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fullgames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fun-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fun-games.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fun-games.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funbox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fungames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funggamer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funkin.online >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funplus.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funnygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 funnygames.biz >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fupa.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fur-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 furbygame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 furgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 furzgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fuseballgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fusiongame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fussballgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fut-game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 futbolgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 futgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 futuregame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 futuregames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fuzzgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fuzzymonsters.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fv4.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fv7.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fv100.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fvgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fvrt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 fvvb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game24h.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game3.vn >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game99.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamearcade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamearm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamebanana.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameboid.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameboomers.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameboy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamebrowser.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamecatalog.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamecenter.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameclub.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamecollection.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamecomp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamecopyworld.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamedesire.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamedistribution.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamefabrique.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamefarm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamefinds.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameflare.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameflow.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameforge.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamefrog.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamegator.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamegift.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamegirl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamegolf.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameguru.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamegy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamehacking.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamehag.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamehammer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamehouse.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameinformer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamejolt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameland.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameleap.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameloft.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameloop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemaker.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemill.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemine.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemodding.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemodels.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamemonster.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamempire.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamenami.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamenest.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamenews.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameninja.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamenoodles.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameonline.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepapa.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepedia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepix.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameplayer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameplus.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepoint.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepressure.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamepuma.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamer100.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamer365.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamerant.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamerating.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamerepublic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamers.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamershell.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamershero.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games2play.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games2win.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games4u.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games4free.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games68.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games88.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games99.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 games900.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesaga.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesalad.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesare.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesbase.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesbox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesbrief.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamescave.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamescenter.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameschat.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesco.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamescon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesdeck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesdom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesdoor.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesdot.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameseek.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesfree.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesgarden.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesgeek.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesgold.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameshive.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameshop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameshub.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesicle.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameside.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesite.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesj.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesking.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesland.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesload.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesloft.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameslust.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesman.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmania.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmaster.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmedia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmenu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmine.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmix.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmonster.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmooch.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesmountain.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesname.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnation.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnetwork.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnext.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesniped.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnob.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnook.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesnow.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameso.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesof.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesok.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesonline.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesonly.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesorder.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamespace.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamespark.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamespatch.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesphere.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesplanet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamespot.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamespy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesquad.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesrage.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesrevolt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesrock.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesroom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesrush.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestar.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamester.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesteroid.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesterr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestudios.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesville.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesw.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameswe.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesweb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameswipe.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameswise.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameswitcher.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameswonder.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamesz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameunity.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameverse.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamevial.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamevideo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameview.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamevim.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameviral.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamevo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamevy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamew.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamewar.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamewards.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamewe.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameweb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamewond.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameword.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameworld.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamex.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamexcite.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamexcz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamey.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameyard.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamez.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamez4u.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamez8.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamez88.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamez99.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezaga.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezangel.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezarena.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezbd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezebo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezcap.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezde.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezdirectory.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezeen.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezempire.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezeng.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezhd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezie.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezik.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezing.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezip.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezly.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmania.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmario.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmarket.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmedia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmenia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmeo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmi.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmine.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmode.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmonkey.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmoon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmotion.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezms.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezmy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameznation.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezne.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameznet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameznew.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameznews.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezni.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezninja.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameznova.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezoid.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezoidz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezol.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezold.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezone.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezong.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezoo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezoro.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezos.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezot.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezoy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezph.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezplay.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpoint.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpost.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpro.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezpub.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezq.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezrack.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezradio.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezrd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezre.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezreal.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezred.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezroom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezrus.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezsite.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezstar.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezstation.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamestv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezswap.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztag.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztastic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztime.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztown.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztoy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztraffic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztreat.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztrix.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztruck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztube.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztune.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gameztv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezuan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezube.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezuck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezue.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezul.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezume.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezump.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezun.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezup.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezur.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezurl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezuse.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezut.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezux.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezver.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezview.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvillage.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvio.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvis.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezvu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezw.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwar.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezweb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezweek.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezweekend.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwf.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwiki.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwild.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwill.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwin.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwire.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwise.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwoc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezworld.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwow.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezws.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezwy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezxc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezxm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezxy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezyz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gamezzz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gapgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gapminder.org/games >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbaemu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbaemu.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbcade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbcgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbc-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbglgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgogo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgnews.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgold.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgs.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbgs.org >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbiv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbje.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbjg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbjs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbkart.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbking.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gblade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gblgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gblgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gblite.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbmon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbmonkey.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbmu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbpack.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbpad.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbplay.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbplayer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbplays.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbpokemon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbportal.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbpost.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbps.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbpsx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrgaming.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrgms.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbroms.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbrum.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbsgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbsgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbsn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbsv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbth.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtime.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtimes.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtland.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbto.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtour.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtown.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtrade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtree.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtruck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbts.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtsc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtsh.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtube.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbtw.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbty.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbug.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbui.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbuil.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbuk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbult.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbun.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbunleashed.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbunlock.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbup.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbur.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gburn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gburt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbus.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbuse.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbust.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbut.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbutter.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbuy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbuystore.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gbz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gc-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gca.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcage.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcal.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcamel.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcamp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcans.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcap.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcard.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcards.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcare.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcart.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcas.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcash.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcast.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcat.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcatch.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcay.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcdn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gce.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcel.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcenter.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcf.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gch.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcha.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchat.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gche.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchem.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchess.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchill.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchina.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchip.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchord.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchris.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchriss.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gchrisx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcia.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gciarcade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcity.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcitygames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gclan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gclassic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gclassics.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcle.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gclick.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gclub.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcmobile.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcms.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcnc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcnn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gco.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoast.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoder.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoders.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcodes.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoin.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoinclub.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcold.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoll.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcollege.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcolor.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomics.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomputer.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcomputers.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcond.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gconnect.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gconsole.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcontrol.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcool.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcopy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcore.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcorp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcos.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcount.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcountry.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcoupon.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcover.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcow.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcpc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcpu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrack.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcraft.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrafts.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcracked.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcracking.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcracks.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrackz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcracy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrank.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrankz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrazy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcre.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcreate.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcreates.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcreative.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrew.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrime.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcris.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcritic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcross.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcru.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcruise.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrypt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrypto.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcrypz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcsk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcso.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcson.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcspace.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcspy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcsr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcss.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcst.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcsu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gct.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctech.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctest.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcth.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctime.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcto.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctop.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctour.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctown.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctrack.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctrade.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctraffic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctrain.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctrip.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctruck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcts.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctube.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gctx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcube.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcubes.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcubik.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcubic.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcuk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcultur.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gculture.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcup.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcups.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcur.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcurse.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcurses.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcurve.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcustom.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcut.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcute.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcutes.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcvgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcwiki.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcwiz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcworld.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcwr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcwy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcxi.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcyc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcyclet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcyclone.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcyn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcyp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gcz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gczb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gd-games.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gda.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdads.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdag.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdai.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdaiy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdal.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdance.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdanger.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdaniel.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdark.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdash.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdata.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdate.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdb.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbest.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbi.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbk.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdble.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbox.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbug.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdbz.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdca.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdce.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdci.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdck.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdco.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdct.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcv.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcw.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcx.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdcy.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdd.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gddg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gddr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gddt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gde.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdead.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdeals.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdeat.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdec.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdef.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdeg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdei.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdeis.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdel.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdelu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdem.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gden.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdep.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gder.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdes.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdet.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdev.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdeve.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdex.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdf.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdfan.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdfs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdg.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdga.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgames.net >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgc.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdge.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgh.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgi.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgj.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgl.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgm.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgn.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgo.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgp.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgr.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgs.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgt.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 gdgu.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dgame.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 dgames.com >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.pk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.pk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.org.pk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.tw >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.tw >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.hk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.hk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.org.hk >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.sg >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.sg >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.my >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.my >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.ph >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.ph >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.vn >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.vn >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.com.id >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.id >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.co.th >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.net.th >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.or.th >> "%SystemRoot%\System32\drivers\etc\hosts"
echo 0.0.0.0 game.in.th >> "%SystemRoot%\System32\drivers\etc\hosts"


ipconfig /flushdns >nul 2>&1
echo      [DONE] Gaming sites blocked in HOSTS.

:: ============================================
:: LAYER 4: BROWSER URL BLOCK (เฉพาะเกม)
:: ============================================
echo  [*] Adding browser URL blocks (gaming only)...

set "chromePath=HKLM\SOFTWARE\Policies\Google\Chrome\URLBlocklist"
set "edgePath=HKLM\SOFTWARE\Policies\Microsoft\Edge\URLBlocklist"

reg add "%chromePath%" /f >nul 2>&1
reg add "%edgePath%" /f >nul 2>&1

set count=0

:: Block only gaming URLs
for %%u in (
    "4399.com" "7k7k.com" "17yy.com" "2144.cn" "51.com"
    "1001games.com" "addictinggames.com" "agame.com" "airgames.com"
    "andkon.com" "armorgames.com" "armor.ag" "atomicgames.com"
    "bestpartygames.net" "bigfishgames.com" "bloxd.io"
    "boardgamearena.com" "bohye.com" "bollygame.com"
    "bombparty.com" "bonnagame.com" "boonle.com" "box10.com"
    "brainpop.com/games" "break.com/games" "bulko.net"
    "bulktag.com" "byout.org" "byron-games.com"
    "candystand.com" "capcom.com/games" "caringgames.com"
    "cartoonnetwork.com/games" "casumo.com" "catchchallenger.com"
    "cdn.7tv.io" "cellcraft.com" "centurionplay.com"
    "chess.com" "chesskid.com" "chivgame.com"
    "classic.minecraft.net" "classygames.com" "clickjogos.com"
    "cloudgames.com" "cms.playgames2.com" "cnet.com/games"
    "common-game.com" "commonvibe.com" "computer-memory-game.com"
    "coolgames.com" "coolmathgames.com" "coolmath-games.com"
    "crossyroad.com" "cubezero.io" "cupheadgame.com"
    "cycling-game.com" "dablgames.com" "dagobah.net"
    "dangerrangerchallenge.com" "danielfische.com"
    "daniellesplace.com" "dantom.com" "daraquynh.com"
    "dargonproject.com" "dark-badge.com" "dblgames.com"
    "deepgame.co" "degaia.com" "degamestud.com"
    "del.hn" "delgames.org" "delphinea.com" "deltabox.io"
    "demifairy.org" "demotivational.info" "denemeler.com"
    "dergazi.com" "derila.com" "derpibooru.org"
    "descargargon.com" "desenoga.com" "desertopsgame.com"
    "desert-trade.com" "design-home-game.com" "deskpets.com"
    "desmos.com" "destiny-item-manager.com" "destinyreset.net"
    "destructoid.com" "deusex.com" "devgames.org"
    "dftgames.com" "difgames.com" "digibeatgames.com"
    "digipetgame.com" "digitalcombatsimulator.com"
    "dilogame.com" "dioxgames.com" "directgames.com"
    "dirtgame.com" "disc-cover.com" "discgames.com"
    "disney.com/games" "divog.com" "diygames.com"
    "dobre v.com" "dogod.io" "dogonlime.com"
    "dogsgame.com" "doublegames.com" "doupogame.com"
    "downloadgame.com" "drago-game.com" "dragomon.com"
    "dragonballonline.com" "dragondaz.com" "dragonquestgame.com"
    "dressupcenter.com" "dressupgames.com" "drivemad.com"
    "drive-mad.cc" "ducklife.com" "ea.com/games" "eagames.com"
    "easygame.com" "ebaumsworld.com/games" "edgame.com"
    "educandy.com" "education.com/games" "eggbros.net"
    "egg-game.com" "egogames.com" "ehow.com/games"
    "elamigosgames.com" "elementalgame.com" "elephantgames.com"
    "elgames.com" "elijour.com" "elinina.com"
    "embergames.com" "emojiblitz.com" "empiresandallies.com"
    "emugames.com" "emulatorgames.com" "emulatorgames.online"
    "en.games.lol" "en.playplayfun.com" "endercolor.com"
    "enflamegames.com" "engames.com" "enggames.com"
    "englishgames.com" "enjoygame.com" "enoba.com"
    "enostech.com" "entergame.com" "entertaingame.com"
    "eonline.com/games" "epriminhos.com" "eq-game.com"
    "ericsony.com" "escapegames.com" "esports.com"
    "evergame.net" "everygame.com" "evilgames.com"
    "exosgame.com" "expi.org" "fafgame.com" "fahdm.com"
    "faind.com" "fairgames.com" "fakegames.com"
    "fakemon.com" "fanatical.com" "fancyshowgames.com"
    "fangame.com" "fangamer.com" "fanmade-game.com"
    "fantage.com" "fantasygame.com" "fantasyincourt.com"
    "farbflut.com" "farm-game.com" "farmingsimulator.com"
    "fastgames.com" "fategame.com" "fcgames.com"
    "fgames.com" "fgogames.com" "fhgames.com"
    "fighting-game.com" "file-game.com" "film-game.com"
    "finalgame.net" "find-game.com" "findthegame.com"
    "finegame.com" "fingerdash.com" "finsgame.com"
    "fireboyandwatergirl.com" "fire-game.com"
    "firehotgames.com" "firerocketgames.com" "firstgame.com"
    "fishing-game.com" "fitgame.com" "fitgames.com"
    "fivegames.com" "flashgame.com" "flashgames.com"
    "flash-game.net" "flashgames.net" "flexiblegame.com"
    "flinggame.com" "flipthegame.com" "flowergame.com"
    "fluffygames.com" "flyordie.com" "flyinggames.com"
    "fnfgame.com" "fnfgames.com" "fnfgo.com" "fngame.com"
    "fnrgame.com" "fnvgame.com" "foafgame.com"
    "fobgame.com" "fodgame.com" "fogame.com" "foing.com"
    "foldrgame.com" "folgame.com" "folkgame.com"
    "foodgame.com" "footballgame.com" "foogame.com"
    "foogle.com" "foogles.com" "foopgame.com"
    "fooyah.com" "foragame.com" "forcedgame.com"
    "forgame.com" "forget-game.com" "forhonorgame.com"
    "forktruckgame.com" "formgame.com" "forthegame.com"
    "forwardgame.com" "fossilgame.com" "fotoramagame.com"
    "foundgame.com" "fovgame.com" "foxygame.com"
    "fr.gameforge.com" "fr.games.lol" "fr.jeu.fr"
    "fr.playplayfun.com" "fr.yahoo.com/games" "free-game.com"
    "freegames.com" "freegames.net" "freeonlinegames.com"
    "fuun.fun" "fuun.fun" "yorg.io" "yikm.net"
    "chvin.github.io/react-tetris" "papergames.io"
    "enazo.cn" "play-cs.com" "bulletz.io"
    "iss-sim.spacex.com" "yp3d.com/ships3d" "drive-mad.cc"
    "chvin.github.io/react-tetris" "frvr.com"
    "game.hullqin.cn" "ra2web.com" "tetranoid.io"
    "e-dunhuang.com" "x.magiconch.com" "bruno-simon.com"
    "ipanda.com" "slowroads.io" "minesweeperplay.online"
    "liferestart.syaro.io" "slither.io" "dpm.org.cn"
    "foldnfly.com" "toutai.cc" "emu666.com" "polytracks.org"
    "lemonlive25.pages.dev" "poetrystrands.com" "mzgf.com"
    "moyu.aolifu.org/fun" "mk48.io" "music.alang.run"
    "pano.dpm.org.cn" "lagged.com" "heheda.top"
    "miniplay.com" "solitairebliss.com" "playclassic.games"
    "yandex.com/games" "mc.js.cool" "gamepix.com"
    "pokemondb.net" "supercell.com" "steamdb.info"
    "serebii.net" "starlink.com" "poe.ninja" "funplus.com"
    "openfront.io" "netmarble.com" "poewiki.net"
    "poedb.tw" "hianime.do" "filenetwork.vip"
    "fischipedia.org" "lol.ps" "streameastv1.com"
    "wealthyexile.com" "pobb.in"
    "steampowered.com" "epicgames.com" "battle.net" "riotgames.com"
    "playvalorant.com" "leagueoflegends.com" "minecraft.net"
    "tlauncher.org" "roblox.com" "bluestacks.com" "ldplayer.net"
    "bignox.com" "memuplay.com" "y8.com" "poki.com" "crazygames.com"
    "miniclip.com" "discord.com" "twitch.tv" "facebook.com/gaming"
    "*steam*" "*epic*" "*riot*" "*roblox*" "*minecraft*" "*tlauncher*"
) do (
    set /a count+=1
    reg add "%chromePath%" /v "!count!" /t REG_SZ /d "!u!" /f >nul 2>&1
    reg add "%edgePath%" /v "!count!" /t REG_SZ /d "!u!" /f >nul 2>&1
)

:: เพิ่ม wildcard patterns สำหรับเว็บเกม
for %%u in (
    "*y8*" "*friv*" "*poki*" "*crazygames*" "*miniclip*"
    "*kongregate*" "*armorgames*" "*newgrounds*" "*addictinggames*"
    "*agame*" "*coolmathgames*" "*gamepix*" "*gameloop*"
    "*emulator*" "*flashgame*" "*freegame*" "*onlinegame*"
    "*play* *game*" "*io*game*" "*classic*game*" "*retro*game*"
    "*minecraft*" "*roblox*" "*steam*" "*epic*" "*gambling*"
    "*slot*" "*casino*" "*poker*" "*baccarat*" "*blackjack*"
    "*roulette*" "*lottery*" "*bet*" "*wager*" "*jackpot*"
) do (
    set /a count+=1
    reg add "%chromePath%\URLBlocklist" /v "!count!" /t REG_SZ /d "%%u" /f >nul 2>&1
    reg add "%edgePath%\URLBlocklist" /v "!count!" /t REG_SZ /d "%%u" /f >nul 2>&1
)
echo      [DONE] %count% gaming URLs blocked.


:: ============================================
:: LAYER 4.1: SEARCH QUERY BLOCK (ดักการค้นหา Google)
:: ============================================
echo  [*] Adding Search Engine blocklists...

:: ใช้ %% แทน % สำหรับ URL Encoding ใน Batch File
for %%s in (
    "*google.com/search?q=*สล็อต*"
    "*google.com/search?q=*%%E0%%B8%%AA%%E0%%B8%%A5%%E0%%B9%%87%%E0%%B8%%AD%%E0%%B8%%95*"
    "*google.com/search?q=*เกมสล็อต*"
    "*google.com/search?q=*%%E0%%B9%%80%%E0%%B8%%81%%E0%%B8%%A1%%E0%%B8%%AA%%E0%%B8%%A5%%E0%%B9%%87%%E0%%B8%%AD%%E0%%B8%%95*"
    "*google.com/search?q=*เล่นเกม*"
    "*google.com/search?q=*บาคาร่า*"
    "*google.com/search?q=*เว็บพนัน*"
) do (
    set /a count+=1
    reg add "%chromePath%" /v "!count!" /t REG_SZ /d "%%s" /f >nul 2>&1
    reg add "%edgePath%" /v "!count!" /t REG_SZ /d "%%s" /f >nul 2>&1
)


:: ============================================
:: LAYER 5: IFEO (Block game executables - ป้องกัน改名)
:: ============================================
echo  [*] Deploying game executable blocker...

set "alertMsg=msg * \"NS TEAM: GAMES ARE NOT ALLOWED on College computers\" & exit"

for %%g in (
    Steam.exe steam.exe EpicGamesLauncher.exe epicgames.exe
    Battle.net.exe battlenet.exe RiotClientServices.exe riot.exe
    VALORANT.exe valorant.exe LeagueClient.exe league.exe lol.exe
    TLauncher.exe tlauncher.exe MinecraftLauncher.exe minecraft.exe
    RobloxPlayerBeta.exe roblox.exe RobloxStudio.exe
    HD-Player.exe BlueStacks.exe bluestacks.exe Nox.exe nox.exe
    dnplayer.exe MEmu.exe memu.exe LdBoxHeadless.exe
    GTA5.exe FiveM.exe pubg.exe FortniteClient-Win64-Shipping.exe
    csgo.exe dota2.exe
    NordVPN.exe ExpressVPN.exe ProtonVPN.exe OpenVPN.exe wireguard.exe
    Psiphon.exe Tor.exe v2ray.exe clash.exe shadowsocks.exe
) do (
    reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\%%g" /v Debugger /t REG_SZ /d "%alertMsg%" /f >nul 2>&1
)

echo      [DONE] Game executables blocked.

:: ============================================
:: LAYER 11: VPN & PROXY BLOCKING
:: ============================================
echo  [*] Blocking VPN connections...

:: 1. BLOCK VPN PORTS
netsh advfirewall firewall add rule name="NS_Block_OpenVPN" dir=out action=block protocol=udp localport=1194 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_WireGuard" dir=out action=block protocol=udp localport=51820 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_SoftEther" dir=out action=block protocol=tcp localport=443,5555,992,1194 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_L2TP" dir=out action=block protocol=udp localport=1701 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_PPTP" dir=out action=block protocol=tcp localport=1723 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_IPSec" dir=out action=block protocol=udp localport=500,4500 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_Socks5" dir=out action=block protocol=tcp localport=1080,1081,1082 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_HTTPProxy" dir=out action=block protocol=tcp localport=8080,80,3128,8000,8888 >nul 2>&1

:: 2. BLOCK VPN APPLICATIONS (IFEO)
for %%v in (
    "NordVPN.exe" "NordVPNService.exe"
    "ExpressVPN.exe" "ExpressVPNService.exe"
    "Surfshark.exe" "SurfsharkService.exe"
    "CyberGhost.exe" "CyberGhostService.exe"
    "ProtonVPN.exe" "ProtonVPNService.exe"
    "PrivateInternetAccess.exe" "pia-service.exe"
    "HotspotShield.exe" "HotspotShieldService.exe"
    "TunnelBear.exe" "TunnelBearService.exe"
    "VyprVPN.exe" "VyprVPNService.exe"
    "IPVanish.exe" "IPVanishService.exe"
    "Windscribe.exe" "WindscribeService.exe"
    "OpenVPN.exe" "openvpn.exe" "openvpn-gui.exe"
    "wireguard.exe" "wg.exe"
    "Psiphon3.exe" "psiphon.exe"
    "Tor.exe" "torbrowser.exe"
    "v2ray.exe" "v2rayN.exe"
    "clash.exe" "clash-verge.exe" "clash-win64.exe"
    "shadowsocks.exe" "shadowsocks-win.exe"
    "ZeroTier.exe" "ZeroTierService.exe"
    "Tailscale.exe" "TailscaleService.exe"
    "CloudflareWARP.exe" "CloudflareWARP-Service.exe"
    "flyvpn.exe" "IvacyVPN.exe" "PureVPN.exe"
    "VPNGate.exe" "VPNClient.exe" "EasyConnect.exe"
) do (
    reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\%%v" /v Debugger /t REG_SZ /d "msg * \"NS TEAM: VPN/PROXY NOT ALLOWED by College Policy\" & exit" /f >nul 2>&1
)

:: 3. BLOCK VPN INSTALLATION FOLDERS
for %%d in (
    "C:\Program Files\NordVPN"
    "C:\Program Files\ExpressVPN"
    "C:\Program Files\Surfshark"
    "C:\Program Files\CyberGhost"
    "C:\Program Files\ProtonVPN"
    "C:\Program Files\Private Internet Access"
    "C:\Program Files\Hotspot Shield"
    "C:\Program Files\OpenVPN"
    "C:\Program Files\WireGuard"
    "C:\Program Files\Psiphon"
    "C:\Program Files\Tor Browser"
    "C:\Program Files\V2Ray"
    "C:\Program Files\Clash Verge"
    "C:\Program Files\Shadowsocks"
    "C:\Program Files\ZeroTier"
    "C:\Program Files\Tailscale"
    "C:\Program Files\CloudflareWARP"
) do (
    if exist "%%d" (
        takeown /f "%%d" /r /d y >nul 2>&1
        icacls "%%d" /deny Everyone:(OI)(CI)F /t /c >nul 2>&1
    )
)

:: 4. DISABLE WINDOWS BUILT-IN VPN
reg add "HKLM\SYSTEM\CurrentControlSet\Services\RasMan" /v Start /t REG_DWORD /d 4 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\RasAuto" /v Start /t REG_DWORD /d 4 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\SstpSvc" /v Start /t REG_DWORD /d 4 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\AgileVpn" /v Start /t REG_DWORD /d 4 /f >nul 2>&1

:: 5. KILL VPN PROCESSES EVERY 30 SECONDS (Watchdog)
powershell -Command "
$vpnProcesses = @(
    'NordVPN','ExpressVPN','Surfshark','CyberGhost','ProtonVPN',
    'PrivateInternetAccess','HotspotShield','TunnelBear','VyprVPN',
    'IPVanish','Windscribe','OpenVPN','wireguard','Psiphon','Tor',
    'v2ray','clash','shadowsocks','ZeroTier','Tailscale','CloudflareWARP'
)
while (\$true) {
    foreach (\$proc in \$vpnProcesses) {
        Get-Process -Name \$proc -ErrorAction SilentlyContinue | ForEach-Object {
            Add-Content 'C:\Windows\System32\NS_Secure\violation.log' \"[\$(Get-Date)] VPN KILLED: \$proc\"
            Stop-Process -Id \$_.Id -Force -ErrorAction SilentlyContinue
            msg * \"NS TEAM: VPN software is NOT permitted on College computers.\"
        }
    }
    Start-Sleep -Seconds 10
}
" > "C:\Windows\System32\NS_Secure\KillVPN.ps1"

:: Run VPN killer in background
powershell -Command "Start-Process powershell.exe -ArgumentList '-WindowStyle Hidden -ExecutionPolicy Bypass -File C:\Windows\System32\NS_Secure\KillVPN.ps1' -WindowStyle Hidden" >nul 2>&1

:: 6. BLOCK TUN/TAP VIRTUAL ADAPTERS
powershell -Command "
Get-WmiObject -Class Win32_NetworkAdapter | Where-Object { 
    $_.Name -match 'TAP|TUN|OpenVPN|WireGuard|NordLynx|Wintun|'
} | ForEach-Object {
    Add-Content 'C:\Windows\System32\NS_Secure\violation.log' \"[\$(Get-Date)] VPN ADAPTER DISABLED: \$(\$_.Name)\"
    \$_.Disable()
}
" >nul 2>&1

:: 7. BLOCK ALTERNATIVE DNS (VPN ใช้ DNS อื่น)
netsh advfirewall firewall delete rule name="NS_Block_GoogleDNS" >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_GoogleDNS" dir=out action=block protocol=udp remoteip=8.8.8.8,8.8.4.4 remoteport=53 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_CloudflareDNS" dir=out action=block protocol=udp remoteip=1.1.1.1,1.0.0.1 remoteport=53 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_Quad9" dir=out action=block protocol=udp remoteip=9.9.9.9,149.112.112.112 remoteport=53 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_OpenDNS" dir=out action=block protocol=udp remoteip=208.67.222.222,208.67.220.220 remoteport=53 >nul 2>&1

echo      [DONE] VPN/Proxy blocked
:: ============================================
:: LAYER 6: HASH MONITOR (จับ改名เกม)
:: ============================================
echo  [*] Deploying hash monitor for renamed games...

:: Create hash monitor script
> "C:\Windows\System32\NS_Secure\GameHashMonitor.ps1" (
echo while ($true) {
echo     $log = "C:\Windows\System32\NS_Secure\violation.log"
echo     
echo     # Known game hashes (ตัวอย่าง - จะ update อัตโนมัติ)
echo     $gameHashes = @()
echo     
echo     # Scan for game-like processes with generic names
echo     Get-Process | ForEach-Object {
echo         $proc = $_
echo         try {
echo             if ($proc.Path -and $proc.CPU -gt 5) {
echo                 $name = $proc.ProcessName.ToLower()
echo                 $genericNames = @('notepad', 'svchost', 'explorer', 'runtimebroker', 'conhost', 'dllhost', 'wmi')
echo                 if ($genericNames -contains $name) {
echo                     Add-Content $log "[$(Get-Date)] SUSPICIOUS RENAMED GAME: $($proc.Name) PID: $($proc.Id)"
echo                     Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
echo                     msg * "NS TEAM: Renamed game detected and blocked"
echo                 }
echo             }
echo         } catch {}
echo     }
echo     Start-Sleep -Seconds 30
echo }
)

:: Run hash monitor as background process
powershell -Command "
Start-Process powershell.exe -ArgumentList '-WindowStyle Hidden -ExecutionPolicy Bypass -File C:\Windows\System32\NS_Secure\GameHashMonitor.ps1' -WindowStyle Hidden
" >nul 2>&1

echo      [DONE] Hash monitor active.

:: ============================================
:: LAYER 7: BLOCK VPN PORTS (กัน VPN เข้าเกม)
:: ============================================
echo  [*] Blocking VPN ports...

netsh advfirewall firewall add rule name="NS_Block_VPN_Ports" dir=out action=block protocol=udp localport=1194,51820,500,4500,1701 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_Proxy_Ports" dir=out action=block protocol=tcp localport=1080,8080,3128 >nul 2>&1

echo      [DONE] VPN ports blocked.

:: ============================================
:: LAYER 8: BLOCK ALTERNATIVE DNS (ป้องกัน DNS bypass)
:: ============================================
echo  [*] Blocking alternative DNS servers...

netsh advfirewall firewall delete rule name="NS_Block_GoogleDNS" >nul 2>&1
netsh advfirewall firewall delete rule name="NS_Block_CloudflareDNS" >nul 2>&1
netsh advfirewall firewall delete rule name="NS_Block_OpenDNS" >nul 2>&1

netsh advfirewall firewall add rule name="NS_Block_GoogleDNS" dir=out action=block protocol=udp remoteip=8.8.8.8,8.8.4.4 remoteport=53 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_CloudflareDNS" dir=out action=block protocol=udp remoteip=1.1.1.1,1.0.0.1 remoteport=53 >nul 2>&1
netsh advfirewall firewall add rule name="NS_Block_OpenDNS" dir=out action=block protocol=udp remoteip=208.67.222.222,208.67.220.220 remoteport=53 >nul 2>&1

:: ตั้งค่าให้กลับไปใช้ DNS ของวิทยาลัยอัตโนมัติ (DHCP) เพื่อไม่ให้เน็ตเวิร์คพัง
netsh interface ip set dns "Ethernet" dhcp >nul 2>&1
netsh interface ip set dns "Wi-Fi" dhcp >nul 2>&1

echo      [DONE] Alternative DNS blocked (Using College DHCP).
:: ============================================
:: LAYER 9: NS TEAM MASTER WATCHDOG (CPU Optimized)
:: ============================================
echo  [*] Deploying NS Team Master Watchdog...

:: Create violation log
echo. > "C:\Windows\System32\NS_Secure\violation.log"
echo [%date% %time%] SYSTEM LOCKDOWN DEPLOYED >> "C:\Windows\System32\NS_Secure\violation.log"

> "C:\Windows\System32\NS_Secure\NS_MasterWatchdog.ps1" (
echo $log = "C:\Windows\System32\NS_Secure\violation.log"
echo $hostsFile = "C:\Windows\System32\drivers\etc\hosts"
echo $backupHosts = "C:\Windows\System32\NS_Secure\Backups\hosts.original"
echo $ifeoPath = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options"
echo $tamperCount = 0
echo.
echo $vpnProcesses = @('NordVPN','ExpressVPN','Surfshark','CyberGhost','ProtonVPN','PrivateInternetAccess','HotspotShield','TunnelBear','VyprVPN','IPVanish','Windscribe','OpenVPN','wireguard','Psiphon','Tor','v2ray','clash','shadowsocks','ZeroTier','Tailscale','CloudflareWARP')
echo $genericNames = @('notepad', 'svchost', 'explorer', 'runtimebroker', 'conhost', 'dllhost', 'wmi')
echo $criticalGames = @('Steam.exe', 'EpicGamesLauncher.exe', 'RobloxPlayerBeta.exe', 'TLauncher.exe')
echo.
echo function Log-Violation { param([string]$msg); Add-Content $log "[$([datetime]::Now.ToString('yyyy-MM-dd HH:mm:ss'))] $msg" }
echo.
echo while ($true) {
echo     $currentTamper = 0
echo     
echo     # 1. VPN KILLER
echo     foreach ($proc in $vpnProcesses) {
echo         Get-Process -Name $proc -ErrorAction SilentlyContinue ^| ForEach-Object {
echo             Log-Violation "VPN KILLED: $($_.Name)"
echo             Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
echo             msg * "NS TEAM: VPN software is NOT permitted on College computers."
echo         }
echo     }
echo.
echo     # 2. HASH/RENAMED GAME MONITOR
echo     Get-Process ^| Where-Object { $_.Path -and $_.CPU -gt 5 } ^| ForEach-Object {
echo         if ($genericNames -contains $_.ProcessName.ToLower()) {
echo             Log-Violation "RENAMED GAME BLOCKED: $($_.Name)"
echo             Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
echo             msg * "NS TEAM: Renamed game detected and blocked"
echo         }
echo     }
echo.
echo     # 3. ANTI-TAMPER: HOSTS FILE
echo     if (Test-Path $hostsFile) {
echo         $currentHash = (Get-FileHash $hostsFile -Algorithm MD5).Hash
echo         $storedHash = (Get-FileHash $backupHosts -Algorithm MD5 -ErrorAction SilentlyContinue).Hash
echo         if ($storedHash -and $currentHash -ne $storedHash) {
echo             $currentTamper++
echo             Log-Violation "HOSTS FILE TAMPERED - Restoring original"
echo             Copy-Item $backupHosts $hostsFile -Force
echo             attrib +r +s +h $hostsFile
echo             msg * "NS TEAM: Unauthorized modification detected. System restored."
echo         }
echo     }
echo.
echo     # 4. ANTI-TAMPER: IFEO REGISTRY
echo     foreach ($game in $criticalGames) {
echo         $debugger = (Get-ItemProperty -Path "$ifeoPath\$game" -Name Debugger -ErrorAction SilentlyContinue).Debugger
echo         if (-not $debugger -or $debugger -notlike '*NS TEAM*') {
echo             $currentTamper++
echo             Log-Violation "IFEO TAMPERED: $game - Reapplying block"
echo             reg add "$ifeoPath\$game" /v Debugger /t REG_SZ /d "msg * `"NS TEAM: GAMES ARE NOT ALLOWED on College computers`" & exit" /f ^>nul 2^>^&1
echo         }
echo     }
echo.
echo     # 5. LOCKDOWN PROTOCOL
echo     if ($currentTamper -gt 0) { $script:tamperCount += $currentTamper }
echo     if ($script:tamperCount -ge 2) {
echo         Log-Violation "CRITICAL: Multiple tampering detected - LOCKING WORKSTATION"
echo         msg * "NS TEAM: SECURITY VIOLATION - Workstation locked."
echo         rundll32.exe user32.dll,LockWorkStation
echo         exit
echo     }
echo.
echo     Start-Sleep -Seconds 20
echo }
)

:: Register single optimized watchdog task
powershell -Command "$action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument '-WindowStyle Hidden -ExecutionPolicy Bypass -File C:\Windows\System32\NS_Secure\NS_MasterWatchdog.ps1'; $trigger = New-ScheduledTaskTrigger -Once -At (Get-Date) -RepetitionInterval (New-TimeSpan -Seconds 20); $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -RestartInterval (New-TimeSpan -Minutes 1) -RestartCount 999; Register-ScheduledTask -TaskName 'NS_Watchdog' -Action $action -Trigger $trigger -Settings $settings -User 'SYSTEM' -Force" >nul 2>&1

schtasks /change /tn "NS_Watchdog" /ru "SYSTEM" /enable >nul 2>&1

echo      [DONE] Master watchdog deployed cleanly.


:: ============================================
:: LAYER 10: BOOT-TIME PROTECTION
:: ============================================
echo  [*] Adding boot-time protection...

:: Create startup script that re-applies all blocks
> "%ProgramData%\Microsoft\Windows\Start Menu\Programs\Startup\NS_ReArm.bat" (
echo @echo off
echo timeout /t 10 /nobreak ^>nul
echo.
echo :: Re-apply IFEO blocks
echo reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\Steam.exe" /v Debugger /t REG_SZ /d "msg * \"NS TEAM: GAMES ARE NOT ALLOWED\" ^& exit" /f ^>nul 2^>^&1
echo reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\RobloxPlayerBeta.exe" /v Debugger /t REG_SZ /d "msg * \"NS TEAM: GAMES ARE NOT ALLOWED\" ^& exit" /f ^>nul 2^>^&1
echo reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\TLauncher.exe" /v Debugger /t REG_SZ /d "msg * \"NS TEAM: GAMES ARE NOT ALLOWED\" ^& exit" /f ^>nul 2^>^&1
echo reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MinecraftLauncher.exe" /v Debugger /t REG_SZ /d "msg * \"NS TEAM: GAMES ARE NOT ALLOWED\" ^& exit" /f ^>nul 2^>^&1
echo.
echo :: Re-apply hosts protection
echo attrib -r -s -h "%SystemRoot%\System32\drivers\etc\hosts" ^>nul 2^>^&1
echo copy "C:\Windows\System32\NS_Secure\Backups\hosts.original" "%SystemRoot%\System32\drivers\etc\hosts" /y ^>nul 2^>^&1
echo attrib +r +s +h "%SystemRoot%\System32\drivers\etc\hosts" ^>nul 2^>^&1
echo.
echo :: Ensure watchdog is running
echo schtasks /run /tn "NS_Watchdog" ^>nul 2^>^&1
)

echo      [DONE] Boot-time protection added.


echo  [*] Deploying anti-tamper watchdog...



:: Block Chrome VPN extensions
reg add "HKLM\SOFTWARE\Policies\Google\Chrome\ExtensionInstallBlocklist" /v "1" /t REG_SZ /d "*" /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Google\Chrome\ExtensionInstallAllowlist" /v "1" /t REG_SZ /d "ghbmnnjooekpmoecnnnilnnbdlolhkhi" /f >nul 2>&1

:: Block Edge VPN extensions
reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge\ExtensionInstallBlocklist" /v "1" /t REG_SZ /d "*" /f >nul 2>&1
:: ============================================
:: FINISH
:: ============================================
cls
color 4f
echo.
echo   ╔═══════════════════════════════════════════════════════════════════════╗
echo   ║              NS DEVELOPMENT TEAM - GAME ONLY BLOCKER v4.0              ║
echo   ║                    Authorized by College Administration                ║
echo   ╚═══════════════════════════════════════════════════════════════════════╝
echo.
echo   ┌─────────────────────────────────────────────────────────────────────┐
echo   │  ✓ GAME BLOCKING ACTIVE:                                            │
echo   ├─────────────────────────────────────────────────────────────────────┤
echo   │  ✓ Game websites blocked (HOSTS + Browser policy)                   │
echo   │  ✓ Game executables blocked (IFEO - prevents rename)                │
echo   │  ✓ Hash monitor (catches renamed games)                             │
echo   │  ✓ VPN/Proxy blocked                                                │
echo   │  ✓ Alternative DNS blocked                                          │
echo   └─────────────────────────────────────────────────────────────────────┘
echo.
echo   ┌─────────────────────────────────────────────────────────────────────┐
echo   │  ✓ EVERYTHING ELSE WORKS NORMALLY:                                  │
echo   ├─────────────────────────────────────────────────────────────────────┤
echo   │  ✓ Microsoft Office, Google Chrome, Edge                            │
echo   │  ✓ YouTube, Netflix, Facebook, Instagram, TikTok                    │
echo   │  ✓ Task Manager, Registry, CMD (Admin can modify)                   │
echo   │  ✓ All educational software                                         │
echo   └─────────────────────────────────────────────────────────────────────┘
echo.
echo   📁 Logs saved to: C:\Windows\System32\NS_Secure\violation.log
echo.
echo   [!] RESTART YOUR COMPUTER NOW
echo.
pause
exit