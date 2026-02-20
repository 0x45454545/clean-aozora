param(

    [Parameter(Mandatory)] [String] $In,
    [Parameter(Mandatory)] [String] $Out

)

$Shift_JIS = [System.Text.Encoding]::GetEncoding("Shift-JIS")
$UTF_8     = [System.Text.Encoding]::GetEncoding("UTF-8")

$Text = [System.IO.File]::ReadAllText($In, $Shift_JIS) `
            -Replace '《.*?》'  , '' `
            -Replace '｜'       , '' `
            -Replace '［＃.*?］', ''

[System.IO.File]::WriteAllText($Out, $Text, $UTF_8)
