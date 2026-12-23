# AI Honeypot: Red Team vs Blue Team on Azure

A small, safe security lab. An AI attacker acts against a decoy system.
An AI defender reads the logs, explains the attack in plain English and
alerts a human, who decides the response.

**Status:** in progress (step 1: isolated networks)

## Safety rules

1. The attacker can only choose from a fixed safe action set. It does not generate exploits.
2. It is tested only against my own decoy.
3. All data in the decoy is fake.
4. The decoy is fully isolated from the real system (no VNet peering).
5. A human decides every response.
