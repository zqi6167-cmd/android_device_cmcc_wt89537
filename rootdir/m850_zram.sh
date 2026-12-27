#!/system/bin/sh
# M850: configure zram0 as swap. Size = 3 GiB (device RAM; 786432 4K pages),
# compression lz4. Run as qti_init_shell early at boot (class core).
ZRAM_SIZE=3221225472
echo lz4 > /sys/block/zram0/comp_algorithm
if ! echo "$ZRAM_SIZE" > /sys/block/zram0/disksize; then
    echo "m850_zram: write disksize failed"
    exit 1
fi
mkswap /dev/block/zram0 || { echo "m850_zram: mkswap failed"; exit 1; }
swapon -p 100 /dev/block/zram0 || { echo "m850_zram: swapon failed"; exit 1; }
echo "m850_zram: ok size=$ZRAM_SIZE compressor=lz4"
