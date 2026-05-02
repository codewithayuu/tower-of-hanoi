#!/bin/bash
# github: codewithayuu/tower-of-hanoi

A=()
B=()
C=()

delay=0.5

init_towers() {
    local n=$1
    # ITERATION: for loop initializing tower arrays from n down to 1
    for ((i=n; i>=1; i--)); do
        A+=($i)
    done
}

draw_disk() {
    local size=$1
    local width=$2
    local padding=$(( (width - size) / 2 ))
    printf "%*s" $padding ""
    printf ""
    # ITERATION: for loop to draw disk with '=' characters
    for ((i=0; i<size; i++)); do
        printf "="
    done
    printf "%*s" $padding ""
    printf "  "
}

draw_towers() {
    clear
    local max_height=5
    local disk_width=15
    
    echo "Tower of Hanoi"
    echo "=============="
    echo ""
    
    # ITERATION: for loop rendering tower levels from top to bottom
    for ((level=max_height-1; level>=0; level--)); do
        local a_idx=$((${#A[@]} - 1 - level))
        local b_idx=$((${#B[@]} - 1 - level))
        local c_idx=$((${#C[@]} - 1 - level))
        
        if [ $a_idx -ge 0 ] 2>/dev/null && [ -n "${A[$a_idx]}" ]; then
            draw_disk ${A[$a_idx]} $disk_width
        else
            printf "       |       "
        fi
        
        if [ $b_idx -ge 0 ] 2>/dev/null && [ -n "${B[$b_idx]}" ]; then
            draw_disk ${B[$b_idx]} $disk_width
        else
            printf "       |       "
        fi
        
        if [ $c_idx -ge 0 ] 2>/dev/null && [ -n "${C[$c_idx]}" ]; then
            draw_disk ${C[$c_idx]} $disk_width
        else
            printf "       |       "
        fi
        
        echo ""
    done
    
    echo "_____A_____  _____B_____  _____C_____"
    echo ""
    sleep $delay
}

move_disk() {
    local from=$1
    local to=$2
    local disk
    
    # ITERATION: case statement with array index operations
    case $from in
        "A")
            disk=${A[-1]}
            unset A[-1]
            A=(${A[@]})
            ;;
        "B")
            disk=${B[-1]}
            unset B[-1]
            B=(${B[@]})
            ;;
        "C")
            disk=${C[-1]}
            unset C[-1]
            C=(${C[@]})
            ;;
    esac
    
    case $to in
        "A") A+=($disk) ;;
        "B") B+=($disk) ;;
        "C") C+=($disk) ;;
    esac
    
    draw_towers
}

# RECURSION: Core recursive algorithm implementing Tower of Hanoi logic
# Base case: n <= 0 returns immediately
# Recursive case: solve n-1, move disk, solve n-1 (divide and conquer)
solve_recursive() {
    local n=$1
    local from=$2
    local to=$3
    local aux=$4
    
    # RECURSION: Base case - stop when no disks to move
    if [ $n -le 0 ]; then
        return
    fi
    
    # RECURSION: First recursive call - move n-1 disks from source to auxiliary
    solve_recursive $((n-1)) $from $aux $to
    
    move_disk $from $to
    
    # RECURSION: Second recursive call - move n-1 disks from auxiliary to destination
    solve_recursive $((n-1)) $aux $to $from
}

main() {
    local disks=${1:-3}
    
    A=()
    B=()
    C=()
    
    init_towers $disks
    draw_towers
    
    solve_recursive $disks "A" "C" "B"
    
    echo "Puzzle solved in $((2**disks - 1)) moves!"
}

main "$@"
