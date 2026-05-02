#!/bin/bash

print_tower() {
    local n=$1
    local from=$2
    local to=$3
    local aux=$4
    
    if [ $n -le 0 ]; then
        return
    fi
    
    print_tower $((n-1)) $from $aux $to
    
    echo "Move disk $n from peg $from to peg $to"
    
    print_tower $((n-1)) $aux $to $from
}

main() {
    local disks=${1:-3}
    
    echo "Tower of Hanoi with $disks disks"
    echo "================================"
    
    print_tower $disks "A" "C" "B"
    
    local moves=$((2**disks - 1))
    echo "================================"
    echo "Total moves: $moves"
}

main "$@"
