
local DJ = {}

DJ.Playing = false
DJ.CurrentSong = "No song playing"

function DJ.Start(songName)
    DJ.Playing = true
    DJ.CurrentSong = songName

    print("🎵 Now playing: " .. songName)
end

function DJ.Stop()
    DJ.Playing = false
    DJ.CurrentSong = "No song playing"

    print("Music stopped!")
end

function DJ.GetStatus()
    return DJ.Playing, DJ.CurrentSong
end

return DJ
