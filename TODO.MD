# note
bot address:
this is done: docker build --platform=linux/arm64 -t my-agent:latest .

docker tag my-agent:latest your-repository/my-agent:latest
docker push your-repository/my-agent:latest
pcc deploy agent-name your-repository/my-agent:latest --secrets my-secrets
pcc agent start agent-name --use-daily

# info
repository name: donnnyinnn/gemini
agent-name: name it gemini-realtime
segret: pcc secrets set gemini-realtime-secrets --file /Users/donyin/Dropbox/root-dir/sides/students/annika/gemini-api/simple-chatbot/server/.env

# later
pipecat cloud public api kay: pk_521d79bc-2240-4b52-be30-04d82956f9c6
https://elevenlabs.io/docs/models