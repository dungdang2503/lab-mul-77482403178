
#!/usr/bin/env tclsh
# Lab 2 - Phan 5: Tong hop ket qua mo phong

# TODO 1: Doc va phan tich tung file log
proc doc_log {file} {
    set commit "?"
    set ket_qua "?"
    set sai "-"

    set f [open $file r]

    while {[gets $f line] >= 0} {
        if {[regexp {commit=([0-9a-f]+)} $line -> c]} {
            set commit $c
        }

        if {[regexp {PASS:} $line]} {
            set ket_qua "PASS"
            set sai 0
        }

        if {[regexp {FAIL: ([0-9]+)/[0-9]+ phep nhan sai} $line -> n]} {
            set ket_qua "FAIL"
            set sai $n
        }

        if {[regexp {FAIL: het thoi gian} $line]} {
            set ket_qua "TREO"
            set sai "-"
        }
    }

    close $f
    return [list $commit $ket_qua $sai]
}

# TODO 2: Lay danh sach log
set files [lsort [glob -nocomplain logs/*.log]]

if {[llength $files] == 0} {
    puts "Khong tim thay file log!"
    exit 1
}

# TODO 3: In bang ket qua
puts [format "%-12s %-10s %-8s %-5s %s" "File" "Commit" "Ket qua" "Sai" "Ti le"]

set tong 0

foreach f $files {
    lassign [doc_log $f] commit ket_qua sai
        if {[string is integer -strict $sai]} {
        set ti_le [format "%.1f%%" [expr {100.0 * $sai / 206}]]
    } else {
        set ti_le "-"
    }

    puts [format "%-12s %-10s %-8s %-5s %s" \
        [file tail $f] $commit $ket_qua $sai $ti_le]
    # TODO 4: Cong tong phep nhan sai
    if {[string is integer -strict $sai]} {
        set tong [expr {$tong + $sai}]
    }
}

puts "Tong so phep nhan sai: $tong"

