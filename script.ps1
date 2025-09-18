$input = "kontakty.csv"
$output = "data_base.vcf"

# Wyczyść plik, żeby nie dopisywało starych danych
if (Test-Path $output) { Remove-Item $output }

Import-Csv $input | ForEach-Object {
    Add-Content $output "BEGIN:VCARD"
    Add-Content $output "VERSION:3.0"

    foreach ($column in $_.PSObject.Properties.Name) {
        $value = $_.$column
        if ($null -ne $value -and $value -ne "") {
            switch -Regex ($column) {
                "Display Name"   { Add-Content $output ("FN:{0}" -f $value) }
                "First Name"     { Add-Content $output ("N:{0}" -f $value) }
                "Last Name"      { Add-Content $output ("N:{0}" -f $value) }
                "E-mail"         { Add-Content $output ("EMAIL:{0}" -f $value) }
                "Phone"          { Add-Content $output ("TEL:{0}" -f $value) }
                "Fax"            { Add-Content $output ("TEL;TYPE=FAX:{0}" -f $value) }
                "Pager"          { Add-Content $output ("TEL;TYPE=PAGER:{0}" -f $value) }
                "Mobile"         { Add-Content $output ("TEL;TYPE=CELL:{0}" -f $value) }
                "Company"        { Add-Content $output ("ORG:{0}" -f $value) }
                "Job Title"      { Add-Content $output ("TITLE:{0}" -f $value) }
                "Birthday"       { Add-Content $output ("BDAY:{0}" -f $value) }
                "Anniversary"    { Add-Content $output ("ANNIVERSARY:{0}" -f $value) }
                "Web Page"       { Add-Content $output ("URL:{0}" -f $value) }
                "Notes"          { Add-Content $output ("NOTE:{0}" -f $value) }
                default          { Add-Content $output ("X-{0}:{1}" -f ($column -replace "\s","_"), $value) }
            }
        }
    }

    Add-Content $output "END:VCARD"
}