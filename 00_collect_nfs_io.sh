/home/pureuser/00_collect_nfs_io.sh
#!/bin/bash


JOB_ID=$SLURM_JOB_ID
USER=$SLURM_JOB_USER
JOB_START_TIME=$(scontrol show job $JOB_ID | grep StartTime | awk '{print $1}' | cut -d= -f2)


# Where the NFS mount is
NFS_MOUNT=/mnt/slurm


# Collect I/O stats using nfsstat
NFS_STATS=$(nfsstat -l "$NFS_MOUNT")


STORAGE_STATS=$(sshpass -p '**********' ssh user@w.x.y.z 'purefs monitor slurm_demo')     --> This can be changes to use OpenMetrics in the future


# Log it somewhere
echo "JobID: $JOB_ID | User: $USER | Start: $JOB_START_TIME | NFS_STATS: $NFS_STATS | STORAGE_STATS: $STORAGE_STATS" >> /var/log/slurm/nfs_io_stats.log
