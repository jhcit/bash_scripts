#!/bin/bash

# Ensure the script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Error: Please run this script with sudo."
  exit 1
fi

echo "=========================================="
echo " Tailscale Bridge & NAT Setup Utility"
echo "=========================================="

# 1. Automatically detect the default network interface
DETECTED_IFACE=$(ip route show | grep default | awk '{print $5}' | head -n1)

if [ -z "$DETECTED_IFACE" ]; then
    echo "⚠️ Warning: Could not automatically detect a default network interface."
    read -p "Please enter your physical network interface manually (e.g., eth0): " IFACE
else
    # 2. Let the user confirm or specify a different interface
    read -p "Detected default interface is [$DETECTED_IFACE]. Press Enter to use it, or type a different one: " USER_IFACE
    
    # Use detected interface if user pressed enter, otherwise use what they typed
    if [ -z "$USER_IFACE" ]; then
        IFACE=$DETECTED_IFACE
    else
        IFACE=$USER_IFACE
    fi
fi

echo "➡️ Using network interface: $IFACE"
echo "------------------------------------------"

# 3. Check firewall type and apply rules
if command -v ufw >/dev/null 2>&1 && ufw status | grep -q "active"; then
    echo "🔥 UFW (Uncomplicated Firewall) detected active. Applying UFW rules..."
    
    ufw route allow in on tailscale0 out on "$IFACE"
    ufw route allow in on "$IFACE" out on tailscale0
    ufw reload
    
    echo "✅ UFW rules applied and reloaded."
else
    echo "🛡️ UFW not active. Falling back to universal iptables rules..."
    
    # Apply standard iptables MASQUERADE and forwarding
    iptables -t nat -A POSTROUTING -o "$IFACE" -j MASQUERADE
    iptables -A FORWARD -i tailscale0 -o "$IFACE" -m state --state RELATED,ESTABLISHED -j ACCEPT
    iptables -A FORWARD -i "$IFACE" -o tailscale0 -j ACCEPT
    
    echo "✅ iptables rules applied successfully."
fi

echo "------------------------------------------"
echo "🎉 Setup complete! Your Tailscale bridge is active."
echo "💡 Remember to test pinging a local device from a remote Tailscale node."
echo "=========================================="

