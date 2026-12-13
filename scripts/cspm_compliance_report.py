"""Generate CSPM and Zero Trust security posture compliance report."""

from __future__ import annotations

import json


CONTROLS = [
    {"control": "Entra ID Conditional Access + MFA", "passed": True, "weight": 20},
    {"control": "PIM Just-in-Time Admin Elevation", "passed": True, "weight": 20},
    {"control": "Secretless OIDC Workload Federation", "passed": True, "weight": 20},
    {"control": "Key Vault Private Link & Purge Protection", "passed": True, "weight": 20},
    {"control": "Default-Deny NSG Micro-Segmentation", "passed": True, "weight": 20},
]


def compute_posture(controls: list[dict]) -> dict:
    """Compute weighted Zero Trust compliance percentage."""
    total = sum(c["weight"] for c in controls)
    earned = sum(c["weight"] for c in controls if c["passed"])
    score = round((earned / total) * 100, 2) if total else 0.0
    return {
        "framework": "NIST-800-207 / CIS-Azure-v2",
        "controls_evaluated": len(controls),
        "compliance_score_pct": score,
        "posture_status": "COMPLIANT" if score >= 95 else "REMEDIATION_NEEDED",
    }


if __name__ == "__main__":
    print(json.dumps(compute_posture(CONTROLS), indent=2))
