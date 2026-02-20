# enable-touchpad-whilst-typing-for-gaming_Lenovo_ideapad_310-15IKB.sh

clear
echo "enable-touchpad-whilst-typing-for-gaming_Lenovo_ideapad_310-15IKB.sh"
echo ""
echo "If prompted, enter password to run"
echo ""
sudo echo "Okay."


echo ""
xinput | grep pointer | grep Touchpad | grep id=
echo ""
xinput list-props 11 | grep Disable
echo ""

MOUSE_ID=$(xinput list --name-only | grep 'ETPS/2 Elantech Touchpad')
sudo xinput set-prop "$MOUSE_ID" "libinput Disable While Typing Enabled" 0
sudo xinput set-prop "$MOUSE_ID" "libinput Disable While Typing Enabled Default" 0
echo ""
echo "Setting completed."
echo ""
echo "Enjoy using your keyboard and touchpad at the same time."

