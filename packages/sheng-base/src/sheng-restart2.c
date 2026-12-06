#define _GNU_SOURCE
#include <linux/reboot.h>
#include <stdio.h>
#include <string.h>
#include <sys/syscall.h>
#include <unistd.h>

int main(int argc, char **argv)
{
    if (argc != 2 ||
        (strcmp(argv[1], "bootloader") != 0 && strcmp(argv[1], "recovery") != 0)) {
        fputs("Usage: sheng-restart2 bootloader|recovery\n", stderr);
        return 2;
    }

    sync();
    syscall(SYS_reboot, LINUX_REBOOT_MAGIC1, LINUX_REBOOT_MAGIC2,
            LINUX_REBOOT_CMD_RESTART2, argv[1]);
    perror("sheng-restart2 targeted reboot");
    return 1;
}
