#!/bin/sh

echo "┌────────────────────────────────────┐"
echo "│        ANSI ESCAPE DEMO TOOL       │"
echo "└────────────────────────────────────┘"

ESC="\033"

echo -e "\n───────────── Basic Styles ─────────────\n"
echo -e "${ESC}[0mReset"
echo -e "${ESC}[1mBold${ESC}[0m"
echo -e "${ESC}[2mDim${ESC}[0m"
echo -e "${ESC}[3mItalic${ESC}[0m"
echo -e "${ESC}[4mUnderline${ESC}[0m"
echo -e "${ESC}[5mBlink (slow)${ESC}[0m"
echo -e "${ESC}[7mInverse${ESC}[0m"
echo -e "${ESC}[9mStrikethrough${ESC}[0m"

echo -e "\n───────────── Standard Colors ─────────────\n"
for code in {30..37}; do
  echo -e "${ESC}[${code}mForeground ${code}${ESC}[0m"
done

for code in {40..47}; do
  echo -e "${ESC}[${code}mBackground ${code}${ESC}[0m"
done

echo -e "\n───────────── Bright Colors ─────────────\n"
for code in {90..97}; do
  echo -e "${ESC}[${code}mBright Foreground ${code}${ESC}[0m"
done

for code in {100..107}; do
  echo -e "${ESC}[${code}mBright Background ${code}${ESC}[0m"
done

echo -e "\n───────────── Combined Style Example ─────────────\n"
echo -e "${ESC}[1;4;31mBold Underlined Red${ESC}[0m"

echo -e "\n───────────── RGB to ANSI 256-color ─────────────\n"
rgb_to_ansi() {
  local r=$1
  local g=$2
  local b=$3

  if [[ $r -gt 5 || $g -gt 5 || $b -gt 5 ]]; then
    echo "Values must be between 0–5"
    return 1
  fi

  local code=$((16 + (36 * r) + (6 * g) + b))
  echo "RGB($r, $g, $b) -> ANSI 256-color code: $code"
  echo -e "${ESC}[48;5;${code}m   ${ESC}[0m"
}

rgb_to_ansi 5 0 0   # Bright red
rgb_to_ansi 0 5 0   # Bright green
rgb_to_ansi 0 0 5   # Bright blue

echo -e "\n───────────── 256-color Gradient ─────────────\n"
for i in {16..231}; do
  echo -ne "${ESC}[48;5;${i}m "
  if (( (i - 15) % 36 == 0 )); then echo -e "${ESC}[0m"; fi
done
echo -e "${ESC}[0m"

echo -e "\n───────────── Grayscale Ramp ─────────────\n"
for i in {232..255}; do
  echo -ne "${ESC}[48;5;${i}m "
done
echo -e "${ESC}[0m"

echo -e "\n───────────── True Color (24-bit RGB) ─────────────\n"
for r in 0 128 255; do
  for g in 0 128 255; do
    for b in 0 128 255; do
      echo -ne "${ESC}[48;2;${r};${g};${b}m "
    done
    echo -e "${ESC}[0m"
  done
done
