param([string]$Out)
# Banner in the NeumannTechTips house style (dark canvas, block lettering, green to amber ramp).
$W=1200; $H=600
$BG='#0d1117'; $BORDER='#30363d'; $GREEN='#4af626'; $AMBER='#ffb000'; $RED='#ff5f56'; $GREY='#8b949e'; $TEXT='#c9d1d9'
$MONO="ui-monospace, SFMono-Regular, Menlo, Consolas, 'DejaVu Sans Mono', 'Liberation Mono', monospace"
$G=@{
 'U'=@('10001','10001','10001','10001','01110'); 'V'=@('10001','10001','10001','01010','00100')
 '-'=@('00000','00000','11111','00000','00000'); '5'=@('11111','10000','11110','00001','11110')
 'R'=@('11110','10001','11110','10100','10011'); 'H'=@('10001','10001','11111','10001','10001')
 'P'=@('11110','10001','11110','10000','10000'); 'O'=@('01110','10001','10001','10001','01110')
 'C'=@('01110','10001','10000','10001','01110'); 'I'=@('11111','00100','00100','00100','11111')
 ' '=@('00000','00000','00000','00000','00000')
}
$LINES=@('UV-5RH PRO','CHIRP'); $CELL=11; $PITCH=12; $TOP=168; $GAP=16
function Lerp($a,$b,$t){ $t=[math]::Min([double]1.0,[math]::Max([double]0.0,[double]$t)); $r=@(); foreach($i in 1,3,5){ $x=[Convert]::ToInt32($a.Substring($i,2),16); $y=[Convert]::ToInt32($b.Substring($i,2),16); $r+=[int][math]::Round($x+($y-$x)*$t) }; '#{0:x2}{1:x2}{2:x2}' -f $r[0],$r[1],$r[2] }
function LW($w){ $w.Length*6*$PITCH-$PITCH }
$p=New-Object System.Collections.Generic.List[string]
$p.Add("<svg xmlns='http://www.w3.org/2000/svg' width='$W' height='$H' viewBox='0 0 $W $H' role='img' aria-label='UV-5RH Pro CHIRP driver: unofficial CHIRP driver for the Baofeng UV-5RH Pro, with a summary of the radio tests on firmware v1_0_10'>")
$p.Add("<defs><linearGradient id='ga' x1='0' y1='0' x2='1' y2='0'><stop offset='0' stop-color='$GREEN'/><stop offset='1' stop-color='$AMBER'/></linearGradient><linearGradient id='gv' x1='0' y1='0' x2='0' y2='1'><stop offset='0' stop-color='$GREEN'/><stop offset='1' stop-color='$AMBER'/></linearGradient></defs>")
$p.Add("<rect x='0.5' y='0.5' width='$($W-1)' height='$($H-1)' rx='14' fill='$BG' stroke='$BORDER'/>")
# avatar: handheld radio in a gradient ring
$cx=112; $cy=86; $r=51
$p.Add("<circle cx='$cx' cy='$cy' r='$r' fill='#161b22' stroke='url(#ga)' stroke-width='3'/>")
$p.Add("<rect x='$($cx-12)' y='$($cy-44)' width='5' height='26' rx='2' fill='$GREEN'/>")
$p.Add("<rect x='$($cx-20)' y='$($cy-20)' width='40' height='60' rx='6' fill='none' stroke='url(#gv)' stroke-width='3'/>")
$p.Add("<rect x='$($cx-13)' y='$($cy-13)' width='26' height='14' rx='2' fill='$GREEN' opacity='0.85'/>")
$p.Add("<text x='$cx' y='$($cy-2)' text-anchor='middle' font-family=`"$MONO`" font-size='9' font-weight='700' fill='$BG'>5RH</text>")
for($row=0;$row -lt 3;$row++){ for($col=0;$col -lt 3;$col++){ $p.Add("<rect x='$($cx-12+$col*9)' y='$($cy+7+$row*9)' width='6' height='5' rx='1' fill='$(Lerp $GREEN $AMBER (($row*3+$col)/8))'/>") } }
# arcs for radio waves
$p.Add("<path d='M $($cx+22) $($cy-40) q 9 9 0 18' fill='none' stroke='$AMBER' stroke-width='2.5' stroke-linecap='round'/><path d='M $($cx+29) $($cy-46) q 15 15 0 30' fill='none' stroke='$AMBER' stroke-width='2.5' stroke-linecap='round' opacity='0.7'/>")
# shield accents
function Shield($x,$y,$c,$s){ $w=13*$s; $h=16*$s; "<path d='M $x $($y+$h*0.18) L $($x+$w/2) $y L $($x+$w) $($y+$h*0.18) L $($x+$w) $($y+$h*0.55) Q $($x+$w) $($y+$h) $($x+$w/2) $($y+$h) Q $x $($y+$h) $x $($y+$h*0.55) Z' fill='$c'/><path d='M $($x+$w*0.28) $($y+$h*0.5) L $($x+$w*0.45) $($y+$h*0.66) L $($x+$w*0.74) $($y+$h*0.33)' fill='none' stroke='$BG' stroke-width='$(2.1*$s)' stroke-linecap='round' stroke-linejoin='round'/>" }
$i=0; foreach($c in @($GREEN,(Lerp $GREEN $AMBER 0.55),$AMBER)){ $p.Add((Shield (204+$i*34) 68 $c 1.3)); $i++ }
$p.Add("<text x='204' y='124' font-family=`"$MONO`" font-size='14' letter-spacing='1.8' fill='$GREY'>read first  ·  CPS-verified  ·  GPL v2+</text>")
# wordmark
$widest=($LINES | ForEach-Object { LW $_ } | Measure-Object -Maximum).Maximum; $left=($W-$widest)/2; $y0=$TOP
foreach($word in $LINES){ $x0=[math]::Round(($W-(LW $word))/2)
  for($k=0;$k -lt $word.Length;$k++){ $rows=$G[[string]$word[$k]]
    for($rr=0;$rr -lt 5;$rr++){ for($c=0;$c -lt 5;$c++){ if($rows[$rr][$c] -eq '1'){ $x=$x0+($k*6+$c)*$PITCH; $y=$y0+$rr*$PITCH; $p.Add("<rect x='$x' y='$y' width='$CELL' height='$CELL' rx='1.5' fill='$(Lerp $GREEN $AMBER (($x-$left)/$widest))'/>") } } } }
  $y0+=5*$PITCH+$GAP }
$bottom=$y0-$GAP; $sy=$bottom+36
$p.Add("<text x='$($W/2)' y='$sy' text-anchor='middle' font-family=`"$MONO`" font-size='16' letter-spacing='8' font-weight='700' fill='$GREEN'>c l o n e · d r i v e r</text>")
$ry=$sy+20; $p.Add("<rect x='210' y='$ry' width='$($W-420)' height='2' fill='url(#ga)' opacity='0.8'/>")
$p.Add("<text x='$($W/2)' y='$($ry+32)' text-anchor='middle' font-family=`"$MONO`" font-size='16' fill='$TEXT'>unofficial CHIRP driver for the <tspan fill='$AMBER'>Baofeng UV-5RH Pro</tspan></text>")
$p.Add("<text x='$($W/2)' y='$($ry+58)' text-anchor='middle' font-family=`"$MONO`" font-size='14' letter-spacing='1.5' fill='$GREY'><tspan fill='$GREEN'>Windows 11</tspan>  ·  Fedora Linux  ·  CH340 USB cable  ·  CHIRP-next</text>")
# test summary rows
$log=@(
 @('test 1','READ',  '11 x 4 KiB',    '45,056 bytes',        'matches CPS 1.12',          $GREEN),
 @('test 2','AM',    '108-136 MHz',   'airband',             'shown as AM on the radio',  $GREEN),
 @('test 3','CHAN',  'Zones 1 to 3',  'add + delete',        'CPS read-back matches',     $GREEN),
 @('test 4','MULTI', '3 changes',     'one upload',          'CPS read-back matches',     $GREEN)
)
$ly=$ry+98; foreach($e in $log){
 $p.Add("<text x='56' y='$ly' font-family=`"$MONO`" font-size='15' fill='$GREY'>$($e[0])</text><text x='160' y='$ly' font-family=`"$MONO`" font-size='15' font-weight='700' fill='$($e[5])'>$($e[1])</text><text x='268' y='$ly' font-family=`"$MONO`" font-size='15' fill='$TEXT'>$($e[2])</text><text x='430' y='$ly' font-family=`"$MONO`" font-size='15' fill='$TEXT'>$($e[3])</text><text x='690' y='$ly' font-family=`"$MONO`" font-size='15' fill='$GREY'>$($e[4])</text>"); $ly+=25 }
$fy=$ly+4; $p.Add("<rect x='56' y='$($fy-6)' width='$($W-112)' height='1' fill='$BORDER'/>")
$p.Add("<text x='56' y='$($fy+22)' font-family=`"$MONO`" font-size='15' font-weight='700' fill='$GREEN'>verified</text><text x='196' y='$($fy+22)' font-family=`"$MONO`" font-size='15' fill='$GREY'>core tests passed · 19 December 2026 · driver 4.0.1-nt.3</text>")
$p.Add('</svg>')
[IO.File]::WriteAllText($Out, ($p -join "`n"))

