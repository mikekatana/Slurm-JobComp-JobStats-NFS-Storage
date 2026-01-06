# Slurm-JobComp-JobStats-NFS-Storage

Slurm does not provide this level of integration for NFS out of the box nor does any NFS storage device provide a JobStats integration. I created a workaround solution using a prologue script in Slurm which captures the time, client stats, pulls the Storage Stats, captures the runtime of the job using sconsole and have this merged with Slurm sacct information to get this correlated with the JobID# to have a similar functionality.

1. Configure Slurm to use Job Completion Module either to text or database - This requires addition of the plugin called JobComp
2. Configure Slurm to use job_submit to allow the data capture runs during runtime of a job
3. Add the prelog script to the job_submit execution
4. You can review the values by reviewing the JobComp Report

root@slurm02:/var/log/slurm# sacct
JobID           JobName  Partition    Account  AllocCPUS      State ExitCode
------------ ---------- ---------- ---------- ---------- ---------- --------
.....
47           00_collec+ ng-ubuntu+       root          1  COMPLETED      0:0
47.0         00_collec+                  root          1  COMPLETED      0:0


How the Storage and Client Stats + Job ID look like.


JobID: 47 | User: root | Start: 2025-07-24T14:46:36 | NFS_STATS: nfs v3 client        total:   148998
------------- ------------- --------
nfs v3 client         null:        1
nfs v3 client      getattr:     5685
nfs v3 client      setattr:    28334
nfs v3 client       lookup:       17
nfs v3 client       access:     2952
nfs v3 client        write:    67576
nfs v3 client       create:    28332
nfs v3 client        mkdir:     2939
nfs v3 client      symlink:     1768
nfs v3 client        mknod:      202
nfs v3 client       remove:     9630
nfs v3 client        rmdir:      719
nfs v3 client      readdir:      108
nfs v3 client  readdirplus:      730
nfs v3 client       fsstat:        2
nfs v3 client       fsinfo:        2
nfs v3 client     pathconf:        1  
STORAGE_STATS: Name        Time                      B/s (read)  B/s (write)  op/s (read)  op/s (write)  op/s (other)  us/op (read)  us/op (write)  us/op (other)
slurm_demo  2025-07-24 16:46:00 CEST  0.00        0.00         0.00         0.00          0.00          0.00          0.00           0.00

