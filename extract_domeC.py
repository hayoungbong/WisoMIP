"""
WisoMIP Core Representative Analysis Script
Example: Seasonal cycle of δ18O and d-excess in precipitation (Dome C)
"""

import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

# ─────────────── 1) Data Preparation ───────────────
months = np.arange(12)  # 0–11 for Jan–Dec

# Placeholder for model and observed data
# (users should replace with actual values or file paths)
df_model_d18O = pd.DataFrame(...)     # [month × model]
df_model_dex  = pd.DataFrame(...)     # [month × model]
df_obs_d18O   = pd.read_csv("obs_d18O.csv")  # columns: mean, std
df_obs_dex    = pd.read_csv("obs_dex.csv")   # columns: mean, std

# ─────────────── 2) Multi-model Mean & Spread ───────────────
mean_d18O = df_model_d18O.mean(axis=1)
std_d18O  = df_model_d18O.std(axis=1)
mean_dex  = df_model_dex.mean(axis=1)
std_dex   = df_model_dex.std(axis=1)

# ─────────────── 3) Visualization ───────────────
fig, ax = plt.subplots(figsize=(8,6))

# Plot mean ±1σ, ±2σ envelopes
ax.plot(months, mean_d18O, color='black', lw=2, label='Mean δ18O')
ax.fill_between(months, mean_d18O-std_d18O, mean_d18O+std_d18O, color='black', alpha=0.15)
ax.plot(months, mean_dex, color='blue', lw=2, ls='--', label='Mean d-excess')
ax.fill_between(months, mean_dex-std_dex, mean_dex+std_dex, color='blue', alpha=0.10)

# Observations (±1σ range)
ax.fill_between(months,
                df_obs_d18O['mean']-df_obs_d18O['std'],
                df_obs_d18O['mean']+df_obs_d18O['std'],
                color='red', alpha=0.1, label='Obs ±1σ δ18O')
ax.plot(months, df_obs_d18O['mean'], color='red', lw=2)
ax.plot(months, df_obs_dex['mean'],  color='red', lw=2, ls='--')

# Formatting
ax.set_xlabel("Month")
ax.set_ylabel("Isotope Value [‰]")
ax.set_title("Core Example: Seasonal Cycle of δ18O and d-excess")
ax.legend()
ax.grid(True)
plt.tight_layout()
plt.show()

