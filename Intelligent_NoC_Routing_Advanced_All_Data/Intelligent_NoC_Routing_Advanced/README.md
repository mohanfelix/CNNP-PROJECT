# Advanced Intelligent Congestion-Aware NoC Routing

## What's included
- 8x8 mesh NoC educational simulation (mesh size configurable)
- Random Forest congestion prediction
- Four synthetic traffic patterns: uniform, hotspot, transpose, bit-reversal
- Traditional XY routing vs predictive congestion-aware routing
- Packet-level route and estimated latency results
- Training dataset export and router-state/prediction dataset
- Nine graphs, scenario summary, JSON report and HTML dashboard
- Windows one-click runner: `run_project.bat`

## Run in VS Code (Windows)
1. Extract this ZIP.
2. Open the `Intelligent_NoC_Routing_Advanced` folder in VS Code.
3. Open Terminal in VS Code.
4. Run:
   ```powershell
   py -m pip install -r requirements.txt
   py main.py
   ```
5. Open `outputs/dashboard.html` in a browser.

You can also double-click `run_project.bat`.

## Larger experiments
Default: 1,500 packets per pattern = 6,000 packets total; 18,000 synthetic ML examples.

```powershell
py main.py --packets 5000 --samples 50000
```
This runs 20,000 packets across four patterns. It may take longer.

Change mesh size (3 to 16):
```powershell
py main.py --size 8 --packets 1500
```

## Output files
`outputs/`
- `all_packet_results.csv` — all packets, source/destination, XY and predictive routes, hops, congestion and estimated latency
- `scenario_summary.csv` — comparison metrics for each traffic pattern
- `summary.txt` — readable run summary
- `full_report.json` — structured report
- `dashboard.html` — browser-viewable dashboard
- `01_latency_by_pattern.png`
- `02_throughput_by_pattern.png`
- `03_hop_count_by_pattern.png`
- `04_packet_latency_samples.png`
- `05_congestion_heatmaps_all_patterns.png`
- `06_mesh_route_visualization.png`
- `07_prediction_validation.png`
- `08_feature_importance.png`
- `09_latency_change_percent.png`

`data/`
- `synthetic_training_dataset.csv` — synthetic model training examples
- `router_state_predictions.csv` — router state and predicted congestion for each traffic pattern

## Important research limitation
This is an educational Python simulation using synthetic traffic, synthetic training labels and an estimated latency formula. It is not cycle-accurate, does not model flit-level buffers/arbitration/link timing, is not an RTL/FPGA implementation, and does not reproduce the SRCPAR IEEE paper. Do not report the illustrative metrics as measured hardware results. For research-grade evaluation, integrate a cycle-accurate NoC simulator such as Noxim and use its traces and traffic configurations.
