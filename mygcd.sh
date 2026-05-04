#!/bin/bash
set -e

num1="$1"
num2="$2"

if [[ $num1 == "" || $num2 == "" ]]; then
    echo "Usage: $0 [int] [int]"
    exit 1
fi

nums1=$(factor $num1)
nums2=$(factor $num2)

a=0
b=0
ia=2
ib=2
a=$(echo $nums1 | cut -d " " -f $ia)
b=$(echo $nums2 | cut -d " " -f $ib)

gcd=1

while [[ $a != "" && $b != "" ]]; do

a=$(echo $nums1 | cut -d " " -f $ia)
b=$(echo $nums2 | cut -d " " -f $ib)

while [[ $a -lt $b && $a != "" ]]; do
    ia=$(($ia+1))
    a=$(echo $nums1 | cut -d " " -f $ia)
done

while [[ $b -lt $a && $b != "" ]]; do
    ib=$(($ib+1))
    b=$(echo $nums2 | cut -d " " -f $ib)
done

if [[ $a == "" || $b == "" ]]; then break; fi

#echo $a $b

gcd=$(($gcd * $a))

ia=$(($ia+1))
ib=$(($ib+1))

done

echo $gcd