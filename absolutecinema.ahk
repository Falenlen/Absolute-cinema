#Requires AutoHotkey v2.0

; === CONFIGURATION ===
AudioFile  := "C:\docs\AutoHotkey_mine\vineboom1.wav"
ImageFile  := "C:\docs\AutoHotkey_mine\absolutecinema.png"

; How long to display the image before fading (in milliseconds)
DisplayDuration := 1000

; === HOTKEY ===
F8:: { 
    ; Play the sound (wait=0 means play instantly without blocking)
    SoundPlay(AudioFile, 0)
    
    ; Show the image fullscreen
    ShowImageFullscreen(ImageFile, DisplayDuration)
}

; === FUNCTION TO DISPLAY IMAGE ===
ShowImageFullscreen(imagePath, duration) {
    ; Get screen dimensions
    screenWidth := A_ScreenWidth
    screenHeight := A_ScreenHeight
    
    ; Create a fullscreen GUI
    imageGui := Gui("+LastFound +AlwaysOnTop +ToolWindow -Caption +E0x20")
    imageGui.BackColor := "000000"
    
    ; Add picture with proper fitting (use "0x100" for center/fit image)
    imageGui.Add("Picture", "w" screenWidth*0.496 " h" screenHeight*0.496 " 0x100", imagePath)
    
    ; Show fullscreen at full opacity
    imageGui.Show("x0 y0 w" screenWidth " h" screenHeight)
    WinSetTransparent(255, imageGui)
    
    ; Wait for display duration, then fade out
    SetTimer(() => FadeOutImage(imageGui), -duration)
}

; === FADE OUT FUNCTION ===
FadeOutImage(imageGui) {
    opacity := 255
    Loop {
        opacity -= 15
        if (opacity <= 0) {
            imageGui.Destroy()
            break
        }
        WinSetTransparent(opacity, imageGui)
        Sleep(30)
    }
}

; === EXIT HOTKEY ===
^+Esc:: {  ; Ctrl + Shift + Esc to exit the script
    ExitApp
}