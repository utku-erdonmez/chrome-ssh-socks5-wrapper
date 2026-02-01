#!/bin/zsh
#önceki sesionları kapat
pkill ssh
ssh -i /Users/asdd/keys/ssh_ec2.pem -f -D 3030 -N -q ec2-user@<>
# chromeu başlat
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --proxy-server="socks5://127.0.0.1:3030" --host-resolver-rules="MAP * ~NOTFOUND , EXCLUDE 127.0.0.1" --user-data-dir="$HOME/.chrome-socks-profile"
echo 'OK'

	
