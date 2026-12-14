# Week 11 - Batch Schedulers

## 1. Installation and Configuration

For this assignment I installed Slurm, MUNGE and stress on my Debian virtual machine.

To get information about my hardware I used the following commands:

- `sudo slurmd -C`
- `hostname`
- `nproc`

My virtual machine specifications:

| Specification | Value |
|---|---|
| Hostname | Vbox |
| CPUs | 2 |
| Sockets | 1 |
| Cores per socket | 2 |
| Threads per core | 1 |
| Available memory | 3921 MB |

I changed the provided slurm.conf file based on my hardware specifications and hostname.

At first the Slurm controller did not start properly. I fixed this by adding `SlurmUser=slurm` and `MailProg=/bin/true` to the configuration file.

After restarting the services I used the `sinfo` command to check if everything was working properly.

![Slurm setup](screenshots-week11/01-slurm-setup.png)

## 2. Compute Script

Since my virtual machine has only 2 available CPUs, I used 1 CPU per job, which is half of my available CPU resources.

I also changed the number of worker processes in the script to 1.

I submitted the compute.sh script four times using the sbatch command.

![Compute jobs](screenshots-week11/02-compute-squeue-top.png)

Using the squeue command I could see which jobs were running and which were waiting for resources.

Two jobs were running at the same time while the other two were waiting for resources to become available.

![Running and pending jobs](screenshots-week11/03-compute-running-pending.png)

This shows how Slurm manages the available resources instead of starting all jobs at the same time.

## 3. Overload Script

First I ran the overload.sh script four times with 1 CPU requested per job.

Since I have 2 available CPUs, two jobs could run at the same time while the other two had to wait.

![Overload with one CPU](screenshots-week11/04-overload-squeue-top.png)

After that I changed the number of requested CPUs and stress workers to 2, which is the maximum number of CPUs available on my virtual machine.

I submitted the script four more times.

![Overload with maximum CPUs](screenshots-week11/05-overload-max-cpu.png)

When one job requests all available CPUs, the other jobs have to wait until the running job finishes.

This way Slurm prevents multiple jobs from requesting more resources than are available.

## 4. Overload Without Slurm

For this part I ran the overload.sh script directly in two different terminals without using sbatch.

Both scripts started immediately and each script started 2 stress workers. This resulted in 4 workers running on only 2 available CPUs.

![Overload without Slurm](screenshots-week11/07-overload-without-slurm-top.png)

The CPU usage reached around 99.8%. All four workers had to share the available CPU resources.

The main difference is that without Slurm there is no job queue or resource allocation between these scripts.

Both stress tests can still finish, but each worker gets less CPU time because they are competing for the same resources. Since stress uses a fixed timeout, finishing at around the same time does not mean that the same amount of work was done.

## 5. Interactive Allocation - salloc

I used the following command to allocate 1 node and 1 CPU for 5 minutes.

` salloc -N 1 -n 1 -t 0:05:00 `

![Interactive allocation](screenshots-week11/08-salloc-allocation.png)

### Stress with 2 workers

I ran the following command inside the allocated session:

`stress --cpu 2 --timeout 60s`

![Stress with 2 workers](screenshots-week11/09-salloc-stress-2.png)

Even though I requested only 1 CPU, the program was able to start 2 stress workers.

### Stress with 4 workers

After that I tested the same thing with 4 workers.

`stress --cpu 4 --timeout 60s`

![Stress with 4 workers](screenshots-week11/10-salloc-stress-4.png)

With 4 workers and only 2 available CPUs, the workers had to share the CPU resources.

This is possible because the provided Slurm configuration uses TaskPlugin=task/none and does not strictly limit the processes to their allocated CPUs.

Slurm manages the resource allocation, but this configuration does not enforce CPU restrictions on the stress processes.

## Conclusion

In this assignment I learned how Slurm manages jobs and available resources.

Without a batch scheduler multiple jobs can start at the same time and compete for the same resources. With Slurm, jobs can be placed in a queue and executed when the requested resources become available.

This is especially important on larger computing systems where multiple users are using the same hardware.
