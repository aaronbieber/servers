.PHONY: websites default dns01 finger

default: websites

websites:
	ansible-playbook -i hosts -K websites.yml

rpi:
	ansible-playbook -i hosts -K rpi.yml

dns01:
	ansible-playbook -i hosts -K dns01.yml

finger:
	ansible-playbook -i hosts -K finger.yml
