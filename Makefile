.PHONY: websites harelay default dns01 finger

default: websites

websites:
	ansible-playbook -i hosts -K websites.yml

rpi:
	ansible-playbook -i hosts -K rpi.yml

dns01:
	ansible-playbook -i hosts -K dns01.yml

harelay:
	ansible-playbook -i hosts -K ha_relay.yml

finger:
	ansible-playbook -i hosts -K finger.yml
