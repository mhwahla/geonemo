# Scripts to reproduce the Karachi run
 
These are the commands from the blog post, one file per step, in the order we ran them. Files with `windows` in the name run in PowerShell; files with `ubuntu` in the name run in the Ubuntu (WSL) window.
 
| Step | File | Run in | What it does |
| --- | --- | --- | --- |
| 1 | `01-windows-check-gpu-driver.ps1` | PowerShell | Checks the GPU is Turing or newer and the driver is 580 or newer |
| 2 | `02-windows-install-ubuntu-wsl.ps1` | PowerShell as Administrator | Installs Ubuntu 24.04 under WSL2 |
| 3 | `03-ubuntu-install-docker-nvidia-toolkit.sh` | Ubuntu | Installs Docker Engine and the NVIDIA Container Toolkit |
| 4 | `04-windows-restart-ubuntu.ps1` | PowerShell | Restarts WSL so Docker works without `sudo` |
| 5 | `05-ubuntu-test-gpu-in-docker.sh` | Ubuntu | Checks that containers can use the GPU |
| 6 | `06-ubuntu-setup-geonemo.sh` | Ubuntu | Installs git and uv, clones GeoNeMo and installs its packages |
| 7 | `07-ubuntu-build-pipeline-image.sh` | Ubuntu | Builds the pipeline image, about 16 GB |
| 8 | `08-ubuntu-download-scenes.sh` | Ubuntu | Lists, then downloads the Sentinel-2 passes |
| 9 | `09-ubuntu-embed-scenes.sh` | Ubuntu | Embeds the search box on the GPU |
| 10 | `10-ubuntu-serve-vectors.sh` | Ubuntu | Serves the embeddings on the local stack |
| 11 | `11-ubuntu-search-and-show-matches.sh` | Ubuntu | Runs the search, records a GKB finding and opens `matches.png` |
| 12 | `12-ubuntu-stop-stack.sh` | Ubuntu | Stops the stack when you're done |
 
`karachi.env` holds the run's inputs: the tile, dates, search box and example ship. Edit it to try another port.
 
## Running the PowerShell scripts
 
Windows 11 blocks PowerShell scripts by default, so start each one like this from the `scripts` folder. The same line works in cmd.
 
```
powershell -ExecutionPolicy Bypass -File .\01-windows-check-gpu-driver.ps1
```
 
## Running the Ubuntu scripts
 
In the Ubuntu window, go to the `scripts` folder and run each file with `bash`. Windows drives appear under `/mnt/c`:
 
```bash
cd /mnt/c/Users/YOUR-WINDOWS-USER/Downloads/karachi-ships-geonemo/scripts
bash 03-ubuntu-install-docker-nvidia-toolkit.sh
```
 
GeoNeMo and the run's data go to your Ubuntu home folder (`~/geonemo` and `~/karachi`), not to the Windows drive.
 
## Good to know
 
- Steps 7, 9 and 10 take longest the first time, and most of that time is downloading.
- Step 9 prints nothing while it downloads the 5.16 GB Clay checkpoint. It isn't stuck.
- If step 10 stops on a network or DNS error, run it again.
- Close GPU-heavy Windows apps, such as ArcGIS Pro, before step 9.
 
