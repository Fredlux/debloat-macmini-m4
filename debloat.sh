#!/bin/bash
# =============================================
# MAC MINI M4 DEBLOAT SCRIPT
# Optimized for OpenClaw & Ollama workloads
# =============================================
echo "🚀 Starting Mac Mini M4 Debloat Process..."
echo "=========================================="

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
  echo "⚠️ This script must be run with sudo"
  echo "Usage: sudo $0"
  exit 1
fi

# =============================================
# 1. REMOVE UNNECESSARY APPLICATIONS
# =============================================
echo "🗑️ Removing unnecessary applications..."
declare -a apps_to_remove=(
  "/Applications/Game Center.app"
  "/Applications/Home.app"
  "/Applications/TV.app"
  "/Applications/Books.app"
  "/Applications/Chess.app"
)
for app in "${apps_to_remove[@]}"; do
  if [ -d "$app" ]; then
    echo "Removing: $(basename "$app")"
    rm -rf "$app"
  fi
done

# =============================================
# 2. DISABLE UNNECESSARY SERVICES
# =============================================
echo "⚙️ Disabling unnecessary services..."

# Disable crash reporter dialogs
defaults write com.apple.CrashReporter DialogType none

# Disable Finder animations
defaults write com.apple.finder DisableAllAnimations -bool true

# Disable diagnostic data submission
defaults write com.apple.SubmitDiagInfo AutoSubmit -bool false

# =============================================
# 3. MEMORY & CPU OPTIMIZATION
# =============================================
echo "⚡ Optimizing memory and CPU..."

# Increase file limits
echo "kern.maxfiles=65536" >> /etc/sysctl.conf
echo "kern.maxfilesperproc=65536" >> /etc/sysctl.conf

# =============================================
# 4. POWER MANAGEMENT FOR PERFORMANCE
# =============================================
echo "🔋 Configuring power management..."

# Performance mode settings
pmset -c sleep 0
pmset -c displaysleep 30
pmset -c disksleep 10
pmset -a hibernatemode 0

# =============================================
# 5. AI WORKLOAD OPTIMIZATIONS
# =============================================
echo "🤖 Setting up AI workload optimizations..."

# System config
cat > /etc/sysctl.conf << EOF
# M4 Performance Optimizations
kern.maxfiles=65536
kern.maxfilesperproc=65536
vm.swappiness=1
EOF

# =============================================
# 6. CLEANUP SYSTEM CACHE
# =============================================
echo "🧹 Cleaning system cache..."
rm -rf /Library/Caches/* 2>/dev/null
rm -rf /System/Library/Caches/* 2>/dev/null

# =============================================
# 7. SETUP ENVIRONMENT VARIABLES
# =============================================
echo "🌍 Setting up environment variables..."

# Get the current user's home directory
USER_HOME=$(eval echo ~$(stat -f%Su /dev/console))

if [ -f "$USER_HOME/.zshrc" ]; then
  # Backup existing file
  cp "$USER_HOME/.zshrc" "$USER_HOME/.zshrc.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Add optimized configurations
cat >> "$USER_HOME/.zshrc" << 'EOF'
# =============================================
# MAC MINI M4 AI OPTIMIZATIONS
# =============================================

# OLLAMA Settings
export OLLAMA_HOST="localhost:11434"
export OLLAMA_NUM_PARALLEL=2
export OLLAMA_MAX_LOADED_MODELS=1
export OLLAMA_NUM_THREAD=4
export OLLAMA_ORIGINS="*"

# Performance tuning
ulimit -n 65536

# CPU thread optimization
export OMP_NUM_THREADS=4
EOF

# =============================================
# 8. RESTART SERVICES
# =============================================
echo "🔄 Restarting services..."
killall Finder 2>/dev/null
killall Dock 2>/dev/null

echo ""
echo "✅ Debloat completed successfully!"
echo ""
echo "📋 Summary:"
echo " • Removed unnecessary applications"
echo " • Disabled unused services"
echo " • Optimized memory and CPU"
echo " • Configured power settings"
echo " • Set up AI workload environment"
echo ""
echo "💡 To apply all changes:"
echo "   sudo reboot"
echo ""

# Show system status
echo "📊 System Status:"
echo "Free RAM: $(vm_stat | grep "free:" | awk '{print $2}' | sed 's/\..*$//') free pages"
echo "CPU Load: $(uptime | awk -F'load averages:' '{print $2}')"

exit 0
