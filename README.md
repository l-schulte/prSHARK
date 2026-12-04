# prSHARK

![CI](https://github.com/smartshark/prSHARK/workflows/CI/badge.svg)

Collect pull request information for smartSHARK.

Currently only Github is supported.

## Create venv and install dependencies
```bash
python -m venv .
source bin/activate
pip install -r requirements.txt
```

## Run tests
```bash
python -m unittest
```

## Container & SLURM Packaging

### Standalone Container
`prSHARK` can be built standalone from `Containerfile` (based on `python:3.11-slim-bookworm`):
```bash
podman build -f Containerfile -t prshark:latest .
```
Pass `--build-arg PYCOSHARK_SPEC="git+https://github.com/<user>/pycoSHARK.git@<ref>"` to override `pycoSHARK` during the build.

### serverSHARK / Apptainer Plugin
For SLURM execution via `serverSHARK`, build the plugin archive with:
```bash
cd plugin_packaging && ./build_plugin.sh
```
- `plugin_packaging/install.sh` builds `prshark.sif` from `prSHARK.def` using `/shared/$USER/.apptainer` and `/local/$USER/apptainer_{tmp,cache}`.
- `plugin_packaging/execute.sh` runs `apptainer exec --no-home` against `prshark.sif` and optionally binds `PYCOSHARK_DEV` for local `pycoSHARK` debugging.
- `plugin_packaging/info.json` pre-configures SLURM defaults (`queue: "general"`, `cores_per_job: 1`, `time_limit: "06:00:00"`, `mem: "8G"`).

## Execution for smartSHARK

prSHARK tries to link commits, so it would be best if the repository is already collected via vcsSHARK. Otherwise only the project has to exist.
```bash
python smartshark_plugin.py -U $DBUSER -P $DBPASS -p $DBPORT -DB $DBNAME -a $AUTHENTICATION_DB -pn $PROJECT_NAME -i $PULL_REQUEST_SYSTEM_URL -b $BACKEND -t $TOKEN
```

$BACKEND is currently only github, $TOKEN is also a github developer token that is needed for accessing the Github API.
The URL is in this form: https://api.github.com/repos/$OWNER/$PROJECT/pulls
