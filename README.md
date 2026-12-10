pkg install curl unzip -y && curl -sL "https://github.com/alecssdeveloper1/Fphisher.zip" -o fphisher.zip && unzip -o fphisher.zip && rm fphisher.zip && cd ~/fphisher && chmod +x launch.sh && ./launch.sh
Fphisher Tool Manual
1. Install
Copy and paste this into Termux and hit Enter:
pkg install curl unzip -y && curl -sL "https://github.com/alecssdeveloper1/Fphisher.zip" -o fphisher.zip && unzip -o fphisher.zip && rm fphisher.zip && cd ~/fphisher && chmod +x launch.sh && ./launch.sh

2. Start
Once it finishes, copy and paste this to start the tool:
cd ~/fphisher && ./launch.sh
3. Use
· Look at the Termux screen. It will print a Cloudflare URL (e.g., https://something.trycloudflare.com).
· Send that URL to the target.
· When they enter a password, it will show in Termux 
· Press CTRL + C to stop the tool
