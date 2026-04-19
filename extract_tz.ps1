$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Open("c:\Users\samir\Desktop\Global Site Duke Seo\ТЗ_dukegardentips.docx")
$text = $doc.Content.Text
$text | Out-File -FilePath "c:\Users\samir\Desktop\Global Site Duke Seo\tz_extracted.txt" -Encoding UTF8
$doc.Close()
$word.Quit()
